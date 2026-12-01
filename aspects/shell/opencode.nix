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
    };
  };

  persist.home.directories = [
    ".config/opencode"
    ".local/share/opencode"
    ".local/share/opentui"
    ".local/state/opencode"
  ];
}
