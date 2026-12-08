{inputs, ...}: {
  flake-file.inputs = {
    nixpkgs.url = "github:nixos/nixpkgs/nixos-unstable";
    nixpkgs-stable.url = "github:nixos/nixpkgs/nixos-26.11";
  };

  nixos = {host, ...}: {
    nixpkgs = {
      config.allowUnfree = true;
      overlays = [
        (
          final: _: {
            stable = import inputs.nixpkgs-stable {
              inherit (host) system;
              config.allowUnfree = true;
            };
          }
        )
      ];
    };
  };
}
