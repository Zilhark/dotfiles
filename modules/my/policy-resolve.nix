{ lib, config, ... }:
let
  net = config.my.inventory.net;

  # Parse tokens:
  # - "lan"
  # - "desktop"         (shorthand host)
  # - "host:desktop"
  # - "group:workstations"
  # - "net:containers"
  parseToken =
    token:
    if token == "lan" then
      {
        kind = "lan";
        name = "lan";
      }
    else if lib.hasPrefix "host:" token then
      {
        kind = "host";
        name = lib.removePrefix "host:" token;
      }
    else if lib.hasPrefix "group:" token then
      {
        kind = "group";
        name = lib.removePrefix "group:" token;
      }
    else if lib.hasPrefix "net:" token then
      {
        kind = "net";
        name = lib.removePrefix "net:" token;
      }
    else
      {
        kind = "host";
        name = token;
      }; # shorthand

  # Expand token -> list of hostnames (or "lan")
  # Note: net:* does not expand to hostnames, it expands to CIDRs (handled below).
  expandToNames =
    token:
    let
      t = parseToken token;
    in
    if t.kind == "lan" then
      [ "lan" ]
    else if t.kind == "host" then
      [ t.name ]
    else if t.kind == "group" then
      (net.groups.${t.name} or (throw "Unknown group: ${t.name}"))
    else if t.kind == "net" then
      [ ] # handled by tokensToCIDRs
    else
      throw "Unhandled token: ${token}";

  expandNames = tokens: lib.unique (lib.concatMap expandToNames tokens);

  nameToCIDR = name: if name == "lan" then net.lan else "${net.hosts.${name}.ip}/32";

  namesToCIDRs = names: map nameToCIDR names;

  # Source of truth: tokens -> CIDRs
  tokensToCIDRs =
    tokens:
    let
      toCIDRs =
        token:
        let
          t = parseToken token;
        in
        if t.kind == "lan" then
          [ net.lan ]
        else if t.kind == "net" then
          [ (net.networks.${t.name} or (throw "Unknown network: ${t.name}")) ]
        else if t.kind == "host" then
          [ "${net.hosts.${t.name}.ip}/32" ]
        else if t.kind == "group" then
          map (h: "${net.hosts.${h}.ip}/32") (net.groups.${t.name} or (throw "Unknown group: ${t.name}"))
        else
          throw "Unhandled token: ${token}";
    in
    lib.unique (lib.concatMap toCIDRs tokens);

in
{
  config.my.policyResolve = {
    inherit
      parseToken
      expandNames
      nameToCIDR
      namesToCIDRs
      tokensToCIDRs
      ;
  };
}
