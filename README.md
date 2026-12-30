# wallpapers

Desktop wallpapers sorted by season and time of day, built as a Nix package:

```
<season>/day/    shown from sunrise to sunset
<season>/night/  shown from sunset to sunrise
```

Each season (`spring`, `summer`, `autumn`, `winter`) holds the images shown all
year plus its own.

| File | Contents |
|---|---|
| `day/`, `night/` | Images kept in this repository, unchanged from their source |
| `packaged.nix` | Images picked from nixpkgs and Ubuntu packages |
| `ubuntu.nix` | Ubuntu's wallpaper packages, fetched from Launchpad |
| `seasons.nix` | Which images belong to one season; the others are shown all year |
| `package.nix` | Builds the folders above |

The images are not cropped: the desktop scales each one to fill the screen and
crops it around its center.

## Usage

Add `overlays.default` to get `pkgs.wallpapers`, or build the package directly:

```sh
nix build github:drop-stones/wallpapers
```

## License

This repository holds other people's work under several licenses (CC0, CC BY,
CC BY-SA and U.S. Government works in the public domain). The license, author and source of each image are listed in
[SOURCES.md](SOURCES.md), and those of the packaged images in the package
they come from; follow the license of each image when you reuse it.
