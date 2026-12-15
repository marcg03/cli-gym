# Answer: Count clients connected to a port

```sh
ss -Htn state established '( dport = :5432 )' | wc -l > out.txt
```

- `grep 5432` over `ss -tn` also counts the listening socket and the
  server's own ends of each connection (local port 5432).
- Filters: `state established|listening|time-wait|...`, `sport`/`dport`
  with `= != < > <= >=`, `src`/`dst ADDR[/prefix]`, joined by `and`, `or`,
  `not` in parentheses. Quote them for the shell.
- With `state X`, ss leaves the State column out.

**Remember:** `ss state STATE '( dport = :PORT )'` filters by state and port in ss itself.
