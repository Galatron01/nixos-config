{ config, pkgs, ... }:

let
  custom-sddm-astronaut = pkgs.sddm-astronaut.override {
    embeddedTheme = "jake_the_dog";
  };
in {
  services.displayManager.sddm = {
    enable = true;
    autoNumlock = true;
    enableHidpi = true;

    theme = "sddm-astronaut-theme";

    settings = {
      X11 = {
        DisplayCommand = "/etc/nixos/sddm-display.sh";
      };

      Theme = {
        Current = "sddm-astronaut-theme";
        CursorTheme = "Bibata-Modern-Ice";
        CursorSize = 24;
      };
    };

    extraPackages = with pkgs; [
      custom-sddm-astronaut
    ];
  };

  environment.systemPackages = with pkgs; [
    custom-sddm-astronaut
    kdePackages.qtmultimedia
  ];
}
