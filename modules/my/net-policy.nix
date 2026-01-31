{ lib, config, ... }:
let
  pr = config.my.policyResolve;

  allow = config.my.policy.allow or { };

  allowedCIDRs = svc: pr.tokensToCIDRs (allow.${svc} or [ ]);

  mkSet = cidrs: lib.concatStringsSep ", " cidrs;

  # Helper to allow a TCP port from a policy allowlist and drop others
  restrictTcpPort =
    { port, svc }:
    let
      cidrs = allowedCIDRs svc;
    in
    ''
      tcp dport ${toString port} ip saddr { ${mkSet cidrs} } accept
      tcp dport ${toString port} drop
    '';

in
{
  config = lib.mkMerge [
    # baseline firewall
    {
      networking.firewall.enable = true;
      networking.firewall.allowedTCPPorts = lib.mkDefault [ ];
      networking.firewall.allowedUDPPorts = lib.mkDefault [ ];
    }

    # SSH: open 22, optionally restrict if you set my.policy.allow.ssh
    (lib.mkIf ((allow.ssh or [ "lan" ]) != [ ]) {
      networking.firewall.allowedTCPPorts = [ 22 ];
      # If you want SSH restricted, uncomment and remove the simple allowedTCPPorts above:
      # networking.firewall.extraInputRules = restrictTcpPort { port = 22; svc = "ssh"; };
    })

    # Web: if caddy enabled, open 80/443.
    # Most homelabs just allow web from LAN broadly. If you want restriction, use restrictTcpPort.
    (lib.mkIf (config.my.services.caddy.enable or false) {
      networking.firewall.allowedTCPPorts = [ 443 ];
      # Optional restriction:
      # networking.firewall.extraInputRules = ''
      #   ${restrictTcpPort { port = 80;  svc = "web"; }}
      #   ${restrictTcpPort { port = 443; svc = "web"; }}
      # '';
    })

    # Postgres: if enabled, restrict 5432 based on policy allowlist
    (lib.mkIf (config.my.services.postgres.enable or false) {
      networking.firewall.extraInputRules = ''
        ${restrictTcpPort {
          port = 5432;
          svc = "postgres";
        }}
      '';
    })
  ];
}
