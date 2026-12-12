# Answer: A file hides a standard module

```sh
python3 -c 'import json; print(json.__file__)'   # ./json.py, not the stdlib
mv json.py jsonnotes.py
```

- The script's folder comes first on `sys.path`, so a local `json.py`,
  `random.py` or `test.py` hides the standard module (and any stale
  `__pycache__/json.*.pyc`). Since 3.13 the error message names the
  shadowing file. `python -I` / `-P` leave the script's folder out.

**Remember:** check `module.__file__`; don't name files after modules.
