# Answer: Run a command as another user

```sh
su alice -c 'touch /tmp/from-alice.txt'
```

- `su user -c 'cmd'` runs one command as that user. Root needs no password.
- `su - alice` opens a login shell as alice, in her home. `sudo -u alice cmd`
  does the same where sudo is set up.

**Remember:** `su user -c 'command'`.
