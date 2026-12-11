# Answer: Write options in scdoc

```scdoc
# OPTIONS

*-l*
	Shout the greeting.
```

```sh
scdoc < greet.1.scd > greet.1
```

- An option list in scdoc is a line with the term, then its text indented by
  one tab. Spaces instead of a tab are an error.

**Remember:** term line, then a tab-indented line.
