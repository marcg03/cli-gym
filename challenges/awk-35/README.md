# Answer: Print what lies between two markers

```sh
awk '/END CERT/ {f = 0} f; /BEGIN CERT/ {f = 1}' bundle.txt > out.txt
```

- The order matters: the end marker switches `f` off before the test, the
  start marker switches it on after, so neither marker prints.
- A range `/BEGIN/,/END/` includes both markers.

**Remember:** A flag variable, switched on and off around the print.
