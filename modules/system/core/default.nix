# .nixflake/modules/system/core/default.nix

{ self, inputs, ... }: {

  flake.nixosModules.core = { pkgs, lib, ... }: let

    modules = with self.nixosModules; [
      user
      bootloader
      nix
      hardware
      locale
    ];
  in {
    imports = modules;
    services = {
      openssh.enable = true;
      avahi.enable = true;
      tuned = {
        enable = true;
        ppdSupport = true;
      };
      udisks2.enable = true;
      gvfs.enable = true;
      upower.enable = true;
      printing = {
        enable = true;
        drivers = with pkgs; [
          cups-filters
          cups-browsed
          canon-cups-ufr2
        ];
      };
    };
    environment.systemPackages = with pkgs; [
      vim
      unzip
      p7zip-rar
      usbutils
      lsof
      libnotify
      curlWithGnuTls
      wget
      lm_sensors
      bluetui
    ];
    system.stateVersion = "26.05";
  };
}

