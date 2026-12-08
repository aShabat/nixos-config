{
  nixos = {
    pkgs,
    host,
    ...
  }: let
    toml = pkgs.formats.toml {};
    hostKernelModules =
      if host.name == "warden"
      then ["amdgpu"]
      else [];
  in {
    boot = {
      loader = {
        systemd-boot = {
          enable = true;
          configurationLimit = 30;
          consoleMode = "auto";
        };
        efi.canTouchEfiVariables = true;
      };
      plymouth = {
        enable = true;
        theme = "spinner";
      };
      consoleLogLevel = 3;
      kernelParams = [
        "quiet"
        "rt.udev.log_level=3"
        "rd.systemd.show_status=auto"
        # "plymouth.debug"
      ];
      kernelModules = hostKernelModules;
    };

    services.greetd = {
      enable = true;
      useTextGreeter = true;
      settings = {
        default_session = {
          command = "${pkgs.tuigreet}/bin/tuigreet";
        };
      };
    };

    console = {
      font = "spleen-12x24";
      packages = [pkgs.spleen];
    };

    environment.etc."tuigreet/config.toml".source = toml.generate "config.toml" {
      session.sessions_dirs = [
        "/run/current-system/sw/share/wayland-sessions"
        "/etc/desktop-sessions"
      ];
      remember = {
        username = true;
        session = true;
        user_session = true;
      };

      display = {
        issue = true;
      };

      user_menu = {
        enabled = false;
        min_uid = 1000;
        max_uid = 2000;
      };
      secret.mode = "hidden";

      background.kind = "matrix";
    };
    environment.pathsToLink = ["/share/wayland-sessions"];
    environment.etc."desktop-sessions/fish.desktop".text = ''
      [Desktop Entry]
      Name=Fish Terminal
      Comment=Start a login shell
      Exec=${pkgs.fish}/bin/fish -l
      Type=Application
    '';
  };

  persist.directories = ["/var/cache/tuigreet"];
}
