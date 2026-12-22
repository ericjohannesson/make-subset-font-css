{ pkgs ? import <nixpkgs> { }, mypkgs, ... }:

pkgs.mkShell {
  packages = [
    pkgs.python314Packages.fonttools
    pkgs.coreutils
    pkgs.gnused
    pkgs.julia-mono
    mypkgs.iosevka-custom
  ];
  shellHook = ''
    cd tests/input
    ln -s ${pkgs.julia-mono}/share/fonts/truetype JuliaMono
    ln -s ${mypkgs.iosevka-custom}/share/fonts/truetype Iosevka
    cd -
    export PS1="(dev-shell) $PS1"
  '';
}
