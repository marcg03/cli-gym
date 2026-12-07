# Packaging Python with Nix

## app-vs-package
`buildPythonApplication` vs `buildPythonPackage`?
---
Both build a Python project the same way. `buildPythonPackage` makes a
library that other packages depend on (it sits in `python3Packages`);
`buildPythonApplication` makes a program whose dependencies don't leak
into users' Python paths.

## pyproject (medium)
What do `pyproject = true` and `build-system` do?
---
Build a wheel with the PEP 517 backend from pyproject.toml (setuptools,
hatchling, poetry-core, flit-core...) listed in `build-system`, then install
it. The old `format = "setuptools"` style ran setup.py.

## dependencies (medium)
`dependencies`, `build-system`, `nativeCheckInputs`, `optional-dependencies`?
---
- `dependencies` (was `propagatedBuildInputs`): imported at runtime.
- `build-system`: only to build the wheel.
- `nativeCheckInputs`: only for tests (pytest, hypothesis).
- `optional-dependencies`: the extras, `{ socks = [ pysocks ]; }`.

## tests (medium)
How are a Python package's tests run in Nix?
---
In `installCheckPhase`, against the installed output: add
`pytestCheckHook` to `nativeCheckInputs`; skip some with `disabledTests`
or `disabledTestPaths`. `pythonImportsCheck = [ "mod" ];` at least checks
imports.

## runtime-deps-check (hard, react)
A Python build fails with "not satisfied by version" or "not installed" for
a dependency. Why?
---
`pythonRuntimeDepsCheckHook` compares pyproject.toml's dependencies with
what Nix provides. Add the missing one to `dependencies`, or for a
too-strict pin `pythonRelaxDeps = [ "name" ];` (`pythonRemoveDeps` to drop).

## with-packages (easy)
How do you get a Python interpreter with some packages from nixpkgs?
---
`python3.withPackages (ps: [ ps.requests ps.rich ])`: build it, put it in
`mkShell`'s `packages`, or `nix shell` it. No pip and no venv needed, and
the store stays read-only.

## pip (medium, react)
`pip install` fails on NixOS with "externally managed environment" or a
read-only file system. What are the options?
---
Use nixpkgs' packages (`withPackages`), package the missing one with
`buildPythonPackage`, or for a project with its own lock file use a venv
(`uv` or `python -m venv`) in a devShell; for compiled wheels, programs.nix-ld
or `uv2nix`/`poetry2nix` style tooling.

## same-python (hard)
Why use `python3Packages.callPackage` for your own Python libraries?
---
It fills in `buildPythonPackage` and the Python packages for one
interpreter, so your library and its users agree on the Python version.
Mixing `python311Packages` and `python313Packages` breaks imports.
`python3.override { packageOverrides = ...; }` changes a package for all.

## wrap-program (medium)
What does `wrapProgram` (makeWrapper) do?
---
Replaces `$out/bin/x` with a small script that sets the environment
(`--prefix PATH : ...`, `--set VAR value`, `--add-flags`) and runs the
original as `.x-wrapped`. Python builders wrap scripts like this so they
find their packages.
