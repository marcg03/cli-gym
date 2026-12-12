# Answer: See what the tests print

```sh
pytest -s > out.txt
```

- pytest captures stdout/stderr and shows it only for failing tests; `-s`
  (`--capture=no`) lets it through. `-rA` adds a summary of every test's
  captured output instead; `-v` lists each test.

**Remember:** `pytest -s`.
