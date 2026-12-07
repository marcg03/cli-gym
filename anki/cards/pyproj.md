# Python packaging standards

## sdist-vs-wheel
sdist vs wheel?
---
An sdist (`name-1.0.tar.gz`) is source plus metadata; installing it runs
its build backend. A wheel (`.whl`, PEP 427) is a zip already built,
unpacked straight into site-packages: fast, no compiler, no code run at
install.

## wheel-tags (medium)
What do the tags in `numpy-2.1.0-cp313-cp313-manylinux_2_17_x86_64.whl` mean?
---
Python tag (`cp313`: CPython 3.13), ABI tag (`cp313`, or `abi3`
stable ABI, `none`), platform tag (`manylinux_2_17_x86_64`: Linux with
glibc 2.17 or newer; `any`). `py3-none-any` is pure Python. pip picks the
most specific wheel that fits, else the sdist.

## pep517-518 (medium)
What do PEP 517 and 518 define?
---
518: `[build-system] requires = [...]` in pyproject.toml, the packages
needed to build. 517: `build-backend`, a module with
`build_wheel`/`build_sdist` hooks that frontends (pip, build, uv) call,
normally in an isolated env with those requirements installed. Backends:
setuptools, hatchling, flit-core, poetry-core, uv_build,
scikit-build-core, meson-python, maturin.

## pep621
What does PEP 621 put in `[project]`?
---
The project's metadata in a standard form: `name`, `version`,
`description`, `readme`, `requires-python`, `license`, `authors`,
`dependencies`, `optional-dependencies` (extras), `scripts`,
`entry-points`; `dynamic = ["version"]` when the backend computes it.

## pep440 (medium)
How does PEP 440 order and match versions?
---
`1.0a1 < 1.0b2 < 1.0rc1 < 1.0 < 1.0.post1 < 1.1.dev0 < 1.1`.
`~=1.4` means `>=1.4,<2`, `~=1.4.2` means `>=1.4.2,<1.5`, `==1.*`
wildcards; pre-releases only when asked or nothing else matches.

## pep508 (medium)
What can a PEP 508 dependency specifier contain?
---
`name[extra1,extra2] (versions) ; marker`, or `name @ URL` for a direct
reference. Markers: `python_version >= '3.11'`, `sys_platform ==
'win32'`, `platform_machine`, `extra == 'dev'`.

## pep660 (medium)
What is an editable install (PEP 660)?
---
`pip install -e .`: installs metadata and commands, but imports come from
the source folder (via a `.pth` or an import hook), so edits apply without
reinstalling. Adding dependencies or entry points still needs a reinstall.

## entry-points
What is an entry point / console script?
---
`[project.scripts] greet = "greet.cli:main"`: on install, the installer
writes `bin/greet`, which imports the module and calls the function with
the environment's Python. Plugins use `[project.entry-points."group"]`,
read with `importlib.metadata.entry_points()`.

## src-layout (medium)
Why put code in `src/`?
---
So the project folder is not on `sys.path`: tests and scripts import the
installed package, which catches files missing from the wheel. Flat
layout (`geo/` at the root) is simpler but imports the working copy.

## pep723
What is PEP 723?
---
Inline script metadata: a `# /// script` comment block in a single file
with `dependencies = [...]` and `requires-python`, so `uv run`, `pipx
run` or `hatch run` can make an environment for it.

## pep735
What is PEP 735?
---
Dependency groups: `[dependency-groups] dev = ["pytest", ...]` in
pyproject.toml, for development only, never published as package
metadata (unlike extras). `uv add --dev`, `pip install --group dev`.

## lock-vs-ranges (medium)
Ranges in pyproject.toml vs a lock file: who uses which?
---
Libraries declare ranges (`geo>=1.4,<2`) so they can coexist with others.
Applications also commit a lock file pinning every package, direct and
indirect, with hashes, for reproducible installs: `uv.lock`,
`poetry.lock`, `requirements.txt` from pip-compile, or the standard
`pylock.toml` (PEP 751).

## publishing
How does a release get to PyPI?
---
`python -m build` (or `uv build`) makes the sdist and wheel in `dist/`,
`twine check dist/*` validates them, `twine upload dist/*` (or `uv
publish`) uploads, first to TestPyPI if unsure. Versions can't be
re-uploaded; CI usually uses trusted publishing (OIDC) instead of tokens.
