let pkgs = import <nixpkgs> { }; in
pkgs.python3Packages.buildPythonApplication {
  pname = "slug";
  version = "1.0";
  src = ./src;
  pyproject = true;
  build-system = [ pkgs.python3Packages.setuptools ];
  nativeCheckInputs = [ pkgs.python3Packages.pytestCheckHook ];
}
