# Answer: Build a man page from scdoc

```sh
scdoc < greet.1.scd > greet.1
```

- scdoc reads only standard input and writes roff to standard output. Its
  markup: first line `name(section)`, `# SECTION`, `*bold*`, `_italic_`,
  tab-indented lines under a line for option lists.
- Other generators: help2man (from `--help`), pandoc (from Markdown),
  ronn, asciidoctor, sphinx (`-b man`), Rust's clap_mangen.

**Remember:** `scdoc < page.1.scd > page.1`.
