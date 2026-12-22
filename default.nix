{ pkgs ? import <nixpkgs> { }, ... }:
pkgs.stdenv.mkDerivation {
  pname = "make-subset-font-css";
  version = "0";
  src = ./.;
  buildPhase = ''
    make bin
  '';
  installPhase = ''
    mkdir -p $out
    cp -r bin $out/
  '';
}
