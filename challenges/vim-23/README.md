# Answer: Indent a line

Type `j`, `>>`, then `:wq` Enter: 7 keys.

- `>>` indents the line by `shiftwidth`, `<<` unindents it. The gym sets four
  spaces; stock vim uses one tab.
- `>` takes motions too: `>j` indents two lines, `>ip` a paragraph.

**Remember:** >> indents, << unindents.
