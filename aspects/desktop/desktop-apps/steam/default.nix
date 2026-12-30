{utils, ...}: let
  steam-home = "/persistent/steam-home";
in {
  nixos = {pkgs, ...}: {
    programs.steam = {
      enable = true;
      package = pkgs.steam.override {
        extraEnv = {
          HOME = steam-home;
          XDG_DATA_HOME = "${steam-home}/.local/share";
          XDG_CONFIG_HOME = "${steam-home}/.config";
          XDG_STATE_HOME = "${steam-home}/.local/state";
          XDG_CACHE_HOME = "/home/anton/.cache";
          MANGOHUD_CONFIGFILE = "/home/anton/.config/MangoHud/MangoHud.conf";
        };
      };
    };

    programs.gamescope.enable = true;

    programs.gamemode.enable = true;
  };

  homeManager = {pkgs, ...}: let
    steam_games = utils.mkScript pkgs ./steam_games.clj;
  in {
    programs.mangohud = {
      enable = true;
      settings = {
        font_size = 15;
        font_size_text = 15;
        position = "top-right";
        no_display = true;
      };
    };

    systemd.user.services.steam-game-entries = {
      Unit = {
        Description = "Generate XDG entries for installed Steam games";
        ConditionPathIsDirectory = "${steam-home}/.local/share/Steam/steamapps";
      };
      Service = {
        Type = "oneshot";
        ExecStart = "${steam_games}/bin/steam_games";
      };
      Install.WantedBy = ["default.target"];
    };

    systemd.user.paths.steam-game-entries = {
      Unit.Description = "Watch the Steam library for game installs and removals";
      Path = {
        PathChanged = [
          "${steam-home}/.local/share/Steam/steamapps"
          "${steam-home}/.local/share/Steam/steamapps/downloading"
        ];
        Unit = "steam-game-entries.service";
      };
      Install.WantedBy = ["default.target"];
    };

    xdg.desktopEntries.steam = {
      name = "Steam";
      comment = "Steam";
      exec = "gamescope --steam -W 1920 -H 1080 -f -- steam %U";
      icon = "steam";
      terminal = false;
      categories = ["Network" "FileTransfer" "Game"];
      mimeType = ["x-scheme-handler/steam" "x-scheme-handler/steamlink"];
      prefersNonDefaultGPU = true;
      settings."X-KDE-RunOnDiscreteGpu" = "true";

      actions = {
        Store.exec = "steam steam://store";
        Community.exec = "steam steam://url/CommunityHome/";
        Library.exec = "steam steam://open/games";
        Servers.exec = "steam steam://open/servers";
        Screenshots.exec = "steam steam://open/screenshots";
        News.exec = "steam steam://openurl/https://store.steampowered.com/news";
        Settings.exec = "steam steam://open/settings";
        BigPicture = {
          name = "Big Picture";
          exec = "steam steam://open/bigpicture";
        };
        Friends.exec = "steam steam://open/friends";
      };
    };
  };

  persist.home.directories = [".steam" ".local/share/Steam" ".local/share/vulkan" ".cache/mesa_shader_cache"];
}
