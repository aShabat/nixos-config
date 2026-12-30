{inputs, ...}: {
  flake-file.inputs.somewm = {
    url = "github:trip-zip/somewm";
    inputs.nixpkgs.follows = "nixpkgs";
  };

  nixos = {host, ...}: {
    environment.systemPackages = [inputs.somewm.packages.${host.system}.somewm];
  };
}
