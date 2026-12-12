# Answer: Read a password without echo

```sh
#!/usr/bin/env bash
printf 'Password: '
saved=$(stty -g)
trap 'stty "$saved"' EXIT
stty -echo
IFS= read -r pw
echo
printf '%s\n' "$pw" > pw.txt
```

- `stty -echo` stops the echo; restoring the saved settings in an EXIT trap
  runs on normal exit and when Ctrl-C kills the script, so the terminal never
  stays blind.
- `read -s` does the same in bash alone, and restores the echo itself.

**Remember:** `saved=$(stty -g)`, `trap 'stty "$saved"' EXIT`, `stty -echo`.
