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
    flake-utils.lib.eachDefaultSystem (
      system:
      let
        pkgs = nixpkgs.legacyPackages.${system};

        commonFontPaths = [ ./assets/fonts ];

        typixLib = typix.lib.${system};
        typstWatch = typixLib.watchTypstProject {
          fontPaths = commonFontPaths;
        };

        treefmtEval = treefmt.lib.evalModule pkgs {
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
        };
      in
      {
        packages = {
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
        };

        apps = {
          # `nix run` runs `typst watch`
          default = flake-utils.lib.mkApp {
            drv = typstWatch;
          };
        };

        # `nix fmt` runs treefmt-nix
        formatter = treefmtEval.config.build.wrapper;

        checks = {
          # `nix flake check` verifies formatting
          formatting = treefmtEval.config.build.check self;
        };

        devShells = {
          # `nix develop` brings into scope convenience scripts for development
          default = typixLib.devShell {
            packages = [
              # a script named `typst-watch` that wraps the typst binary with the appropriate options
              typstWatch
              # a script named `treefmt` that wraps the treefmt binary with the appropriate options
              treefmtEval.config.build.wrapper
            ]
            # the packages for the different formatters invoked by the `treefmt` wrapper
            ++ (builtins.attrValues treefmtEval.config.build.programs);
          };
        };
      }
    );
}
