# The solved package: tools put its build inputs in the drill's store.
{ pkgs }:
pkgs.python3Packages.buildPythonApplication {
  pname = "fetch";
  version = "1.0";
  src = ./start/src;
  pyproject = true;
  build-system = [ pkgs.python3Packages.setuptools ];
  dependencies = [ pkgs.python3Packages.requests ];
}
