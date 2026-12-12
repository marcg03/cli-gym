# Answer: Create a virtual environment

```sh
python3 -m venv .venv
. .venv/bin/activate     # then python and pip are the venv's
```

- A venv is a folder with its own `site-packages`: packages installed there
  don't touch the system. `deactivate` leaves it.

**Remember:** `python3 -m venv .venv`, `. .venv/bin/activate`.
