# Answer: Stage one hunk

Press Enter on numbers.txt, Space to stage the first hunk, Esc, then `c`,
`spell two`, Enter, and `q`: 15 keys.

- Enter on a file opens its diff with the first hunk selected. Space stages it,
  `j` and `k` move between hunks.
- `a` switches to selecting single lines, `v` a range of lines.
- Tab moves between the unstaged and the staged side, where Space unstages.

**Remember:** Enter on the file, Space on the hunk.
