{
  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixpkgs-unstable";
    flake-utils.url = "github:numtide/flake-utils";
    typix = {
      url = "github:loqusion/typix";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    treefmt = {
      url = "github:numtide/treefmt-nix";
      inputs.nixpkgs.follows = "nixpkgs";
    };
  };

  outputs =
    {
      self,
      nixpkgs,
      flake-utils,
      typix,
      treefmt,
    }:
    let
      forAllSystems =
        function:
        nixpkgs.lib.genAttrs (flake-utils.lib.defaultSystems) (
          system: function nixpkgs.legacyPackages.${system}
        );

      # font directory for the project
      commonFontPaths = [ ./assets/fonts ];

      typstWatch = forAllSystems (
        pkgs:
        typix.lib.${pkgs.system}.watchTypstProject {
          fontPaths = commonFontPaths;
        }
      );

      treefmtEval = forAllSystems (
        pkgs:
        treefmt.lib.evalModule pkgs {
          # treefmt configuration
          programs = {
            nixfmt.enable = true;
            # in our case, prettier is only used to format markdown files
            prettier.enable = true;
            # in our case, texfmt is only used to format bibliography files
            texfmt.enable = true;
            typstyle = {
              enable = true;
              lineWidth = 100;
              wrapText = true;
            };
          };
          # disable long line wrapping in texfmt to avoid awkward formatting of long URLs
          # (https://github.com/WGUNDERWOOD/tex-fmt#:~:text=%2D%2Dnowrap)
          settings.formatter.texfmt.options = [ "--nowrap" ];
        }
      );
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
            fontPaths = commonFontPaths;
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

      formatter = forAllSystems (pkgs: treefmtEval.${pkgs.system}.config.build.wrapper);

      checks = forAllSystems (pkgs: {
        formatting = treefmtEval.${pkgs.system}.config.build.check self;
      });

      devShells = forAllSystems (pkgs: {
        default = typix.lib.${pkgs.system}.devShell {
          packages = [
            # a script named `typst-watch` that wraps the typst binary with the appropriate options
            typstWatch.${pkgs.system}
            # a script named `treefmt` that wraps the treefmt binary with the appropriate options
            treefmtEval.${pkgs.system}.config.build.wrapper
          ]
          # the packages for the different formatters invoked by the `treefmt` wrapper
          ++ (builtins.attrValues treefmtEval.${pkgs.system}.config.build.programs);
        };
      });
    };
}
