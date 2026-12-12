# Answer: Package a Python library

```nix
{ buildPythonPackage, setuptools }:
buildPythonPackage {
  pname = "textstats";
  version = "1.0";
  src = ./textstats;
  pyproject = true;
  build-system = [ setuptools ];
}
```

- `buildPythonPackage` makes a library other packages can depend on.
  `python3Packages.callPackage` fills in `buildPythonPackage`,
  `setuptools` and the other Python packages, for the same Python.

**Remember:** libraries: `buildPythonPackage` + `python3Packages.callPackage`.
