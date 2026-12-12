# Answer: Make a man page from --help

```sh
help2man -n 'say hello to someone' -o greet.1 ./greet
```

- help2man runs the program with `--help` and `--version` and turns the
  output into a page: options from lines starting with `-`, the version into
  the footer. `-n` sets the NAME description, `-o` the file (else stdout),
  `-N` drops the "see the info manual" paragraph.
- GNU tools build their man pages this way, which is why they are short and
  point to the info manual.

**Remember:** `help2man -n DESCRIPTION -o FILE ./prog`.
