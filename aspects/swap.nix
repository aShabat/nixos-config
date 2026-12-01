{
  nixos = {
    swapDevices = [
      {
        device = "/persistent/swapfile";
        size = 16 * 1024;
      }
    ];
  };
}
