# Answer: Write the smallest man page

```roff
.TH GREET 1
.SH NAME
greet \- say hello to someone
```

- `.TH NAME SECTION [DATE [SOURCE [MANUAL]]]` starts the page and makes the
  header and footer. `.SH` starts a section; the usual ones are NAME,
  SYNOPSIS, DESCRIPTION, OPTIONS, EXIT STATUS, ENVIRONMENT, FILES, SEE ALSO.
- The NAME line `name \- description` is what mandb indexes for whatis and
  apropos. `\-` is a real minus; a plain `-` may print as a hyphen.

**Remember:** `.TH`, then `.SH NAME` with `name \- what it does`.
