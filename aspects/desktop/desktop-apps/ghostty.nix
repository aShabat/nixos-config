{inputs, ...}: {
  flake-file.inputs.uiua = {
    url = "github:uiua-lang/uiua";
    inputs = {
      nixpkgs.follows = "nixpkgs";
      flake-parts.follows = "flake-parts";
    };
  };
  homeManager = {
    pkgs,
    host,
    ...
  }: let
    uiua_pkgs = inputs.uiua.packages.${host.system};
  in {
    home.packages = with pkgs; [
      nerd-fonts.fira-code
      unifont
      unifont_upper
      unifont-csur
      nerd-fonts.victor-mono
      uiua_pkgs.fonts
    ];
    programs = {
      ghostty = {
        enable = true;
        clearDefaultKeybinds = true;
        settings = {
          font-size = 12;
          font-family = [
            "Firacode Nerd Font Mono"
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
          font-codepoint-map = [
            "U+2198,U+2199,U+2202,U+2208,U+220A,U+221A,U+221E,U+2227-U+2229,U+222B,U+2260,U+2261,U+2264,U+2265,U+2282,U+2283,U+229C,U+22A2,U+22A3,U+22A5,U+2305,U+2500,U+250C,U+2514,U+2574,U+25A1,U+25C7,U+25E0,U+25E1,U+25EB,U+25F0,U+25F4=Uiua386h"
          ];

          confirm-close-surface = false;
        };
      };
    };
  };
}
