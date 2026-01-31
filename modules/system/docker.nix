{
  config,
  lib,
  pkgs,
  ...
}:

{
  options.my.system.docker.enable = lib.mkEnableOption "Enable Docker support";

  config = lib.mkIf config.my.system.docker.enable {
    virtualisation.docker = {
      enable = true;
      enableOnBoot = true;

    };

    environment.systemPackages = with pkgs; [
      docker-buildx
    ];
  };
}
