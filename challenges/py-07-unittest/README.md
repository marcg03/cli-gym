# Answer: Run the tests

```sh
python3 -m unittest discover -s tests
```

- Discovery finds `test*.py` files and runs `test*` methods of `TestCase`
  classes. `-v` lists each test, `-k NAME` selects some.

**Remember:** `python3 -m unittest discover -s tests -v`.
