{
  lib,
  config,
  pkgs,
  ...
}:
let
  enabled = config.my.services.postgres.enable or false;
  pr = config.my.policyResolve;

  # Source of truth
  tokens = config.my.policy.allow.postgres or [ ];

  # Convert tokens to CIDRs for pg_hba
  cidrs = pr.tokensToCIDRs tokens;

  mkHba = cidr: "host all all ${cidr} scram-sha-256";
  extraHba = lib.concatStringsSep "\n" (map mkHba cidrs);

in
{
  config = lib.mkIf enabled {
    services.postgresql = {
      enable = true;
      package = pkgs.postgresql_17;
      dataDir = "/tank/db/postgres";
      enableTCPIP = true;

      # Let firewall + pg_hba enforce access
      settings = {
        listen_addresses = lib.mkForce "*";
        max_connections = 100;
        shared_buffers = "256MB";
      };

      authentication = pkgs.lib.mkOverride 10 ''
        # Local socket
        local all postgres peer
        local all all peer

        # Loopback
        host all all 127.0.0.1/32 scram-sha-256
        host all all ::1/128      scram-sha-256

        # Policy-driven network access
        ${extraHba}
      '';
    };

    # Optional: ensure postgres waits for ZFS mount if you’re using /tank
    systemd.services.postgresql.serviceConfig.RequiresMountsFor = [ "/tank/db/postgres" ];
  };
}
