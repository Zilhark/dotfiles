{ lib, config, ... }:
let
  enabled = config.my.services.caddy.enable or false;

  inv = config.my.inventory.services.caddy or { };
  vhosts = inv.vhosts or { };
  globalConfig = inv.globalConfig or "";

in
{
  config = lib.mkIf enabled {
    services.caddy = {
      enable = true;
      globalConfig = globalConfig;

      virtualHosts = lib.mapAttrs (_host: extraConfig: {
        inherit extraConfig;
      }) vhosts;
    };
  };
}
