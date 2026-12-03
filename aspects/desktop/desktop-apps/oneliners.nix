{
  nixos = {pkgs, ...}: {
    services.udev.packages = with pkgs; [bazecor];
  };

  homeManager = {pkgs, ...}: {
    programs.discord.enable = true;
    xdg.configFile."discord/settings.json".enable = false;

    home.packages = with pkgs; [
      telegram-desktop
      zapzap
      bazecor
      libreoffice
      nemo
      spotify
    ];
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
