{
  lib,
  python3,
  runCommand,
  writers,
}:
(writers.writePython3Bin "pick-wallpaper" { } (lib.readFile ./pick_wallpaper.py)).overrideAttrs {
  passthru.tests.unit = runCommand "pick-wallpaper-tests" { nativeBuildInputs = [ python3 ]; } ''
    cd ${./.}
    python3 -B -m unittest
    touch $out
  '';
}
