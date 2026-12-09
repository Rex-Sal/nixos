
{ pkgs, ... }:

{
    # Python environment
    languages.python = {
        enable = true;
        package = pkgs.python312;
        venv.enable = true;
        venv.requirements = ''
        jupyter
        notebook
        ipykernel
        numpy
        pandas
        matplotlib
        seaborn
        scipy
        scikit-learn
        '';
    };

    scripts.pytouch.exec = ''
        (echo "#! /usr/bin/env nix-shell"; echo "#! nix-shell -i python3 -p python3") >> $1 && chmod +x $1    
    '';

    # Development packages
    packages = with pkgs; [
        git
        gcc
        pkg-config
    ];

    # Environment variables
    env = {
        PYTHONUNBUFFERED = "1";
    };

    # Shell scripts
    scripts = {
        notebook.exec = ''
        jupyter notebook --ip=0.0.0.0 --no-browser
        '';

        lab.exec = ''
        jupyter lab --ip=0.0.0.0 --no-browser
        '';
    };

    # Enter shell message
    enterShell = ''
        echo "Python Jupyter development environment"
        echo "Python: $(python --version)"
        echo "Jupyter Notebook: notebook"
        echo "JupyterLab: lab"
    '';
}

