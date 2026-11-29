function nix_man -a cmd pkg
    if set -q pkg
        set pkg $cmd
    end

    nix shell "nixpkgs#$pkg" --command man $cmd

end
