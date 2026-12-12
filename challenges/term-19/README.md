# Answer: The prompt overwrites itself

```sh
PS1='\[\e[1;32m\]\u@\h\[\e[0m\]:\[\e[1;34m\]\w\[\e[0m\]\$ '
```

- Readline counts every byte of the prompt as a column unless it sits between
  `\[` and `\]`. Color codes take no room on screen, so it thinks the prompt
  is longer than it is and wraps lines in the wrong place.
- zsh's equivalent is `%{ %}`, or its `%F{green}` colors, which need none.

**Remember:** escapes in PS1 go inside `\[ \]`.
