# Answer: Turn on warnings

```sh
gcc -Wall -fsyntax-only bug.c 2> out.txt
```

- `-Wall` turns on the common warnings, `-Wextra` more. `-Werror` makes them
  errors. Warnings go to stderr.
- `-fsyntax-only` checks the code and writes nothing.

**Remember:** always build with `-Wall -Wextra`.
