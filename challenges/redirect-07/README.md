# Answer: Redirect several commands at once

```sh
{ echo '# fruits'; sort fruits.txt; } > out.txt
```

- `{ ...; }` groups commands, and a redirection after it applies to all of them.
- The spaces after `{` and the `;` before `}` are required.
- `( ... )` groups too, but runs the commands in a separate subshell.

**Remember:** `{ a; b; } > file` saves several outputs together.
