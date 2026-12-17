# .nixflake/modules/programs/niri/default.nix

{ moduleWithSystem, self, inputs, ... }: {
  flake.nixosModules.niri = moduleWithSystem (
    { self', pkgs, inputs', ... }: { config, ... }: let
      modules = with self.nixosModules; [
        audio
        systemTheme
        fuzzel
        hyprlock
        mako
        swayidle
        waybar
        wezterm
      ];
    in {
      imports = modules;
      programs = {
        niri = {
          enable = true;
          package = self'.packages.niri;
        };
        thunar.enable = true;
      };
      security.polkit.enable = true;
      services.gnome.gnome-keyring.enable = true;
      xdg.portal.config.niri = {
        "org.freedesktop.impl.portal.FileChooser" = [ "gtk" ];
      };
      environment.systemPackages = [
        pkgs.awww
        pkgs.btop
        pkgs.brightnessctl
        self'.packages.spotatui
        (pkgs.vesktop.override {
          withMiddleClickScroll = true;
        })
        pkgs.xwayland-satellite
        self'.packages.zen-browser
      ];
    }
  );
  perSystem = { pkgs, inputs', ... }: {
    packages.niri = inputs.wrappers.wrappers.niri.wrap {
      inherit pkgs;
      "config.kdl".path = ./config.kdl;
    };
    packages.zen-browser = inputs'.zen-browser.packages.default;
    packages.spotatui = inputs'.spotatui.packages.default.overrideAttrs (oldAttrs: {
      buildFeatures = [
        "cover-art"
        "local-files"
        "internet-radio"
        "youtube"
        "soloist"
        "audio-viz"
      ];
    });
  };
}

