# Answer: Start a login prompt on a VT

```sh
systemctl start getty@tty4.service
```

- `getty@.service` is a template: the instance name is the tty. It runs
  `agetty`, which prints the login prompt and starts `login`.
- logind starts them on demand (`autovt@`) when you switch to a VT;
  `serial-getty@ttyS0` serves serial consoles.

**Remember:** `systemctl start getty@ttyN`.
