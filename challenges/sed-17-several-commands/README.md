# Answer: Run several commands at once

```sh
sed -e '/^;/d' -e '/^$/d' app.ini > out.txt
```

- Each `-e` adds a command; sed runs them all, in order, on every line.
- The same in one string, separated by `;`: `sed '/^;/d; /^$/d'`.

**Remember:** `sed -e cmd1 -e cmd2` (or `'cmd1; cmd2'`) chains edits.
