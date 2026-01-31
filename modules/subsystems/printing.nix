{ lib, config, ... }:
{
  config = lib.mkIf config.my.subsystems.printing.enable {
    services.printing.enable = false;
    services.avahi.enable = true;
  };
}
