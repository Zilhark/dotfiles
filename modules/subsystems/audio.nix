{ lib, config, ... }:
{
  config = lib.mkIf config.my.subsystems.audio.enable {
    services.pipewire = {
      enable = true;
      alsa.enable = true;
      alsa.support32Bit = true;
      pulse.enable = true;
    };
  };
}
