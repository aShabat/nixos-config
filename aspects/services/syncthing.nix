{
  nixos = {
    services.syncthing = {
      enable = true;
      user = "anton";
      guiAddress = "0.0.0.0:8384";
    };

    networking.firewall.interfaces.wl0.allowedTCPPorts = [8384];
  };

  persist.directories = [
    {
      directory = "/var/lib/syncthing";
      user = "anton";
    }
  ];
}
