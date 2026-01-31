{ lib, config, ... }:
{
  config = lib.mkIf config.my.subsystems.graphics.enable {
    services.xserver.enable = true;
    # Your i3 module can be enabled elsewhere, or also tied to graphics.
  };
}
