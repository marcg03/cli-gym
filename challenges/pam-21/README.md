# Answer: Allow su only for wheel on NixOS

```nix
security.pam.services.su.requireWheel = true;
```

- It adds `auth required pam_wheel.so use_uid` right after `pam_rootok`, before
  `pam_unix`.
- NixOS generates every `/etc/pam.d/NAME` from `security.pam.services.NAME`:
  the files are links into the store, and a hand edit is undone by the next
  `nixos-rebuild switch`. See the result: `cat /etc/static/pam.d/su`.
- Other switches on each service: `rootOK`, `unixAuth`, `startSession`
  (pam_systemd), `setLoginUid`, `makeHomeDir`, `showMotd`, `limits`, `u2f.enable`,
  `fprintAuth`, `sshAgentAuth`; `text` replaces the whole file.

**Remember:** `security.pam.services.su.requireWheel = true;`
