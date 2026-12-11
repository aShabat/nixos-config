{den, ...}: {
  den.schema.host = {
    includes = with den.aspects; [
      den.batteries.user-aspects

      boot
      close-lid
      swap
      nix
      nixpkgs
      impermanence
      networking
      printing
      ssh
      ssh.netbird

      services.syncthing
    ];
  };
}
