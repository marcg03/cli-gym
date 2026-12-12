# Answer: Fix a typo that locks out su

```sh
journalctl -t su
# su[391]: ... unable to dlopen(/nix/store/...-linux-pam-1.7.2/lib/security/pam_unx.so): ... No such file or directory
# su[391]: ... adding faulty module: /nix/store/...-linux-pam-1.7.2/lib/security/pam_unx.so
sed -i 's|pam_unx.so|pam_unix.so|' /etc/pam.d/su
```

- A module that can't be loaded fails every time ("Module is unknown"). Root
  still gets in here only because `pam_rootok` comes first.
- The same typo in `login`, `sshd` or `sudo` can lock out everyone, root
  included. When editing PAM, keep a root shell open and test from a second one
  (`pamtester`, `su`) before closing it.
- Locked out anyway: boot with `init=/bin/sh` or a rescue system and fix the
  file. On NixOS, boot the previous generation: `/etc/pam.d` comes from it.

**Remember:** journal `unable to dlopen` = a wrong module name or path in the stack.
