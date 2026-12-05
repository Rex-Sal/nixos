
{ pkgs, ... }:

{
  packages = with pkgs; [
    git
    python312
    python312Packages.pip
    python312Packages.virtualenv
  ];

  languages.python = {
    enable = true;
    package = pkgs.python312;
    venv.enable = true;
    venv.requirements = ./requirements.txt;
  };

  enterShell = ''
    echo "🐍 Python development environment ready!"
    python --version
    pip --version
  '';
}

