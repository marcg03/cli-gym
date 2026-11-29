# Answer: Test whether a file exists

```sh
if [ -f config.txt ]; then
  echo 'config found'
else
  echo 'config missing'
fi > out.txt
```

- `if cmd; then ...; else ...; fi` picks a branch by cmd's exit status.
- `[ ... ]` is the test command. `-f` is true for a file, `-d` for a folder,
  `-e` for anything, `-s` for a non-empty file.
- The spaces inside the brackets are required.
- One line works too: `if [ -f config.txt ]; then echo found; fi`.

**Remember:** `if [ -f file ]; then ...; fi`.
