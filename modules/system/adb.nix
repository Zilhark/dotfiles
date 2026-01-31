{
  config,
  lib,
  pkgs,
  ...
}:

{
  options.my.system.adb.enable = lib.mkEnableOption "Enable Android ADB support";

  config = lib.mkIf config.my.system.adb.enable {
    programs.adb.enable = true;

    services.udev.packages = [
      pkgs.android-udev-rules
    ];

    environment.systemPackages = with pkgs; [
      android-tools
    ];
  };
}
