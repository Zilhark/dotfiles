{
  my.profile = "workstation";

  # Workstations usually don't expose inbound services
  my.services = {
    caddy.enable = false;
    postgres.enable = false;
  };

  # Policy can stay default or be explicit
  my.policy.allow = {
    ssh = [ "lan" ];
    web = [ "lan" ];
    postgres = [ ];
  };
}
