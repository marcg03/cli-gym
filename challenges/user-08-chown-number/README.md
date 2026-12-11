# Answer: Give files to a uid with no account

```sh
chown -R 2000:2000 /srv/ci
```

- Kernel: `chown(2)` takes numbers and stores them in the inode. It doesn't
  know about accounts, so any number works.
- Userspace: only `chown alice` needs a lookup, done by the `chown` program
  through NSS before the call. `ls -l` shows `2000` until an account with that
  number exists, and then shows its name, with no change to the files.

**Remember:** `chown UID:GID` works for numbers no account has.
