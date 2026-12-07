{
  homeManager = {pkgs, ...}: {
    home.pointerCursor = {
      enable = true;
      gtk.enable = true;
      size = 24;
      package = pkgs.phinger-cursors;
      name = "phinger-cursors-dark";
    };
  };
}
