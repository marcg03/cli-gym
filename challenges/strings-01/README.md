# Answer: Find text inside a program

```sh
strings agent | grep -o 'https://[^ ]*' > out.txt
strings agent | grep https
```

- `strings` prints every run of 4 or more printable characters in a file: URLs,
  paths, messages, keys. The first look at an unknown binary.

**Remember:** `strings file`.
