{
  nixos = {
    swapDevices = [
      {
        device = "/persistent/swapfile";
        size = 16 * 1024;
      }
    ];

    zramSwap = {
      enable = true;
      memoryPercent = 25;
    };
  };
}
