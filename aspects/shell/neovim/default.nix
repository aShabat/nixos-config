{lib, ...}: {
  homeManager = {
    pkgs,
    config,
    ...
  }: let
    concat-map-not-null = f: list: lib.concatLists (lib.filter (l: l != null) (lib.map f list));
    match-lines = regex: file:
      concat-map-not-null (line: lib.match regex (lib.trim line)) (
        lib.splitString "\n" (lib.readFile file)
      );
    lua-files = lib.filter (f: lib.hasSuffix ".lua" (lib.baseNameOf f)) (
      lib.filesystem.listFilesRecursive ./.
    );
    lua-pkgs-comments = lib.concatMap (match-lines ".*-- nixpkgs:(.*)") lua-files;
    lua-pkgs-split = lib.concatMap (lib.splitString ";") lua-pkgs-comments;
    pkgs-from-comment = comment: lib.getAttrFromPath (lib.splitString "." comment) pkgs;
    lua-pkgs = lib.map pkgs-from-comment lua-pkgs-split;
    runtimeInputs = with pkgs; [];
    my-nvim = pkgs.writeShellApplication {
      name = "nvim";
      runtimeInputs = runtimeInputs ++ lua-pkgs;
      text = ''
        exec ${pkgs.neovim-unwrapped}/bin/nvim "$@"
      '';
    };
  in {
    home.packages = [my-nvim];

    home.file.".config/nvim".source =
      config.lib.file.mkOutOfStoreSymlink "/etc/nixos/aspects/shell/neovim";

    systemd.user.services.nvim-pack-sync = {
      Unit.Description = "Install Neovim plugins pinned in nvim-pack-lock.json";
      Service = {
        Type = "oneshot";
        ExecStart = ''
          ${my-nvim}/bin/nvim --headless +qa
        '';
        Restart = "on-failure";
        RestartSec = "30s";
      };
      Install.WantedBy = ["default.target"];
    };
  };

  persist.home.directories = [
    ".local/state/nvim"
    ".local/share/nvim"
  ];
}
