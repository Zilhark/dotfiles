{
  config,
  lib,
  pkgs,
  ...
}:
{
  config = lib.mkMerge [
    {
      environment.systemPackages = with pkgs; [
        sops
        age
      ];

      sops.defaultSopsFile = ../../secrets/secrets.yaml;
      sops.age.keyFile = "/var/lib/sops-nix/key.txt";
    }

    (lib.mkIf (config.my.subsystems.containers.enable or false) {
      users.groups.secrets = { };
      users.users.containers.extraGroups = [ "secrets" ];
    })
  ];
}
