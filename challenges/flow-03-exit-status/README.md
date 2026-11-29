# Answer: Read the exit status

```sh
grep root users.txt
echo $? > out.txt
```

- `$?` holds the exit status of the last command. Read it right away: the next
  command replaces it.
- grep returns 0 when it found something, 1 when not, 2 on an error.

**Remember:** `echo $?` shows how the last command ended.
