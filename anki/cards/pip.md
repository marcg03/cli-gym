# pip and virtual environments

## pep405
What is a virtual environment (PEP 405)?
---
A folder with its own `site-packages` and a `bin/python` that is the base
interpreter (symlinked or copied), plus `pyvenv.cfg` naming the base
(`home = ...`). Python sees `pyvenv.cfg` and uses that site-packages
instead of the system one. `python -m venv .venv`; nothing to activate:
`.venv/bin/python` is enough.

## activate
What does `source .venv/bin/activate` do?
---
Only shell convenience: puts `.venv/bin` first on PATH (so `python` and
`pip` are the venv's), sets `VIRTUAL_ENV` and the prompt; `deactivate`
undoes it. Running `.venv/bin/python` directly does the same for one
command.

## system-site-packages (medium)
What does `python -m venv --system-site-packages` change?
---
The venv also sees the base Python's installed packages (installed ones in
the venv win). Useful on NixOS: take big compiled packages from
`python3.withPackages` and pip-install the rest.

## pep668 (medium)
What is PEP 668's `externally-managed-environment` error?
---
An OS-managed Python marks itself with an `EXTERNALLY-MANAGED` file, and
pip then refuses to install into it, so it can't break OS tools. Use a
venv, `pipx`/`uv tool install` for programs, or the OS's packages;
`--break-system-packages` overrides it.

## pip-nixos (medium, react)
How do you get Python packages on NixOS when pip fails?
---
The Nix Python lives in the read-only store (and is externally managed).
Use `python3.withPackages (ps: [ ps.requests ])` (in a shell or the
system), a dev shell, or a venv in the project (`uv venv`/`python -m
venv`), where pip works; wheels with C extensions may need `nix-ld` or a
dev shell with the libraries.

## requirements-vs-constraints (medium)
`-r requirements.txt` vs `-c constraints.txt`?
---
`-r` installs what the file lists. `-c` installs nothing by itself: it only
limits the versions of whatever else gets installed (for example a
company-wide pin set).

## resolver (medium)
What does pip's resolver do when two packages want different versions?
---
Since pip 20.3 it backtracks over versions to find a set that satisfies
every requirement, and fails with `ResolutionImpossible` if none exists,
listing the conflicting requirements. `pip check` finds conflicts already
in an environment.

## pipx
What is pipx for?
---
Installing Python programs (black, httpie) each in its own venv, with
their commands linked into `~/.local/bin`, so their dependencies never
clash. `uv tool install` and `uvx` do the same.
