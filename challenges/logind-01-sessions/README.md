# Answer: List the login sessions

```sh
loginctl list-sessions     # SESSION UID USER SEAT TTY
loginctl session-status
who                        # the classic view
echo $XDG_SESSION_ID
```

- systemd-logind tracks who is logged in where, and gives each user
  `/run/user/UID` while they are.

**Remember:** `loginctl list-sessions`.
