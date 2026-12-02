# Answer: Keep a 2FA secret in pass

```sh
pass otp insert otp/github < github-2fa.txt
pass otp otp/github
```

- The pass-otp extension stores the `otpauth://` URI in an entry and computes
  TOTP codes from it (`-c` copies the code). `pass otp append name` adds the URI
  to an existing password entry instead.
- `zbarimg -q --raw qr.png` reads the URI from a QR code screenshot.
- In NixOS: `pkgs.pass.withExtensions (exts: [ exts.pass-otp ])`.

**Remember:** `pass otp insert name < uri`, then `pass otp name`.
