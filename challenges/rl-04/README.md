# Answer: Delete the word before the cursor

Press Up, Ctrl-W, type `backup/`, Enter, then Ctrl-D: 11 keys.

- Ctrl-W deletes back to the previous space, so a whole path goes at once.
  Alt-Backspace stops at `/` and other punctuation instead.
- Ctrl-U deletes everything before the cursor, Ctrl-K everything after it, and
  Ctrl-Y puts back what was deleted last.

**Remember:** Ctrl-W a word, Ctrl-U the line, Ctrl-Y to undo the cut.
