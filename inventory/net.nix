{
  lan = "192.168.1.0/24";
  networks = {
    containers = "10.0.0.0/24";
  };

  hosts = {
    desktop = {
      ip = "192.168.1.5";
    };
    laptop = {
      ip = "192.168.1.4";
    };
    core_server = {
      ip = "192.168.1.2";
    };
    node6300_1 = {
      ip = "192.168.1.3";
    };
  };

  groups = {
    workstations = [
      "desktop"
      "laptop"
    ];
    servers = [ "core_server" ];
    nodes = [ "node6300_1" ];
  };
}
