# Answer: List login sessions

```sh
loginctl list-sessions > out.txt
```

- `loginctl` manages logins: `list-users`, `show-session ID`,
  `terminate-session ID`, and `enable-linger user` to keep a user's services
  running after logout.

**Remember:** `loginctl list-sessions`.
