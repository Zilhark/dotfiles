{
  my.profile = "server";

  my.subsystems.containers.enable = true;

  my.services = {
    caddy.enable = true;
    postgres.enable = true;
    gitea.enable = true;
    gitea.backend = "podman"; # or "docker"
    vaultwarden.enable = true;

  };

  # Policy is source of truth
  my.policy.allow = {
    ssh = [ "lan" ];
    web = [ "lan" ];
    postgres = [
      "net:containers"
    ];
  };
}
