# Python: the language standards and the import system

## pep
What is a PEP?
---
A Python Enhancement Proposal: the design document for a language,
library or packaging change, with a number and a status (Draft, Accepted,
Final, Rejected). Packaging PEPs define the interoperable standards that
pip, uv, build backends and PyPI all follow.

## pep8
What is PEP 8?
---
The style guide for Python code: 4-space indents, `snake_case` functions
and variables, `CapWords` classes, `UPPER_CASE` constants, imports at the
top grouped stdlib / third-party / local, spaces around operators.
Formatters (ruff format, black) apply most of it automatically.

## pep20
What is PEP 20?
---
The Zen of Python (`import this`): "Explicit is better than implicit",
"Readability counts", "There should be one obvious way to do it",
"Errors should never pass silently".

## pep257
What is PEP 257?
---
Docstring conventions: a triple-quoted string as the first statement of a
module, class or function; a one-line summary ending in a period, then a
blank line and details. Read at runtime as `obj.__doc__`, shown by
`help()`.

## pep484 (medium)
What is PEP 484, and what does Python do with type hints at runtime?
---
Type hints: `def f(x: int) -> str`. Python itself ignores them (they're
stored in `__annotations__`); checkers such as mypy and pyright use them.
Later PEPs added `list[int]` (585), `X | None` (604), `TypeAlias`,
generics syntax `def f[T](x: T)` (695).

## sys-path (medium)
In what order does `import x` search, and what comes first on `sys.path`?
---
Already imported (`sys.modules`), then each `sys.path` entry in order: the
script's folder (or the current folder for `-c`/`-m`/the REPL), then
`PYTHONPATH`, then the standard library, then site-packages. So a local
`json.py` hides the stdlib `json`; `python -P`/`-I` leaves out the first
entry.

## site-packages (medium)
What is site-packages, and what is a `.pth` file?
---
The folder where installed packages go, one per Python installation or
venv (`python -m site` shows it). A `.pth` file there adds the paths it
lists to `sys.path` at startup; editable installs use them.

## module-vs-package
Module, package, namespace package?
---
A module is one `.py` file. A package is a folder with `__init__.py`,
imported as a module whose submodules are its files. A folder without
`__init__.py` is still importable as a namespace package, which is why a
stray folder named like a library can hide the real one.

## dash-m (medium)
`python -m pkg` vs `python pkg/main.py`?
---
`-m` imports by module name and runs it as `__main__` (a package's
`__main__.py`): the current folder goes on `sys.path` and relative imports
work. Running a path puts the file's folder on `sys.path` instead, and
relative imports fail ("attempted relative import with no known parent
package").

## pep338
Which PEP defines `python -m`, and which standard module implements it?
---
PEP 338, "Executing modules as scripts", implemented by `runpy`: find a
module by its import name, then run its code as the program. From Python,
`runpy.run_module("pkg.tool", run_name="__main__")` does nearly the same.

## dash-m-steps (medium)
What happens, step by step, on `python -m pkg.tool`?
---
1. The kernel starts `python`; `-m pkg.tool` is just arguments to it. The
   rest is userspace.
2. Python puts the current folder first on `sys.path`.
3. `runpy` imports the parent package, so `pkg/__init__.py` runs first,
   then finds `pkg.tool` without importing it.
4. It runs the module's code with `__name__` set to `"__main__"`.

If the name is a package, step 4 runs its `__main__.py`; without one:
"'pkg' is a package and cannot be directly executed".

## pep366 (medium)
How does a module started with `-m` know its package, so that relative
imports work (PEP 366)?
---
By `__package__`. Its `__name__` is `"__main__"`, which says nothing about
the package, so `-m` also sets `__package__` to `"pkg"`, and `from .helper
import x` is resolved from that. Started by path (`python pkg/tool.py`),
`__package__` is `None`: no known parent package.

## dash-m-file-name (medium, react)
`python -m pkg.tool.py` prints the tool's top-level output, then fails with
"Error while finding module specification". Why both?
---
`-m` takes a module name, not a file name. `pkg.tool.py` means a module
`py` inside a package `pkg.tool`, so Python first imports `pkg.tool` as the
parent, which runs its top-level code, then finds that it is not a package.
Drop the `.py`.

## dash-m-safe-path (medium, react)
`python -m pkg.tool` works from the project folder, but `python -P -m
pkg.tool` says "No module named 'pkg'". Why?
---
`-P` keeps the current folder off `sys.path`. That stops a local
`random.py` from hijacking `python -m random`, but it also hides your own
package unless it is installed or on `PYTHONPATH`.

## dash-m-twice (medium, react)
You start `t/a.py` with `python -m t.a`, and something it imports does
`import t.a`. Why does the top-level code of `a.py` run twice?
---
The running copy is stored in `sys.modules` as `__main__`, not as `t.a`, so
the import doesn't find it and loads the file again. The two are separate
modules: each has its own globals and classes, so state set in one is
missing in the other. Keep `__main__` code thin and don't import it.

## dash-m-warning (medium, react)
`python -m pkg.tool` prints "RuntimeWarning: 'pkg.tool' found in
sys.modules after import of package 'pkg'". What causes it?
---
`pkg/__init__.py` imports `pkg.tool` itself. The package is imported first,
so the module is already loaded when `-m` runs its code a second time, as
`__main__`. Remove that import from `__init__.py`, or start the program
from another module, such as `pkg/__main__.py`.

## pycache
What is `__pycache__`?
---
Bytecode caches: `__pycache__/mod.cpython-313.pyc`, rebuilt when the
source changes. Safe to delete; `PYTHONDONTWRITEBYTECODE=1` or `-B` stops
writing them. `python -m compileall` precompiles.

## main-guard
Why `if __name__ == "__main__":`?
---
A module's `__name__` is `"__main__"` only when it is run as the program.
The guard keeps the program's code from running when the module is
imported (by tests, or by multiprocessing's spawn).
