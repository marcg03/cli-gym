let pkgs = import <nixpkgs> { }; in
pkgs.python3Packages.buildPythonApplication {
  pname = "fetch";
  version = "1.0";
  src = ./src;
  pyproject = true;
  build-system = [ pkgs.python3Packages.setuptools ];
}
