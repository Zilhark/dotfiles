{ lib, config, ... }:
{
  config = lib.mkIf config.my.subsystems.bluetooth.enable {
    hardware.bluetooth.enable = true;
  };
}
