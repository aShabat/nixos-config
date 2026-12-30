{
  homeManager = {config, ...}: {
    programs.yazi.enable = true;

    home.file.".config/yazi".source = config.lib.file.mkOutOfStoreSymlink "/etc/nixos/aspects/shell/yazi";

    xdg.mimeApps = {
      enable = true;
      defaultApplications."inode/directory" = ["yazi.desktop"];
    };
  };
}
