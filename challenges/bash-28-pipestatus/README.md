# Answer: Get the status of one command in a pipe

```sh
grep ERROR app.log | sort | head -n 3
echo "${PIPESTATUS[0]}" > out.txt        # 1: grep found nothing
```

- `$?` is the last command's status. `PIPESTATUS` holds every command's, and
  is overwritten by the next command, so read it right away.

**Remember:** `${PIPESTATUS[@]}`.
