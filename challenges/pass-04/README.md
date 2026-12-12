# Answer: Store a password with extra lines

```sh
pass insert -m vps/hetzner < hetzner.txt
rm hetzner.txt
```

- `-m` (multiline) reads everything until end of input. By convention the first
  line is the password (what `pass -c` copies) and the rest is notes: user, URL,
  recovery codes. browserpass and pass-otp read `user:` and `otpauth://` lines.

**Remember:** `pass insert -m name < file`; first line = password.
