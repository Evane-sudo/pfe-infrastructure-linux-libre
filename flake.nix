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
        typstBuild =
          additionalArgs:
          typixLib.buildTypstProject (
            {
              src = typixLib.cleanTypstSource ./.;
              fontPaths = commonFontPaths;
              virtualPaths = [
                {
                  # the `assets/` directory contains the images to include in the document
                  src = ./assets;
                  dest = "assets";
                }
              ];
            }
            // additionalArgs
          );
        typstWatch =
          additionalArgs:
          typixLib.watchTypstProject (
            {
              fontPaths = commonFontPaths;
            }
            // additionalArgs
          );
        # Typst compiler with an environment containing the appropriate Typst packages
        typstEnvAuditDeSouverainete = pkgs.typst.withPackages (typstPackages: [
          typstPackages.echarm_0_3_1
          typstPackages.glossarium_0_5_10
        ]);
        # the following two packages are defined here because they are needed in both self.apps and
        # self.devShells
        typstWatchAuditDeSouverainete = typstWatch {
          scriptName = "typst-watch-audit-de-souverainete";
          runtimeInputs = [
            typstEnvAuditDeSouverainete
          ];
        };
        typstWatchPriseEnMain = typstWatch {
          scriptName = "typst-watch-prise-en-main";
          typstSource = "prise-en-main.typ";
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
        packages = rec {
          default = auditDeSouverainete;

          auditDeSouverainete = typstBuild {
            nativeBuildInputs = [
              (pkgs.typst.withPackages (typstPkgs: [
                typstPkgs.echarm
                typstPkgs.glossarium
              ]))
            ];
          };

          priseEnMain = typstBuild {
            typstSource = "prise-en-main.typ";
          };
        };

        apps = rec {
          default = auditDeSouverainete;

          auditDeSouverainete = flake-utils.lib.mkApp {
            drv = typstWatchAuditDeSouverainete;
          };

          priseEnMain = flake-utils.lib.mkApp {
            drv = typstWatchPriseEnMain;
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
            fontsPath = commonFontPaths;
            packages = [
              # script `typst-watch-audit-de-souverainete` that runs `typst watch` on main.typ
              typstWatchAuditDeSouverainete
              # script `typst-watch-prise-en-main` that runs `typst watch` on prise-en-main.typ
              typstWatchPriseEnMain
              # script `treefmt` that runs `treefmt` with the approriate options
              treefmtEval.config.build.wrapper
            ]
            # packages for the programs invoked by the script `treefmt`
            ++ (builtins.attrValues treefmtEval.config.build.programs);
          };
        };
      }
    );
}
