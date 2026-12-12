let pkgs = import <nixpkgs> { }; in
pkgs.python3Packages.buildPythonApplication {
  pname = "wc2";
  version = "1.0";
  src = ./wc2;
  pyproject = true;
  build-system = [ pkgs.python3Packages.setuptools ];
  dependencies = [ (pkgs.python3Packages.callPackage ./textstats.nix { }) ];
}
