# roles/server.nix
{ lib, ... }:
{
  networking.firewall.allowedTCPPorts = lib.mkMerge [
    (lib.mkDefault [ ]) # keep default semantics
    [
      22
      443
    ]
  ];
}
