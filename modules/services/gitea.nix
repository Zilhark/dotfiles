{
  config,
  lib,
  pkgs,
  ...
}:

let
  cfg = config.my.services.gitea;
in
{
  options.my.services.gitea = {
    enable = lib.mkEnableOption "Gitea via oci-containers (systemd-managed)";

    backend = lib.mkOption {
      type = lib.types.enum [
        "podman"
        "docker"
      ];
      default = "podman";
      description = "OCI containers backend to use (your NixOS supports podman or docker).";
    };

    hostname = lib.mkOption {
      type = lib.types.str;
      default = "gitea.home.cool_domain";
      description = "Hostname served by Caddy for Gitea.";
    };

    httpBind = lib.mkOption {
      type = lib.types.str;
      default = "127.0.0.1";
      description = "Host bind address for Gitea HTTP port.";
    };

    httpPort = lib.mkOption {
      type = lib.types.port;
      default = 3000;
      description = "Host port for Gitea HTTP.";
    };

    sshBind = lib.mkOption {
      type = lib.types.str;
      default = "127.0.0.1";
      description = "Host bind address for Gitea SSH port (optional).";
    };

    sshPort = lib.mkOption {
      type = lib.types.port;
      default = 2222;
      description = "Host port for Gitea SSH (container exposes 22).";
    };

    dataDir = lib.mkOption {
      type = lib.types.str;
      default = "/tank/containers/gitea/data";
      description = "Persistent data directory mounted to /data in the container.";
    };

    image = lib.mkOption {
      type = lib.types.str;
      default = "docker.io/gitea/gitea:latest";
      description = "Container image reference for Gitea.";
    };

    dbHost = lib.mkOption {
      type = lib.types.str;
      default = "192.168.1.1:5432";
      description = "PostgreSQL address Gitea should connect to (host:port).";
    };

    dbName = lib.mkOption {
      type = lib.types.str;
      default = "gitea";
    };
    dbUser = lib.mkOption {
      type = lib.types.str;
      default = "gitea";
    };

    enableCaddyVhost = lib.mkOption {
      type = lib.types.bool;
      default = true;
      description = "Whether to add a Caddy vhost reverse_proxy for Gitea.";
    };
  };

  config = lib.mkIf cfg.enable {
    #### Pick the backend your NixOS supports
    virtualisation.oci-containers.backend = cfg.backend;

    # Enable the chosen backend service (minimal)
    virtualisation.podman.enable = lib.mkIf (cfg.backend == "podman") true;
    virtualisation.docker.enable = lib.mkIf (cfg.backend == "docker") true;

    #### Secrets (service owns it)
    sops.secrets."gitea/db/password" = {
      owner = "root";
      group = "containers";
      mode = "0440";
    };

    #### Runtime dirs + persistent data dir
    systemd.tmpfiles.rules = [
      "d /run/containers 0750 root containers -"
      # adjust uid/gid if your container uses different IDs:
      "d ${cfg.dataDir} 0750 1000 1000 -"
    ];

    #### Generate env file from sops secret (THIS is gitea-env)
    systemd.services.gitea-env = {
      description = "Generate Gitea env file from sops secrets";
      wantedBy = [ "multi-user.target" ];
      after = [ "sops-nix.service" ];
      serviceConfig = {
        Type = "oneshot";
        RemainAfterExit = true;
      };
      script = ''
        set -eu

        install -m 0640 -o root -g containers /dev/null /run/containers/gitea.env

        {
          echo "GITEA__database__DB_TYPE=postgres"
          echo "GITEA__database__HOST=${cfg.dbHost}"
          echo "GITEA__database__NAME=${cfg.dbName}"
          echo "GITEA__database__USER=${cfg.dbUser}"
          echo "GITEA__database__PASSWD=$(cat ${config.sops.secrets."gitea/db/password".path})"
          echo "GITEA__server__ROOT_URL=https://${cfg.hostname}/"
        } >> /run/containers/gitea.env
      '';
    };

    #### Gitea container managed by NixOS
    virtualisation.oci-containers.containers.gitea = {
      image = cfg.image;

      environmentFiles = [
        "/run/containers/gitea.env"
      ];

      volumes = [
        "${cfg.dataDir}:/data"
      ];

      ports = [
        "${cfg.httpBind}:${toString cfg.httpPort}:3000"
        "${cfg.sshBind}:${toString cfg.sshPort}:22"
      ];

    };

    #### Ensure systemd ordering is ironclad
    # Unit name differs by backend; we support both.
    systemd.services."podman-gitea" = lib.mkIf (cfg.backend == "podman") {
      after = [
        "network-online.target"
        "gitea-env.service"
      ];
      requires = [ "gitea-env.service" ];
    };

    systemd.services."docker-gitea" = lib.mkIf (cfg.backend == "docker") {
      after = [
        "network-online.target"
        "gitea-env.service"
      ];
      requires = [ "gitea-env.service" ];
    };

    #### Caddy vhost (assumes services.caddy enabled elsewhere)
    services.caddy.virtualHosts."${cfg.hostname}".extraConfig = lib.mkIf cfg.enableCaddyVhost ''
      reverse_proxy ${cfg.httpBind}:${toString cfg.httpPort}
    '';
  };
}
