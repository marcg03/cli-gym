# Answer: Bold and italics in a synopsis

```roff
.SH SYNOPSIS
.B greet
.RB [ \-l ]
.I name
```

- `.B` bold, `.I` italic; `.BR`, `.RB`, `.IR` and the like alternate two fonts
  word by word, for text that touches: `.RB [ \-l ]` is `[` normal, `-l` bold,
  `]` normal. Inline, `\fB`, `\fI` and `\fR` switch fonts.
- In a synopsis: bold = type it literally, italic = replace it,
  `[ ]` = optional, `...` = repeatable, `a | b` = one of them.

**Remember:** bold literal, italic replaceable: `.B`, `.I`, `.RB`.
