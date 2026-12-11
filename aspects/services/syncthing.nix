{
  nixos = {
    services.syncthing = {
      enable = true;
      guiAddress = "0.0.0.0:8384";
    };

    networking.firewall.interfaces.wl0.allowedTCPPorts = [8384];
  };
}
