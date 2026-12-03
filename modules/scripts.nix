{lib, ...}: let
  getExecutable = pkgs: path: let
    file = lib.readFile path;
    firstLine = lib.head (lib.splitString "\n" file);
    secondWord = lib.removePrefix "#!/usr/bin/env " firstLine;
    executables = with pkgs; {
      bb = babashka;
    };
  in
    executables.${secondWord};

  getPkgs = pkgs: path: let
    file = lib.readFile path;
    secondLine = lib.elemAt (lib.splitString "\n" file) 1;
    pkgWords =
      if lib.hasInfix "pkgs:" secondLine
      then lib.splitString ";" (lib.head (lib.match ".*pkgs:(.*)" secondLine))
      else [];
  in
    lib.map (word: pkgs.${word}) pkgWords;

  getName = path: let
    baseName = lib.baseNameOf path;
    suffix = lib.head (lib.match ".*(\\..*)" baseName);
  in
    lib.removeSuffix suffix baseName;

  mkScript = pkgs: path: let
    executable = getExecutable pkgs path;
    extraPkgs = getPkgs pkgs path;
    name = getName path;
  in
    pkgs.writeShellApplication {
      name = name;
      runtimeInputs = [executable] ++ extraPkgs;
      text = ''
        exec ${lib.getExe executable} ${path} "$@"
      '';
    };
in {
  utils.mkScript = mkScript;
}
