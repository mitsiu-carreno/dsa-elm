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

        nativeBuildInputs = [ pkgs.gzip ];

        dontUnpack = true;

        installPhase = ''
          mkdir -p $out/bin
          gzip -dc "$src" > $out/bin/elm
          chmod +x $out/bin/elm
        '';

        meta.mainProgram = "elm";
      };

    in {
      packages.${system}.default = elm;

      devShells.${system}.default = pkgs.mkShell {
        packages = [
          elm
          #pkgs.elmPackages.elm-review
          #pkgs.elmPackages.elm-test
          #pkgs.elmPackages.elm-format
        ];

        shellHook = ''
          echo "Elm development environment"
          elm --version
        '';
      };
    };
}
