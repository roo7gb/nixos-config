# .nixflake/modules/system/core/nix-settings.nix

{ inputs, ... }: {

  perSystem = { system, ... }: {
  
    _module.args.unfreePkgs = import inputs.nixpkgs {
      inherit system;
      config.allowUnfree = true;
    };
  };
  flake.nixosModules.nix = { ... }: {
  
    nix = {
      settings = {
        experimental-features = [
          "nix-command"
          "flakes"
        ];
        nix-path = [ "nixpkgs=${inputs.nixpkgs}" ];
      };
      optimise.automatic = true;
      gc = {
        automatic = true;
        dates = "daily";
        options = "--delete-older-than 5d";
      };
    };

    nixpkgs = {
      overlays = [
        (final: prev: {
          power-profiles-daemon = prev.power-profiles-daemon.overrideAttrs (oldAttrs: {
            doCheck = false;
          });
        })
      ];
      config = {
        allowUnfree = true;
        packageOverrides = pkgs: {
          unstable = import inputs.nixpkgs-unstable {
            config = {
              allowUnfree = true;
            };
          };
        };
      };
    };
  };
}

