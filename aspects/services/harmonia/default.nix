{
  lib,
  inputs,
  ...
}: {
  nixos = {
    services.harmonia.cache = {
      enable = true;
      signKeyPaths = [./key.secret];
    };

    networking.firewall.interfaces.wl0.allowedTCPPorts = [5000];

    system.extraDependencies = [
      inputs.self.nixosConfigurations.archer.config.system.build.toplevel
    ];
  };

  client.nixos = {
    nix.settings = {
      substituters = ["http://hierophant:5000"];
      trusted-public-keys = [(lib.trim (lib.readFile ./key.pub))];
    };
  };

  persist.directories = ["/var/lib/nix-cache"];
}
