{ ... }:
{
  config.my.inventory = {
    net = import ../../inventory/net.nix;
    services = import ../../inventory/services.nix;
  };
}
