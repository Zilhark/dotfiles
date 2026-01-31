{
  config,
  lib,
  pkgs,
  ...
}:

let
  cfg = config.my.services.vaultwarden;
in
{
  options.my.services.vaultwarden = {
    enable = lib.mkEnableOption "Vaultwarden via oci-containers (systemd-managed)";

    backend = lib.mkOption {
      type = lib.types.enum [ "podman" ];
      default = "podman";
      description = "OCI containers backend to use (podman or docker).";
    };

    hostname = lib.mkOption {
      type = lib.types.str;
      default = "vault.darkarrow.internal";
      description = "Hostname served by Caddy for Vaultwarden.";
    };

    httpBind = lib.mkOption {
      type = lib.types.str;
      default = "127.0.0.1";
      description = "Host bind address for Vaultwarden HTTP.";
    };

    httpPort = lib.mkOption {
      type = lib.types.port;
      default = 8000;
      description = "Host port for Vaultwarden HTTP (container listens on ROCKET_PORT).";
    };

    dataDir = lib.mkOption {
      type = lib.types.str;
      default = "/tank/containers/vaultwarden/data";
      description = "Persistent data directory mounted to /data in the container.";
    };

    dataUid = lib.mkOption {
      type = lib.types.int;
      default = 0;
      description = "UID to own the persistent dataDir (0 is fine for the official image).";
    };

    dataGid = lib.mkOption {
      type = lib.types.int;
      default = 0;
      description = "GID to own the persistent dataDir (0 is fine for the official image).";
    };

    image = lib.mkOption {
      type = lib.types.str;
      default = "docker.io/vaultwarden/server:latest";
      description = "Container image reference for Vaultwarden.";
    };

    # Basic policy toggles
    signupsAllowed = lib.mkOption {
      type = lib.types.bool;
      default = true;
    };
    invitationsAllowed = lib.mkOption {
      type = lib.types.bool;
      default = false;
    };
    showPasswordHint = lib.mkOption {
      type = lib.types.bool;
      default = false;
    };

    # Database
    dbType = lib.mkOption {
      type = lib.types.enum [
        "sqlite"
        "postgres"
        "mysql"
      ];
      default = "postgres";
      description = "Database backend. sqlite stores inside /data by default.";
    };

    # If using postgres/mysql:
    dbHost = lib.mkOption {
      type = lib.types.str;
      default = "192.168.1.1:5432";
      description = "DB address host:port used when dbType != sqlite.";
    };

    dbName = lib.mkOption {
      type = lib.types.str;
      default = "vaultwarden";
    };
    dbUser = lib.mkOption {
      type = lib.types.str;
      default = "vaultwarden";
    };

    enableCaddyVhost = lib.mkOption {
      type = lib.types.bool;
      default = true;
      description = "Whether to add a Caddy vhost reverse_proxy for Vaultwarden.";
    };
  };

  config = lib.mkIf cfg.enable {
    #### Pick the backend
    virtualisation.oci-containers.backend = cfg.backend;
    virtualisation.podman.enable = lib.mkIf (cfg.backend == "podman") true;
    # virtualisation.docker.enable = lib.mkIf (cfg.backend == "docker") true;

    #### Secrets
    # Admin token (recommended)
    sops.secrets."vaultwarden/adminToken" = {
      owner = "root";
      group = "containers";
      mode = "0440";
    };

    # DB password only needed when dbType != sqlite
    sops.secrets."vaultwarden/db/password" = lib.mkIf (cfg.dbType != "sqlite") {
      owner = "root";
      group = "containers";
      mode = "0440";
    };

    #### Runtime dirs + persistent data dir
    systemd.tmpfiles.rules = [
      "d /run/containers 0750 root containers -"
      "d ${cfg.dataDir} 0750 ${toString cfg.dataUid} ${toString cfg.dataGid} -"
    ];

    #### Generate env file from sops secrets
    systemd.services.vaultwarden-env = {
      description = "Generate Vaultwarden env file from sops secrets";
      wantedBy = [ "multi-user.target" ];
      after = [ "sops-nix.service" ];
      serviceConfig = {
        Type = "oneshot";
        RemainAfterExit = true;
      };
      script = ''
        set -eu

        install -m 0640 -o root -g containers /dev/null /run/containers/vaultwarden.env

        {
          # Public URL Vaultwarden tells clients to use
          echo "DOMAIN=https://${cfg.hostname}"

          # Rocket bind inside the container
          echo "ROCKET_ADDRESS=0.0.0.0"
          echo "ROCKET_PORT=80"

          # Websocket support
          echo "WEBSOCKET_ENABLED=true"

          # Policy toggles
          echo "SIGNUPS_ALLOWED=${lib.boolToString cfg.signupsAllowed}"
          echo "INVITATIONS_ALLOWED=${lib.boolToString cfg.invitationsAllowed}"
          echo "SHOW_PASSWORD_HINT=${lib.boolToString cfg.showPasswordHint}"

          # Admin UI protection
          echo "ADMIN_TOKEN=$(cat ${config.sops.secrets."vaultwarden/adminToken".path})"
        } >> /run/containers/vaultwarden.env

        ${lib.optionalString (cfg.dbType != "sqlite") ''
          PASS="$(cat ${config.sops.secrets."vaultwarden/db/password".path})"
          if [ "${cfg.dbType}" = "postgres" ]; then
            echo "DATABASE_URL=postgresql://${cfg.dbUser}:''${PASS}@${cfg.dbHost}/${cfg.dbName}" >> /run/containers/vaultwarden.env
          elif [ "${cfg.dbType}" = "mysql" ]; then
            echo "DATABASE_URL=mysql://${cfg.dbUser}:''${PASS}@${cfg.dbHost}/${cfg.dbName}" >> /run/containers/vaultwarden.env
          fi
        ''}
      '';
    };

    #### Vaultwarden container managed by NixOS
    virtualisation.oci-containers.containers.vaultwarden = {
      image = cfg.image;

      environmentFiles = [
        "/run/containers/vaultwarden.env"
      ];

      volumes = [
        "${cfg.dataDir}:/data"
      ];

      ports = [
        # container listens on ROCKET_PORT=80 (set above)
        "${cfg.httpBind}:${toString cfg.httpPort}:80"
      ];
    };

    #### Ensure systemd ordering is ironclad
    systemd.services."podman-vaultwarden" = lib.mkIf (cfg.backend == "podman") {
      after = [
        "network-online.target"
        "vaultwarden-env.service"
      ];
      requires = [ "vaultwarden-env.service" ];
    };

    systemd.services."docker-vaultwarden" = lib.mkIf (cfg.backend == "docker") {
      after = [
        "network-online.target"
        "vaultwarden-env.service"
      ];
      requires = [ "vaultwarden-env.service" ];
    };

    #### Caddy vhost
    services.caddy.virtualHosts."${cfg.hostname}".extraConfig = lib.mkIf cfg.enableCaddyVhost ''
      reverse_proxy ${cfg.httpBind}:${toString cfg.httpPort}
    '';
  };
}
