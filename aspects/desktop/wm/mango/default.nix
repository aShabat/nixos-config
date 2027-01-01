{
  inputs,
  aspect-utils,
  ...
}: {
  flake-file.inputs.mangowm = {
    url = "github:mangowm/mango";
    inputs = {
      flake-parts.follows = "flake-parts";
      nixpkgs.follows = "nixpkgs";
    };
  };

  nixos = {pkgs, ...}: {
    imports = [inputs.mangowm.nixosModules.mango];
    programs.mango.enable = true;

    xdg.portal.wlr.settings.screencast = {
      chooser_type = "dmenu";
      chooser_cmd = "${pkgs.fuzzel}/bin/fuzzel -d -l 10 -p 'Select a source to share'";
    };
  };

  homeManager = {
    pkgs,
    config,
    host,
    ...
  }: {
    home.packages = with pkgs; [noctalia playerctl wireplumber wl-clipboard];

    home.file.".config/mango".source = config.lib.file.mkOutOfStoreSymlink ("/etc/nixos/aspects/desktop/wm/mango/configs/" + host.hostName);
    home.file.".config/mango-common".source = config.lib.file.mkOutOfStoreSymlink "/etc/nixos/aspects/desktop/wm/mango/configs/common";
  };

  provides.to-users.includes = [aspect-utils.self];

  persist.home.directories = [".local/state/noctalia"];
}
