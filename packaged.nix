# Images picked from other packages: the desktop wallpaper packages in nixpkgs
# and Ubuntu's wallpaper packages (ubuntu.nix).
#
# <time> = { <file name without extension> = <source image>; }
{
  callPackage,
  pantheon,
  budgie-backgrounds,
  kdePackages,
  pop-wallpapers,
  fedora-backgrounds,
  cosmic-wallpapers,
  system76-wallpapers,
  pop-hp-wallpapers,
  gnome-backgrounds,
  lomiri,
  adapta-backgrounds,
  nixos-artwork,
}:
let
  # Mostly Unsplash photos; nixpkgs lists the package as public domain
  elementary = "${pantheon.elementary-wallpapers}/share/backgrounds";
  budgie = "${budgie-backgrounds}/share/backgrounds/budgie"; # CC0
  kde = "${kdePackages.plasma-workspace-wallpapers}/share/wallpapers"; # CC BY-SA 4.0 / LGPL 3.0
  pop = "${pop-wallpapers}/share/backgrounds/pop"; # CC BY-SA 4.0 / public domain
  fedora = "${fedora-backgrounds.f32}/share/backgrounds/f32/extras"; # CC BY-SA 4.0
  cosmic = "${cosmic-wallpapers}/share/backgrounds/cosmic"; # NASA / ESA images
  system76 = "${system76-wallpapers}/share/backgrounds/system76"; # CC BY-SA 4.0
  pop-hp = "${pop-hp-wallpapers}/share/backgrounds/pop-hp"; # CC BY-SA 4.0
  gnome = "${gnome-backgrounds}/share/backgrounds/gnome"; # CC BY-SA 3.0
  lomiri-wp = "${lomiri.lomiri-wallpapers}/share/wallpapers"; # CC BY-SA 3.0
  adapta = "${adapta-backgrounds}/share/backgrounds/adapta"; # CC BY-SA 4.0 / GPL 2.0
  fedora33 = "${fedora-backgrounds.f33}/share/backgrounds/f33/default"; # CC BY-SA 4.0
  # nixos-artwork: CC BY-SA 4.0
  nixos = name: "${nixos-artwork.wallpapers.${name}}/share/wallpapers/${name}/contents/images";

  ubuntu = callPackage ./ubuntu.nix { };
in
{
  day = {
    elementary-body-of-water = "${elementary}/A Large Body of Water Surrounded By Mountains.jpg";
    elementary-footprints-in-the-sand = "${elementary}/A Trail of Footprints In The Sand.jpg";
    elementary-canazei-granite-ridges = "${elementary}/Canazei Granite Ridges.jpg";
    elementary-nattu-adnan = "${elementary}/Nattu Adnan.jpg";
    elementary-odin = "${elementary}/odin.jpg";
    elementary-valley = "${elementary}/Photo of Valley.jpg";
    budgie-beacon-street-sunset = "${budgie}/beacon-street-sunset.jxl";
    budgie-canyon-wren = "${budgie}/canyon-wren.jxl";
    budgie-casa-mila = "${budgie}/casa-mila.jxl";
    budgie-lake-sherburne = "${budgie}/lake-sherburne.jxl";
    budgie-piazza-gae-aulenti = "${budgie}/piazza-gae-aulenti.jxl";
    budgie-roman-colosseum = "${budgie}/roman-colosseum.jxl";
    budgie-tea-gardens = "${budgie}/tea-gardens.jxl";
    kde-fallen-leaf = "${kde}/FallenLeaf/contents/images/2560x1600.jpg";
    kde-mountain = "${kde}/Mountain/contents/images/5120x2880.png";
    pop-grand-canyon = "${pop}/jad-limcaco-183877.jpg";
    pop-sand-dunes = "${pop}/jared-evans-119758.jpg";
    pop-monument-valley = "${pop}/jasper-van-der-meij-97274-edit.jpg";
    pop-mountain-lake = "${pop}/sean-afnan-244576.jpg";
    fedora-nature = "${fedora}/nature.jpg";
    fedora-ocean-approach = "${fedora}/ocean-approach.jpg";
    fedora-reflections = "${fedora}/reflections.jpg";
    fedora-sloped-earth = "${fedora}/sloped-earth.jpg";
    fedora-snowfield-golden-hour = "${fedora}/snowfield-and-golden-hour.jpg";
    fedora-white-mountains = "${fedora}/the-white-mountains-nh.png";
    system76-old-man-smoked-his-pipe = "${system76}/System76-Old_Man_Smoked_His_Pipe-by_Ian_Hex_of_LightSweep.jpg";
    kde-altai = "${kde}/Altai/contents/images/5120x2880.png";
    kde-kay = "${kde}/Kay/contents/images_dark/5120x2880.png";
    elementary-viktor-forgacs = "${elementary}/Viktor Forgacs.jpg";
    budgie-waves-midnight = "${budgie}/waves-midnight.jxl";
    budgie-abstract-spiral = "${budgie}/abstract-spiral.jxl";
    pop-spacex-dragon = "${pop}/spacex-81773.jpg";
    pop-wire-polyhedra = "${pop}/sebastien-gabriel-232361.jpg";
    pop-carina-nebula = "${pop}/nasa-89127.jpg";
    pop-jellyfish = "${pop}/ng-32703.jpg";
    pop-bubble-nebula = "${pop}/nasa-89125.jpg";
    cosmic-otherworldly-earth = "${cosmic}/otherworldly_earth_nasa_ISS064-E-29444.jpg";
    cosmic-phytoplankton-bloom = "${cosmic}/phytoplankton_bloom_nasa_oli2_20240121.jpg";
    lomiri-kleiber = "${lomiri-wp}/Kleiber_by_Lukas_Baubkus.jpg";
    fedora-old-wood = "${fedora}/old-wood.png";
    nixos-binary-white = "${nixos "binary-white"}/4096x4096.png";
    ubuntu-oriole = "${ubuntu.oracular}/Oriole_by_Julian_Tomasini.jpg";
    ubuntu-origin-of-nature = "${ubuntu.eoan}/Origin_of_nature_by_Julian_Tomasini.jpg";
    ubuntu-beijing-park-burial-path = "${ubuntu.eoan}/Beijling_park_burial_path_by_Mattias_Andersson.jpg";
    ubuntu-more-kamikochi = "${ubuntu.artful}/More_Kamikochi_by_mendhak.jpg";
    ubuntu-voss = "${ubuntu.artful}/Voss_by_fortuneblues.jpg";
    ubuntu-fuji-san = "${ubuntu.noble}/Fuji_san_by_amaral.png";
    ubuntu-clouds = "${ubuntu.noble}/Clouds_by_Tibor_Mokanszki.jpg";
    ubuntu-arman = "${ubuntu.jammy}/ubuntu_by_arman1992.jpg";
    ubuntu-mirror = "${ubuntu.jammy}/Mirror_by_Uday_Nakade.jpg";
    ubuntu-kcpru = "${ubuntu.jammy}/DSC2943_by_kcpru.jpg";
    ubuntu-arman-2 = "${ubuntu.jammy}/ubuntu2_by_arman1992.jpg";
    ubuntu-rubihorn = "${ubuntu.bionic}/On_top_of_the_Rubihorn_by_Matthias_Niess.jpg";
    ubuntu-halifax-sunset = "${ubuntu.bionic}/Halifax_Sunset_by_Vlad_Drobinin.jpg";
    ubuntu-ross-jones-rockpool = "${ubuntu.bionic}/Ross_Jones_Rockpool_(Sydney)_by_Chris_Carignan.jpg";
    ubuntu-haukelivegen = "${ubuntu.mantic}/Haukelivegen_norway_by_madsrh.png";
    ubuntu-stone-mountain = "${ubuntu.focal}/brad-huchteman-stone-mountain.jpg";
    ubuntu-skykomish-river = "${ubuntu.focal}/ryan-stone-skykomish-river.jpg";
    ubuntu-arizona-night = "${ubuntu.oracular}/Arizona_night_by_Orbite_Lambda.jpg";
    ubuntu-autumn = "${ubuntu.plucky}/Autumn_by_mendhak.png";
    ubuntu-bluebells = "${ubuntu.resolute}/mendhak-Bluebells_Suspended_In_Time.jpg";
    ubuntu-derwentwater = "${ubuntu.stonking}/Derwentwater_by_mendhak.jpg";
    ubuntu-clock = "${ubuntu.xenial}/clock_by_Bernhard_Hanakam.jpg";
    ubuntu-tcp118v1 = "${ubuntu.xenial}/TCP118v1_by_Tiziano_Consonni.jpg";
    ubuntu-frozen-sunset = "${ubuntu.eoan}/Frozen_sunset_on_the_lake_by_Manuel_Arslanyan.jpg";
  };
  night = {
    budgie-singaporean-cityscape = "${budgie}/singaporean-cityscape.jxl";
    elementary-odin-dark = "${elementary}/odin-dark.jpg";
    kde-mountain-dark = "${kde}/Mountain/contents/images_dark/5120x2880.png";
    pop-star-trails = "${pop}/ahmadreza-sajadi-10140-edit.jpg";
    pop-earth-at-night = "${pop}/nasa-53884.jpg";
    cosmic-stormy-stellar-nursery = "${cosmic}/A_stormy_stellar_nursery_esa_379309.jpg";
    cosmic-orion-nebula = "${cosmic}/orion_nebula_nasa_heic0601a.jpg";
    cosmic-tarantula-nebula = "${cosmic}/tarantula_nebula_nasa_PIA23646.jpg";
    fedora-night-sky = "${fedora}/night-sky.jpg";
    fedora-scituate-lighthouse = "${fedora}/scituate-lighthouse.png";
    pop-bridge-lights = "${pop}/tony-webster-97532.jpg";
    lomiri-infinite-sea = "${lomiri-wp}/Infinite-Sea_by_Aury88.jpg";
    adapta-tri-fadeno = "${adapta}/tri-fadeno.jpg";
    fedora-f33-night = "${fedora33}/f33-04-night.png";
    nixos-binary-blue = "${nixos "binary-blue"}/4096x4096.png";
    ubuntu-stargazing = "${ubuntu.eoan}/Stargazing_by_Marcel_Kächele.jpg";
    ubuntu-sky-sparkles = "${ubuntu.eoan}/Sky_Sparkles_by_Joe_Thompson.jpg";
    ubuntu-northern-lights-mizuno = "${ubuntu.noble}/Northan_lights_by_mizuno.webp";
    ubuntu-optical-fibers = "${ubuntu.jammy}/Optical_Fibers_in_Dark_by_Elena_Stravoravdi.jpg";
    ubuntu-milky-way = "${ubuntu.mantic}/Milkyway_by_mizuno_as.png";
    ubuntu-nyc-2nd-ave = "${ubuntu.focal}/matt-mcnulty-nyc-2nd-ave.jpg";
    ubuntu-einsamer-raum = "${ubuntu.oracular}/Einsamer_Raum_by_Orbite_Lambda.jpg";
    ubuntu-northern-lights = "${ubuntu.plucky}/Northern_lights_by_matthieugo.png";
    ubuntu-flash-and-thunder = "${ubuntu.questing}/Flash_and_Thunder_by_Julian_Tomasini.jpg";
    ubuntu-red-acer = "${ubuntu.resolute}/mendhak-Red_Acer.jpg";
    ubuntu-big-dipper = "${ubuntu.resolute}/mizuno-as-Big_Dipper.jpg";
    ubuntu-winter-grand-triangle = "${ubuntu.resolute}/mizuno-as-Winter_Grand_Triangle.jpg";
    ubuntu-electric-veins = "${ubuntu.resolute}/vale1ntin0omf-Electric_Veins_of_the_Storm.jpg";
    ubuntu-luce-e-ombra = "${ubuntu.stonking}/Luce_e_Ombra_by_jacop02169.png";
    ubuntu-michin-acuarium = "${ubuntu.stonking}/michin_acuarium_by_jarsoca99.jpg";
    ubuntu-moss-inflorescence = "${ubuntu.wily}/Moss_inflorescence_by_carmelo75.jpg";
    ubuntu-black-hole = "${ubuntu.xenial}/Black_hole_by_Marek_Koteluk.jpg";
    ubuntu-cielo-estrellado = "${ubuntu.xenial}/Cielo_estrellado_by_Eduardo_Diez_Viñuela.jpg";
    elementary-morskie-oko = "${elementary}/Morskie Oko.jpg";
    elementary-snow-capped-mountain = "${elementary}/Snow-Capped Mountain.jpg";
    elementary-sunset-by-the-pier = "${elementary}/Sunset by the Pier.jpg";
    fedora-amboseli-sunset = "${fedora}/ambosli-sunset.jpg";
    fedora-groyne-lighthouse = "${fedora}/groyne-lighthouse-before-dawn.jpg";
    gnome-curvy = "${gnome}/curvy-d.jxl";
    budgie-saturnian-profile = "${budgie}/saturnian-profile.jxl";
    pop-radio-telescope = "${pop}/galen-crout-175291.jpg";
    pop-moon = "${pop}/tim-mccartney-39907.jpg";
    pop-lunar-surface = "${pop}/nasa-45068.jpg";
    pop-fractal-mountains = "${pop}/kate-hazen-fractal-mountains.png";
    pop-hp-digital-planet = "${pop-hp}/digital-planet-navy.png";
    pop-hp-tesseract = "${pop-hp}/tesseract-navy.png";
    pop-hp-particle-field = "${pop-hp}/particle-field-navy+teal.png";
    cosmic-webb-inspired = "${cosmic}/webb-inspired-wallpaper-system76.jpg";
    adapta-tealized = "${adapta}/tealized.jpg";
    nixos-binary-black = "${nixos "binary-black"}/nix-wallpaper-binary-black.png";
    nixos-gear = "${nixos "gear"}/nix-wallpaper-gear.png";
    ubuntu-cathedrale-marie-reine-du-monde = "${ubuntu.bionic}/Cathédrale_Marie-Rheine-du-Monde_by_Thierry_Pon.jpg";
  };
}
