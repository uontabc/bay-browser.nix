{
  description = "Nix flake for Bay Browser (baybrowser.in)";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";
  };

  outputs =
    { self, nixpkgs }:
    let
      system = "x86_64-linux";
      pkgs = import nixpkgs { inherit system; };
      pkg = pkgs.callPackage ./package.nix { libsForQt5 = null; };
    in
    {
      overlays.default = final: _prev: {
        bay-browser = final.callPackage ./package.nix { libsForQt5 = null; };
      };

      packages.${system} = {
        default = pkg;
        bay-browser = pkg;
      };

      apps.${system} = {
        default = {
          type = "app";
          program = "${pkg}/bin/bay";
          inherit (pkg) meta;
        };
        bay = {
          type = "app";
          program = "${pkg}/bin/bay";
          inherit (pkg) meta;
        };
        bay-cli = {
          type = "app";
          program = "${pkg}/bin/bay-cli";
          inherit (pkg) meta;
        };
      };

      checks.${system} = {
        bay-browser = pkg;
        formatting = pkgs.runCommand "check-nixfmt" { nativeBuildInputs = [ pkgs.nixfmt ]; } ''
          nixfmt --check ${self}/flake.nix ${self}/package.nix
          touch "$out"
        '';
      };

      formatter.${system} = pkgs.nixfmt-tree;
    };
}
