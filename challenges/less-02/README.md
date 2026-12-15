# Answer: Save the end of a log from where trouble starts

Search with `/FATAL` Enter (the match becomes the top line), then `|$`, type
`cat > tail.txt` and Enter, then `q`: 25 keys.

- `| m cmd` pipes a part of the input to a shell command: from mark `m` to the
  current screen. `$` as the mark means from the top of the screen to the end
  of the file, `^` from the start of the file through the screen.
- With a letter mark (`ma` earlier, `|a` later), the whole current screen is
  included, so the end isn't one exact line.
- Searches are case-sensitive unless you start less with `-i` (or type `-i`
  inside it); `fatal` on line 40 doesn't match.

**Remember:** |$ pipes from the top of the screen to the end of the file.
