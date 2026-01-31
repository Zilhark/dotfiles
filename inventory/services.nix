{
  caddy = {
    # inventory-driven vhosts (values are extraConfig blocks)
    vhosts = {
      "core.home.cool_name" = ''
        respond "Caddy internal TLS is working" 200
      '';

    };

    globalConfig = ''
      local_certs
    '';
  };
}
