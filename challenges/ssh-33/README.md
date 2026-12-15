# Answer: List a remote folder whose name has a space

```sh
ssh ops@localhost "ls 'my reports'" > out.txt
```

- `ssh ops@localhost ls 'my reports'` runs `ls my reports` on the server:
  your quotes are used up by your own shell. Wrap the whole command, with
  inner quotes for the remote shell: `"ls 'my reports'"`.
- For a name held in a variable: `ssh host "ls $(printf %q "$dir")"`.
- The remote command runs under the user's login shell with `-c`, not under
  your shell.

**Remember:** ssh joins its arguments with spaces and the remote shell splits them again: quote for the remote side too.
