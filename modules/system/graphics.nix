{
  config,
  pkgs,
  lib,
  ...
}:

{
  options.my.system.graphics = {
    enable = lib.mkEnableOption "Enable NVIDIA graphics support";
  };

  config = lib.mkIf config.my.system.graphics.enable {
    hardware.graphics = {
      enable = true;
      enable32Bit = true; # For Steam / Wine / Proton
      extraPackages = with pkgs; [
        libva-vdpau-driver
        libvdpau-va-gl
      ];
    };

    services.xserver.videoDrivers = [ "nvidia" ];
    hardware.nvidia = {
      modesetting.enable = true;
      powerManagement.enable = false;
      open = false;
      nvidiaSettings = true;
      package = config.boot.kernelPackages.nvidiaPackages.latest;
    };
  };
}
