# Answer: Pin what is installed

```sh
.venv/bin/pip freeze > requirements.txt
```

- `pip freeze` prints `name==version` for each installed package, so
  `pip install -r` reproduces the environment. It pins everything,
  including indirect dependencies; tools such as `uv pip compile` or
  `pip-compile` pin from a short list of direct ones instead.

**Remember:** `pip freeze > requirements.txt`.
