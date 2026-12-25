{ stdenv, lua, gnumake, less, coreutils }:
stdenv.mkDerivation {
        name = "tangerine.nvim";
        version = "0.1.0";

        src = ./.;
        nativeBuildInputs = [ lua gnumake less coreutils ];
        postPatch = ''
          patchShebangs --build scripts/
        '';
        buildPhase = ''
          make FENNEL_BIN=${lua.pkgs.fennel}/bin/fennel fnl
        '';
        installPhase = ''
          mkdir $out
          cp -r lua $out/lua
          cp -r doc $out/doc
        '';
        forceShare = [ "man" "info" ];
      }
