# Answer: Clear a service's failed state

```sh
systemctl reset-failed flaky
```

- A failed unit stays `failed` until it starts again or you reset it, so
  monitoring keeps alerting. Without a unit name it resets all of them.
- It also resets the start rate limit counter (`start-limit-hit`).
- `systemctl is-failed flaky` exits 0 while it is failed.

**Remember:** `systemctl reset-failed UNIT` forgets a unit's failure (and its restart counter).
