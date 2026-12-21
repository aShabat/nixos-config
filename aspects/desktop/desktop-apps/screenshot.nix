{
  homeManager = {
    pkgs,
    user,
    ...
  }: let
    screenshot = pkgs.writeShellApplication {
      name = "screenshot";
      runtimeInputs = with pkgs; [slurp grim];
      runtimeEnv = {
        GRIM_DEFAULT_DIR = "/home/${user.userName}/Documents/Screenshots/";
      };
      text = "grim -g \"$(slurp)\"";
    };
  in {
    home.packages = [screenshot];
  };
}
