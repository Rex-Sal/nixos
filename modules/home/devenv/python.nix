
{ pkgs, ... }:

{
    packages = with pkgs; [
        git
        python312
        python312Packages.pip
        python312Packages.virtualenv
    ];

    scripts.pytouch.exec = ''
    (echo "#! /usr/bin/env nix-shell"; echo "#! nix-shell -i python3 -p python3") >> $1 && chmod +x $1    
    '';

    languages.python = {
        enable = true;
        package = pkgs.python312;
        venv.enable = true;
        venv.requirements = ./requirements.txt;
    };

    enterShell = ''
        echo "Entering python development environment"
        python --version
        pip --version
        echo "Use 'pytouch' to create python file with correct shebang"
    '';
}

