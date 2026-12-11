# Answer: Tell a timeout from a failure

```sh
for j in jobs/*; do
  timeout 1 "$j"
  if [ $? -eq 124 ]; then echo "${j#jobs/}"; fi
done
```

- timeout exits 124 when it stopped the command, otherwise with the command's own
  status. A command that itself exits 124 looks the same; `timeout
  --preserve-status` hands back the killed command's status (143 = 128 + TERM)
  instead.
- Other reserved codes: 126 found but not executable, 127 not found, 128+N
  killed by signal N (130 Ctrl-C, 137 KILL, 143 TERM).

**Remember:** `timeout` exits 124 on timeout; 126 not executable, 127 not found, 128+N signal N.
