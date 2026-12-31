# wallpapers

Desktop wallpapers sorted by season and time of day, built as a Nix package:

```
<season>/day/    shown from sunrise to sunset
<season>/night/  shown from sunset to sunrise
```

Each season (`spring`, `summer`, `fall`, `winter`) holds the images shown all
year plus its own.

| File | Contents |
|---|---|
| `day/`, `night/` | Images kept in this repository, unchanged from their source |
| `packaged.nix` | Images picked from nixpkgs and Ubuntu packages |
| `ubuntu.nix` | Ubuntu's wallpaper packages, fetched from Launchpad |
| `seasons.nix` | Which images belong to some seasons; the others are shown all year |
| `package.nix` | Builds the folders above |
| `pick-wallpaper/` | Command that picks the image to show at a given time |

The images are not cropped: the desktop scales each one to fill the screen and
crops it around its center.

## Usage

Add `overlays.default` to get `pkgs.wallpapers` and `pkgs.pick-wallpaper`, or
build them directly:

```sh
nix build github:drop-stones/wallpapers
nix run github:drop-stones/wallpapers#pick-wallpaper -- ./result night
```

`pick-wallpaper` changes its answer every hour:

- Seasonal images fill half of the hours, unless there are so few that each would
  be shown more than three times as often as a year-round image.
- Within the seasonal and the year-round images, each is dealt once per round, in
  a new order every round.
- The answer depends only on the images, the time and the period, so nothing is
  stored. The caller passes `day` or `night`, since sunrise depends on the
  location.

## License

This repository holds other people's work under several licenses (CC0, CC BY,
CC BY-SA, the Unsplash License and U.S. Government works in the public domain).
The license, author and source of each image are listed in
[SOURCES.md](SOURCES.md), and those of the packaged images in the package they
come from; follow the license of each image when you reuse it.
