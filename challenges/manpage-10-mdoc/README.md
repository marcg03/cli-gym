# Answer: Fill in an mdoc page

```roff
.Sh NAME
.Nm greet
.Nd say hello to someone
```

- mdoc describes meaning, not fonts: `.Nm` name, `.Nd` description, `.Fl l`
  a flag (`-l`), `.Ar name` an argument, `.Op` optional, `.Xr ls 1` a
  reference. man (`-man`) is the older, font-based set: `.TH .SH .B .I`.
- groff and mandoc read both; a page starts with `.Dd` (mdoc) or `.TH` (man).

**Remember:** mdoc NAME: `.Nm` and `.Nd`.
