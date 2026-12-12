# Answer: Run the tests

```sh
python3 -m unittest discover -s tests 2>&1 | sed -n 's/^FAIL: \([a-z_]*\).*/\1/p' > out.txt
```

- Discovery finds `test*.py` files and runs `test*` methods of `TestCase`
  classes. `-v` lists each test, `-k NAME` selects some.

**Remember:** `python3 -m unittest discover -s tests -v`.
