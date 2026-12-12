# Answer: List the compiler's built-in macros

```sh
gcc -dM -E - < /dev/null | awk '$2 == "__SIZEOF_LONG__" {print $3}' > out.txt
gcc -dM -E - < /dev/null | sort
```

- `-dM -E` dumps every macro after preprocessing; with empty input that is the
  built-in ones: platform (`__linux__`, `__x86_64__`), sizes, `__GNUC__`,
  `__OPTIMIZE__` with `-O`. Add flags (`-O2`, `-march=native`) to see what they set.

**Remember:** `gcc -dM -E - < /dev/null`.
