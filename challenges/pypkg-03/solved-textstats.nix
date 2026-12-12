{ buildPythonPackage, setuptools }:
buildPythonPackage {
  pname = "textstats";
  version = "1.0";
  src = ./start/textstats;
  pyproject = true;
  build-system = [ setuptools ];
}
