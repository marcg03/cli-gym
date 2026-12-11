# Answer: Clean up what mandoc reports

```sh
mandoc -T lint greet.1
```

- Each line is `file:line:column: LEVEL: message`, LEVEL from worst: UNSUPP,
  ERROR, WARNING, STYLE. Here: a `.TH` without a date, and a space at the end
  of a line.
- mandoc is a second formatter (BSD's), stricter than groff; `-T lint`
  checks without formatting, `-T utf8` formats.

**Remember:** `mandoc -T lint PAGE`.
