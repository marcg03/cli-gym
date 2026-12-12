# The solved package: tools put its build inputs in the drill's store.
{ pkgs }:
pkgs.python3Packages.buildPythonApplication {
  pname = "slug";
  version = "1.0";
  src = ./start/src;
  pyproject = true;
  build-system = [ pkgs.python3Packages.setuptools ];
  nativeCheckInputs = [ pkgs.python3Packages.pytestCheckHook ];
  disabledTests = [ "test_download" ];
}
