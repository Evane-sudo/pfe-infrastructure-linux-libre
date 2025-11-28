{
  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixpkgs-unstable";
    flake-utils.url = "github:numtide/flake-utils";
    typix = {
      url = "github:loqusion/typix";
      inputs.nixpkgs.follows = "nixpkgs";
    };
  };

  outputs =
    {
      self,
      nixpkgs,
      flake-utils,
      typix,
    }:
    let
      forAllSystems =
        function:
        nixpkgs.lib.genAttrs (flake-utils.lib.defaultSystems) (
          system: function nixpkgs.legacyPackages.${system}
        );

      typstWatch = forAllSystems (pkgs: typix.lib.${pkgs.system}.watchTypstProject { });
    in
    {
      packages = forAllSystems (
        pkgs:
        let
          typixLib = typix.lib.${pkgs.system};
        in
        {
          default = typixLib.buildTypstProject {
            src = typixLib.cleanTypstSource ./.;
            nativeBuildInputs = [
              (pkgs.typst.withPackages (typstPkgs: [
                typstPkgs.echarm
              ]))
            ];
            virtualPaths = [
              {
                # the `assets/` directory contains the images to include in the document
                src = ./assets;
                dest = "assets";
              }
            ];
          };
        }
      );

      # `nix run` executes `typst watch`
      apps = forAllSystems (pkgs: {
        default = flake-utils.lib.mkApp {
          drv = typstWatch.${pkgs.system};
        };
      });

      devShells = forAllSystems (pkgs: {
        default = typix.lib.${pkgs.system}.devShell {
          packages = [
            # a script named `typst-watch` that wraps the typst binary with the appropriate options
            typstWatch.${pkgs.system}
          ];
        };
      });
    };
}
