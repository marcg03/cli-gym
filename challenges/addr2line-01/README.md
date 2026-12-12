# Answer: Turn an address into a source line

```sh
addr2line -e app "$(grep -o '0x[0-9a-f]*' crash.log)" | sed 's/.*://; s/ .*//' > out.txt
addr2line -f -e app 0x1159       # function, then file:line
```

- addr2line maps addresses to source lines using the debug info (`-g`). For a
  PIE program, use the offset within the file, as crash reports print it.
  `-i` shows inlined callers, `-C` demangles.

**Remember:** `addr2line -f -e prog ADDR`.
