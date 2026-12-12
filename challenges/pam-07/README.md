# Answer: Count failed logins with faillock

```sh
faillock --user alice
# alice:
# When                Type  Source                                           Valid
# 2026-12-11 12:38:18 TTY   /dev/pts/0                                           V
# 2026-12-11 12:38:23 TTY   /dev/pts/0                                           V
```

- `pam_faillock` keeps one file per user in `/run/faillock` (the tally): `preauth`
  refuses a user with `deny` recent failures, `authfail` records a failure,
  `authsucc` clears the user's records.
- `faillock` alone lists every user; `V` marks failures still inside the window.
- Lockouts count per target user, not per caller: bob guessing alice's
  password locks alice out.

**Remember:** `faillock --user NAME`.
