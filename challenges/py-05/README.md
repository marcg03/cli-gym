# Answer: Import a module from another folder

```sh
PYTHONPATH=lib python3 app.py > out.txt
```

- Python looks for modules in the script's folder, then `PYTHONPATH`, then the
  installed packages. `python3 -c 'import sys; print(sys.path)'` shows the list.

**Remember:** `PYTHONPATH=dir`, `sys.path`.
