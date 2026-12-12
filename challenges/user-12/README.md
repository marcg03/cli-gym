# Answer: Unlock a new account

```sh
passwd -S carol      # carol L ...: locked
passwd carol         # set one; or: echo carol:NEW | chpasswd
```

- `useradd` writes `!` as the password hash in `/etc/shadow`: no password can
  match it, so the account is locked until someone sets one.
- Userspace only: `/etc/shadow` is read by PAM (`pam_unix`) in `login`, `su`
  or `sshd`. The kernel has no idea what a password is.
- `passwd -l` locks again by putting `!` in front of the hash; `usermod -p`
  wants an already hashed value.

**Remember:** new account = `!` in shadow: `passwd NAME` unlocks it.
