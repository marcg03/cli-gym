# Answer: Find what listens on a port

```sh
ss -ltnpH 'sport = :8080' | sed 's/.*(("\([^"]*\)".*/\1/' > out.txt
```

- `ss` lists sockets: `-l` listening, `-t` TCP, `-n` numbers instead of names,
  `-p` the process. The last column shows `users:(("name",pid=...))`.
- `lsof -i :8080` answers the same question.

**Remember:** `ss -ltnp` shows who listens where.
