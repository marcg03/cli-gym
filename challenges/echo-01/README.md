# Answer: Write without a newline

```sh
echo -n ready > flag.txt      # or: printf ready > flag.txt
```

- echo adds a newline; `-n` leaves it out, `-e` reads escapes like `\t`.
  printf adds nothing you don't ask for.

**Remember:** `echo -n`, or printf.
