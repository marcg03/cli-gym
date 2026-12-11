# Answer: List the options

```roff
.SH OPTIONS
.TP
.B \-l
Shout the greeting.
.TP
.BI \-n " count"
Greet
.I count
times.
```

- `.TP` is a tagged paragraph: the next line is the tag (the option), the
  lines after it the indented text. `.IP` indents a paragraph with an optional
  tag on the same line; `.PP` starts a plain paragraph.
- `.BI \-n " count"`: bold `-n`, then italic ` count` (quotes keep the space).

**Remember:** `.TP`, tag line, text.
