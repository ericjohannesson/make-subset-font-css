{
  description = "Make subset font css";

  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs/nixos-26.05";
    iosevka-custom = {
      url = "github:ericjohannesson/iosevka-custom-fixed-sans-extended";
      inputs.nixpkgs.follows = "nixpkgs";
    };
  };

  outputs = inputs: 

  let mypkgs =
    builtins.mapAttrs (system: pkgs: {
        coreutils = pkgs.coreutils;
        gnused = pkgs.gnused;
        fonttools = pkgs.python314Packages.fonttools;
        iosevka-custom = inputs.iosevka-custom.packages.${system}.default;
        make-subset-font-css = pkgs.callPackage ./default.nix { };
    }) inputs.nixpkgs.legacyPackages;
  in


  {
    packages = builtins.mapAttrs (system: pkgs: {
      default = pkgs.symlinkJoin {
        name = "make-subset-font-css";
        paths = with mypkgs.${system}; [
          coreutils
          gnused
          fonttools
          make-subset-font-css
        ];
      };
    }) inputs.nixpkgs.legacyPackages;

    devShells = builtins.mapAttrs (system: pkgs: {
      default = pkgs.callPackage ./shell.nix { mypkgs = mypkgs.${system}; };
    }) inputs.nixpkgs.legacyPackages;

  };
}
