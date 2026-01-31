{ lib, ... }:
let
  inherit (lib) mkOption types;
in
{
  options.my = {
    host.name = mkOption {
      type = types.str;
      description = "Inventory hostname key (matches inventory/net.nix hosts.<name>).";
    };

    inventory = mkOption {
      # store arbitrary inventory data (net/services/etc.)
      type = types.attrs;
      default = { };
      description = "Inventory data loaded from inventory/*.nix (facts, not policy).";
    };

    policyResolve = mkOption {
      type = types.attrs;
      default = { };
      description = "Helper functions to resolve policy tokens to hostnames/CIDRs.";
    };

    profile = mkOption {
      type = types.enum [
        "server"
        "workstation"
        "laptop"
      ];
      default = "server";
      description = "High-level profile that sets subsystem defaults.";
    };

    subsystems = {
      graphics.enable = mkOption {
        type = types.bool;
        default = false;
      };
      audio.enable = mkOption {
        type = types.bool;
        default = false;
      };
      bluetooth.enable = mkOption {
        type = types.bool;
        default = false;
      };
      printing.enable = mkOption {
        type = types.bool;
        default = false;
      };
      wifi.enable = mkOption {
        type = types.bool;
        default = false;
      };
      fonts.enable = mkOption {
        type = types.bool;
        default = false;
      };
      containers.enable = mkOption {
        type = types.bool;
        default = false;
      };
    };

    services = {
      caddy.enable = mkOption {
        type = types.bool;
        default = false;
      };
      postgres.enable = mkOption {
        type = types.bool;
        default = false;
      };
    };

    # Data-driven access policies (hostnames or special tokens like "lan")
    policy = {
      allow = {
        web = mkOption {
          type = types.listOf types.str;
          default = [ "lan" ];
        };
        ssh = mkOption {
          type = types.listOf types.str;
          default = [ "lan" ];
        };
        postgres = mkOption {
          type = types.listOf types.str;
          default = [ ];
        };
      };
    };
  };
}
