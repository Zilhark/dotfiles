{ lib, config, ... }:
{
  config = lib.mkIf config.my.subsystems.wifi.enable {
    # Choose your approach: NetworkManager or declarative wifi.
    networking.networkmanager.enable = true;
  };
}
