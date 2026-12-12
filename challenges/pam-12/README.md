# Answer: Refuse a group with pam_succeed_if

```sh
sed -i '/^account .*pam_unix.so/i account required pam_succeed_if.so user notingroup contractors' /etc/pam.d/login
pamtester login carol acct_mgmt      # Authentication failure
```

- `pam_succeed_if` tests the user's account: `user ingroup G`, `user notingroup
  G`, `uid >= 1000`, `shell = /bin/bash`, `user in alice:bob`; conditions
  joined with `use_uid`, `quiet`, `quiet_success`, `quiet_fail` options.
- Fedora's stacks use `auth requisite pam_succeed_if.so uid >= 1000
  quiet_success` to keep system accounts from logging in.
- The `account` step is the place for "may this user log in": it also runs when
  sshd logs in with a key, which skips `auth`.

**Remember:** `account required pam_succeed_if.so user notingroup GROUP`.
