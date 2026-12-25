{
  homeManager = {pkgs, ...}: {
    home.packages = with pkgs; [rusty-path-of-building];
  };

  persist.home.directories = [
    ".local/share/RustyPathOfBuilding"
    ".local/share/RustyPathOfBuilding2"
  ];
}
