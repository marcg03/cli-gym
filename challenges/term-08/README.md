# Answer: Mark prompts for the terminal

```sh
PS1='\[\e]133;A\e\\\]'"$PS1"
```

- `ESC]133;A ESC\` marks where a prompt starts; foot remembers the marks and
  jumps between them.
- `\[ \]` around it tells readline that these bytes take no room on the line,
  or long commands wrap in the wrong place.

**Remember:** `PS1='\[\e]133;A\e\\\]'...`.
