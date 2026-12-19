{
  homeManager = {pkgs, ...}: {
    home.packages = with pkgs; [rusty-path-of-building];

    xdg.desktopEntries = {
      PathOfBuilding = {
        name = "PathOfBuilding";
        categories = ["Application"];
        exec = "rusty-path-of-building poe1";
      };
      PathOfBuilding2 = {
        name = "PathOfBuilding2";
        categories = ["Application"];
        exec = "rusty-path-of-building poe2";
      };
    };
  };

  persist.home.directories = [
    ".local/share/RustyPathOfBuilding"
    ".local/share/RustyPathOfBuilding2"
  ];
}
