# Ubuntu's wallpapers are not in nixpkgs: unpack the package of each
# release from the Ubuntu archive. CC BY / CC BY-SA / CC0 / Unsplash; the
# package's copyright file lists each image's license.
#
# { <release> = <directory with its images>; }
{
  lib,
  runCommand,
  fetchurl,
  dpkg,
}:
lib.mapAttrs
  (
    release:
    { version, hash }:
    let
      deb = fetchurl {
        url = "https://launchpad.net/ubuntu/+archive/primary/+files/ubuntu-wallpapers-${release}_${version}_all.deb";
        inherit hash;
      };
    in
    "${
      runCommand "ubuntu-wallpapers-${release}" { nativeBuildInputs = [ dpkg ]; } ''
        dpkg-deb -x ${deb} $out
      ''
    }/usr/share/backgrounds"
  )
  {
    artful = {
      version = "18.04.1-0ubuntu1";
      hash = "sha256-7mDnCk3Ij3kalylqEclJEDYt2zbk6NukZGtYqwV5yOw=";
    };
    bionic = {
      version = "18.04.1-0ubuntu1";
      hash = "sha256-fsG0d54J6aPkpp2Hc6DwiC1Zk70NW//B22DO90ufMwY=";
    };
    eoan = {
      version = "20.04.2-0ubuntu1";
      hash = "sha256-2T11HJ7PdwZtNnK3kT9i9m4Kwyw1CeOcjdUFIyuMsYk=";
    };
    focal = {
      version = "20.04.2-0ubuntu1";
      hash = "sha256-X5kPh1CEAhkPtPPSN3AM2UMAwkIlChVsxhSgUdVZEFM=";
    };
    jammy = {
      version = "22.04.4-0ubuntu1";
      hash = "sha256-AptzPgnJbnMY6ppT3Isrfulpcc5gD9YEh2NfkxevuJ8=";
    };
    mantic = {
      version = "24.04.2";
      hash = "sha256-iyeIcsVKsA2v7MAEea8kYevHdT55+zdKrAbw8pGouNU=";
    };
    noble = {
      version = "24.04.2";
      hash = "sha256-Uowcf1WjUQBrojct6CwfAFsWXMV0LXBqX/+QVR2/ubA=";
    };
    oracular = {
      version = "25.04.2";
      hash = "sha256-s12EvzqBQsFXQAeVQNzINYLBA3/VO5kz4BfY61gRfMM=";
    };
    plucky = {
      version = "25.04.2";
      hash = "sha256-vu7gk0qWQnr3WU/CJGOsfCUwz3539DB4UZU7kpMAAk8=";
    };
    questing = {
      version = "25.10.2";
      hash = "sha256-9d9rKsPgPN6RTqu5MGDG10MwOmew9C8f/a+UF//KohU=";
    };
    resolute = {
      version = "26.10.1";
      hash = "sha256-zO+fTzqtqiea79BoB2gbrwRaljFi8efFrxt2/Wkk+vM=";
    };
    stonking = {
      version = "26.10.1";
      hash = "sha256-6pbjF3Nb5Kn26J2tmZWpp0I7Kzcw+Dqm8xqllrQAbMQ=";
    };
    wily = {
      version = "16.04.1-0ubuntu1";
      hash = "sha256-cGot9uqgxLcLbZJb/RIx6V8P7qf3tQm85R1pjfat5v4=";
    };
    xenial = {
      version = "16.04.1-0ubuntu1";
      hash = "sha256-6+vCXcYQ9c5Znmp+VLwZ3ojXyh5rjqhnWkYC/OjUl9I=";
    };
  }
