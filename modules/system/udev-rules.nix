{
  config,
  lib,
  pkgs,
  ...
}:

{
  options.my.system.vial.enable = lib.mkEnableOption "Enable Vial/VIA keyboard udev rules";

  config = lib.mkIf config.my.system.vial.enable {

    # Udev rules for Vial / VIA (hidraw access)
    services.udev.extraRules = ''
      # Vial / VIA keyboards
      KERNEL=="hidraw*", SUBSYSTEM=="hidraw", TAG+="uaccess"
    '';

    # Optional: tools you may want installed system-wide
    environment.systemPackages = with pkgs; [
      vial
      via
    ];
  };
}
