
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
    echo "Start Notebook with: notebook"
    echo "Start JupyterLab with: lab"
  '';
}

