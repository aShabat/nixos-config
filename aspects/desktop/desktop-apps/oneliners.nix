{inputs, ...}: {
  nixos = {pkgs, ...}: {
    services.udev.packages = with pkgs; [bazecor];
  };

  homeManager = {
    pkgs,
    host,
    ...
  }: {
    programs.discord = {
      enable = true;
      package =
        (import inputs.nixpkgs-stable {
          inherit (host) system;
          config.allowUnfree = true;
        }).discord;
    };
    xdg.configFile."discord/settings.json".enable = false;

    home.packages = with pkgs; [
      telegram-desktop
      zapzap
      bazecor
      libreoffice
      nemo-with-extensions
      spotify
    ];

    home.sessionVariables = {
      QT_QPA_PLATFORMTHEME = "xdgdesktopportal";
      TDESKTOP_USE_GTK_FILE_DIALOG = "1";
    };
  };

  persist.home.directories = [
    ".local/share/pki"
    ".pki"
    ".config/discord"
    ".local/share/TelegramDesktop"
    ".local/share/ZapZap"
    ".config/ZapZap"
    ".config/Bazecor"
    ".config/libreoffice"
    ".config/spotify"
  ];
}
