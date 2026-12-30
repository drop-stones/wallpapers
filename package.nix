# Wallpapers sorted by season and time of day: <season>/<day|night>/<image>.
# Each season holds the all-year images plus its own (seasons.nix).
#
# The files are hard links rather than symlinks, so that pickers listing
# regular files see them. JPEG XL and WebP images are converted to JPEG, which
# more programs can read.
{
  lib,
  runCommand,
  callPackage,
  imagemagick,
}:
let
  packaged = callPackage ./packaged.nix { };
  seasons = import ./seasons.nix;
  times = [
    "day"
    "night"
  ];

  install =
    time: name: path:
    let
      ext = lib.toLower (lib.last (lib.splitString "." path));
    in
    if ext == "jxl" || ext == "webp" then
      ''magick "${path}" -quality 95 "$out/all/${time}/${name}.jpg"''
    else
      ''cp "${path}" "$out/all/${time}/${name}.${ext}"'';

  # Without nullglob (set by stdenv), rm fails the build when a name in
  # seasons.nix matches no image
  addSeason =
    season:
    let
      others = lib.subtractLists seasons.${season} (
        lib.unique (lib.concatLists (lib.attrValues seasons))
      );
    in
    ''
      cp -rl "$out/all" "$out/${season}"
      rm ${lib.concatMapStringsSep " " (name: ''"$out/${season}"/*/${name}.*'') others}
    '';
in
runCommand "wallpapers" { nativeBuildInputs = [ imagemagick ]; } ''
  mkdir -p "$out/all"/{day,night}
  cp ${./day}/* "$out/all/day/"
  cp ${./night}/* "$out/all/night/"
  ${lib.concatMapStringsSep "\n" (
    time: lib.concatLines (lib.mapAttrsToList (install time) packaged.${time})
  ) times}

  shopt -u nullglob
  ${lib.concatMapStrings addSeason (lib.attrNames seasons)}
  rm -r "$out/all"
''
