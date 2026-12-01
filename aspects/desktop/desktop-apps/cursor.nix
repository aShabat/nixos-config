{
  homeManager = {pkgs, ...}: {
    home.pointerCursor = {
      gtk.enable = true;
      size = 24;
      package = pkgs.phinger-cursors;
      name = "phinger-cursors-dark";
    };
  };
}
