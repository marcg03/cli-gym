# Answer: Keep only valid hex colors

```sh
grep -E '^#[[:xdigit:]]{6}$' colors.txt > out.txt
```

- `[[:xdigit:]]` is `0-9`, `a-f` and `A-F`: one class instead of three ranges.
- `^...$` and `{6}` make it exactly six: `#12345` and `#1234567` fail.
- In plain grep (BRE) the count is `\{6\}`.

**Remember:** `[[:xdigit:]]` is a hex digit, either case.
