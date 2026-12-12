# Answer: Fix a user who can't log in

```sh
su - bob -c 'su alice'    # Your account has expired; please contact your system administrator
chage -l alice            # Account expires: Jan 01, 1970
chage -E -1 alice         # never expires
```

- Her password is right: the `auth` step passes, the `account` step refuses.
  There `pam_unix` checks expiry and forced password changes, and other modules
  can refuse too: `pam_nologin`, `pam_access`, `pam_time`, `pam_faillock`.
- Root's `su alice` works: `pam_rootok` skips `auth`, and shadow's su (the one
  NixOS ships) prints the account error followed by `(Ignored)` when the caller
  is root.
- A locked password (`passwd -S`: L) fails `auth` instead.

**Remember:** right password, still refused: the `account` step; `chage -l USER`.
