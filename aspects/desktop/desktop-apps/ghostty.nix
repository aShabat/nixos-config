{
  homeManager = {pkgs, ...}: {
    home.packages = with pkgs; [
      nerd-fonts.fira-code
      unifont
      unifont_upper
      unifont-csur
      nerd-fonts.victor-mono
      uiua386
    ];
    programs = {
      ghostty = {
        enable = true;
        clearDefaultKeybinds = true;
        settings = {
          font-size = 12;
          font-family = [
            "Firacode Nerd Font Mono"
            "Uiua386"
            "Unifont"
            "Unifont Upper"
            "Unifont CSUR"
          ];
          font-family-italic = [
            "VictorMono Nerd Font Mono"
          ];
          font-family-bold-italic = [
            "VictorMono NFM Bold Oblique"
          ];
          font-variation-bold-italic = "wght=800";
          font-feature = "cv01,cv02,cv16,cv18,cv25,cv26,cv27,cv28,cv29,cv30,cv31,,ss01,ss02,ss03,ss04,ss05,ss06,ss07,ss08,ss09,zero";
          keybind = [
            "alt+shift+equal=increase_font_size:1"
            "alt+minus=decrease_font_size:1"
            "alt+equal=reset_font_size"
            "alt+digit_0=reset_font_size"
            "alt+shift+r=reload_config"
            "alt+c=copy_to_clipboard"
            "alt+v=paste_from_clipboard"
          ];

          confirm-close-surface = false;
        };
      };
    };
  };
}
