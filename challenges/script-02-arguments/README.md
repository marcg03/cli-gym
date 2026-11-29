# Answer: Give arguments to a script

```sh
bash greet.sh Ana Ben 'Cara Lee' > out.txt
```

- A script gets its arguments like a function: `$1`, `"$@"`, `$#`. `$0` is the
  script's own name.
- Quote an argument with spaces, so it arrives as one.

**Remember:** `./script.sh arg1 'arg two'`.
