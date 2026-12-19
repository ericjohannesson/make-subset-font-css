{ pkgs ? import <nixpkgs> { }, inputs ? { }, ... }:


let

  iosevka-custom =
    if
      builtins.hasAttr "iosevka-custom" inputs
    then
      inputs.iosevka-custom.packages.${pkgs.stdenv.hostPlatform.system}.default
    else
      pkgs.callPackage (pkgs.fetchgit {
        url = "https://github.com/ericjohannesson/iosevka-custom-fixed-sans-extended";
        hash = "sha256-hIUCfN3+CqDHA90wJVRcQx3S12cHaE1Nd6KbhabcdYU=";
      }) { }
    ;

  build_packages = with pkgs; [
    python314Packages.fonttools
    coreutils
    gnused
  ];

  dev_packages = [
    pkgs.julia-mono
    iosevka-custom
  ];

in
pkgs.mkShell {
  packages = build_packages ++ dev_packages;
  shellHook = ''
    cd tests/input
    ln -s ${pkgs.julia-mono}/share/fonts/truetype JuliaMono
    ln -s ${iosevka-custom}/share/fonts/truetype Iosevka
    cd -
    export PS1="(dev-shell) $PS1"
  '';
}
