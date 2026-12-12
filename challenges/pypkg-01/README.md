# Answer: Package a Python application

```nix
let pkgs = import <nixpkgs> { }; in
pkgs.python3Packages.buildPythonApplication {
  pname = "greet";
  version = "1.0";
  src = ./src;
  pyproject = true;
  build-system = [ pkgs.python3Packages.setuptools ];
}
```

- `pyproject = true` builds a wheel with the PEP 517 backend named in
  `build-system` and installs it; scripts get wrapped so they find their
  Python and packages.
- `buildPythonApplication` is for programs (not importable by other
  packages); `buildPythonPackage` for libraries.

**Remember:** `buildPythonApplication { pyproject = true; build-system = [ setuptools ]; }`.
