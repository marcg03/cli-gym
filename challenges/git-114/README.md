# Answer: Catch whitespace errors before committing

```sh
git diff --cached --check > out.txt
```

- It prints `file:line: trailing whitespace.` and the line, and exits non-zero
  when it finds any: usable as a pre-commit check.
- What counts is set by `core.whitespace` (trailing space, space before tab,
  blank lines at end of file...). `git apply --whitespace=fix` repairs them in
  patches.

**Remember:** `git diff --check` reports whitespace errors in the changes; `--cached` for staged ones.
