{
  description = "Elm 0.19.3 development environment";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixpkgs-unstable";
  };

  outputs = { self, nixpkgs }:
    let
      system = "aarch64-darwin";
      pkgs = import nixpkgs { inherit system; };

      elm = pkgs.stdenvNoCC.mkDerivation rec {
        pname = "elm";
        version = "0.19.3";

        src = pkgs.fetchurl {
          url = "https://github.com/elm/compiler/releases/download/${version}/elm-${version}-mac-arm.gz";
          hash = "sha256-pCbkfRTLoFiKqBR1rcMroku/BFIJ0MVg0KiaXE88NNA=";
        };

        nativeBuildInputs = [
          pkgs.gzip
          pkgs.makeWrapper
        ];

        dontUnpack = true;

        installPhase = ''
          mkdir -p $out/bin
          gzip -dc "$src" > $out/bin/elm
          chmod +x $out/bin/elm

          wrapProgram $out/bin/elm \
            --prefix PATH : ${pkgs.lib.makeBinPath [ pkgs.nodejs ]}
        '';

        meta.mainProgram = "elm";
      };

      elm-test = pkgs.elmPackages.elm-test.overrideAttrs (finalAttrs: old: {
        version = "0.19.3-0";

        src = pkgs.fetchFromGitHub {
          owner = "rtfeldman";
          repo = "node-test-runner";
          rev = finalAttrs.version;
          hash = "sha256-l/IXzsDL4O2ldwdTZ4G5+kgBdkBmKbjOkZZYChdLOVA=";
        };

        npmDeps = pkgs.fetchNpmDeps {
          inherit (finalAttrs) src;
          hash = "sha256-V5ZI27VF1FkY9oP0F3udyg7zXNfS7V1gR6KyWTMnCag=";
        };
      });


    in {
      packages.${system}.default = elm;

      devShells.${system}.default = pkgs.mkShell {
        packages = [
          elm
          elm-test
          #pkgs.elmPackages.elm-review
          #pkgs.elmPackages.elm-format
        ];

        shellHook = ''
          echo "Elm development environment"
          elm --version
          elm-test --version
        '';
      };
    };
}
