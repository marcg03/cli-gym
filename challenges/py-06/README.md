# Answer: Run without assertions

```sh
python3 -O report.py > out.txt
```

- `-O` removes `assert` statements and sets `__debug__` to False. So never use
  assert for checks that must always run, like input validation.

**Remember:** `-O` drops asserts; don't validate with assert.
