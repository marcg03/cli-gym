# Answer: Match file names with fd's glob mode

```sh
fd -g '*.test.js' src > out.txt     # or: fd '\.test\.js$' src
```

- fd's pattern is a regex matched anywhere in the name by default: `fd .test.js`
  also finds `c.test.jsx` and `dtest_js.md` (`.` is any character). `-g` makes it
  a glob on the whole name, like `find -name`.
- rg is the other way round: its pattern is a regex for contents, and `-g` takes
  a glob for file names.

**Remember:** fd takes a regex matched anywhere in the name; `fd -g '*.ext'` for a glob.
