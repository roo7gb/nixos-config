# .nixflake/modules/system/nix-ld/default.nix

{ moduleWithSystem, ... }: {

  flake.nixosModules.nix-ld = moduleWithSystem (
    { pkgs, ... }: {

      programs.nix-ld = {
        enable = true;
        libraries = with pkgs; [
          util-linux
          stdenv.cc.cc
          stdenv.cc.cc.lib
          zlib
          libusb1
          libGLU
        ];
      };
    }
  );
}

