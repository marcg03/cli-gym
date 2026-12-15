# Answer: Stop several processes at once in htop

Type `\`, `worker`, Enter, Space, Space, `k`, Enter, `q`: 13 keys.

- `\` or F4 filters the list to matching command lines. Space tags the
  selected process and moves down; `c` tags it with its children, `U`
  untags all.
- With tags, `k` signals every tagged process instead of the selected one.

**Remember:** Space tags, `k` signals the tagged.
