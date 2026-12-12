# Answer: List the login sessions

```sh
loginctl list-sessions --no-legend | awk 'NR == 1 { print $1 }' > out.txt
loginctl session-status
who                        # the classic view
echo $XDG_SESSION_ID
```

- systemd-logind tracks who is logged in where, and gives each user
  `/run/user/UID` while they are.

**Remember:** `loginctl list-sessions`.
