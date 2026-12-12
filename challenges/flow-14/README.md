# Answer: Loop over all arguments

```sh
greet_all() { for n in "$@"; do echo "hello $n"; done; }
greet_all Ana Ben 'Cara Lee' > out.txt
```

- `"$@"` is every argument, each kept whole: here 3, not 4. Without quotes,
  `Cara Lee` would split.
- `$#` is how many arguments there are.

**Remember:** `for x in "$@"` goes through the arguments.
