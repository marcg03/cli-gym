# Answer: Repeat for each word

```sh
for name in ana ben cara; do echo "hello $name"; done > out.txt
```

- `for var in words; do ...; done` runs the body once per word, with var set to
  it.
- A redirection after `done` catches the whole loop's output.

**Remember:** `for x in a b c; do ...; done`.
