{
  homeManager = {
    programs.opencode = {
      enable = true;
      settings.default_agent = "plan";
      mutableSettings = true;
      cli = {
        prompt.image_preview = true;
        session.image_preview = true;
      };
      settings.mcp.servers = {
        devenv = {
          type = "local";
          command = ["devenv" "mcp"];
        };
      };
    };
  };

  persist.home.directories = [
    ".config/opencode"
    ".local/share/opencode"
    ".local/share/opentui"
    ".local/state/opencode"
  ];
}
