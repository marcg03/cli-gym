# Answer: Unlock a locked-out user

```sh
su alice                       # The account is locked due to 3 failed logins.
faillock --user alice --reset
```

- `pam_faillock preauth deny=3` refuses the user once three failures are on
  record, even with the right password, until `unlock_time` passes (600 s here)
  or root resets the tally.
- Nothing is locked in `/etc/shadow`: `passwd -S alice` shows `P`. The lock is
  only the tally in `/run/faillock`, which PAM reads.
- Older systems used `pam_tally2` and `pam_tally2 --user NAME --reset`.

**Remember:** `faillock --user NAME --reset`.
