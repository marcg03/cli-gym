# Answer: A pattern that never reaches rg

```sh
rg -n '#define' > out.txt
```

- This is the shell, not rg. In bash, a word that starts with `#` begins a comment,
  so rg was started without a pattern.
- `#` is not special in the regex, so `'#define'` needs no backslash. Unquoted,
  `\#define` works too: there the backslash is for the shell, which removes it.
- zsh reads `#` as a comment in scripts, but not at the prompt by default.

**Remember:** quote the pattern for the shell, then escape only what the regex
treats as special.
