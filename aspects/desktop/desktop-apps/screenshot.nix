{
  homeManager = {
    pkgs,
    user,
    ...
  }: let
    screenshot = pkgs.writeShellApplication {
      name = "screenshot";
      runtimeInputs = with pkgs; [slurp grim];
      text = ''
        geometry="$(slurp)" || exit 0
        file="/home/${user.userName}/Documents/Screenshots/$(date +%Y%m%d_%Hh%Mm%Ss)_grim.png"
        grim -g "$geometry" "$file"
        wl-copy --type image/png < "$file"
      '';
    };
  in {
    home.packages = [screenshot];
  };
}
