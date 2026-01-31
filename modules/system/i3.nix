{
  config,
  pkgs,
  lib,
  ...
}:

{
  options.my.system.i3 = {
    enable = lib.mkEnableOption "Enable i3 window manager (system level)";
  };

  config = lib.mkIf config.my.system.i3.enable {

    # X server
    services.xserver.enable = true;

    # Display manager
    services.xserver.displayManager.lightdm.enable = true;

    # Window manager
    services.xserver.windowManager.i3.enable = true;

    # Picom system service
    services.picom = {
      enable = true;
      fade = true;
      fadeDelta = 5;
      fadeSteps = [
        0.03
        0.03
      ];
      shadow = true;
      shadowOffsets = [
        (-7)
        (-7)
      ];
      shadowOpacity = 0.7;
      backend = "glx";
      vSync = true;
      settings = {
        blur = {
          method = "dual_kawase";
          strength = 5;
        };
        "corner-radius" = 10;
      };
    };
  };
}
