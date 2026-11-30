{lib, ...}: {
  homeManager = {config, ...}: let
    config-files = lib.filesystem.listFilesRecursive ./_config;
    to-symlink = filename: {
      ".config/opencode/${filename}".source =
        config.lib.file.mkOutOfStoreSymlink "/etc/nixos/aspects/shell/opencode/_config/${filename}";
    };

    config-sources = lib.foldl' (acc: file: acc // to-symlink (lib.baseNameOf file)) {} config-files;
  in {
    programs.opencode = {
      enable = true;
      settings.default_agent = "plan";
      mutableSettings = true;
    };

    home.file = config-sources;
  };

  persist.home.directories = [
    ".config/opencode"
    ".local/share/opencode"
    ".local/share/opentui"
    ".local/state/opencode"
  ];
}
