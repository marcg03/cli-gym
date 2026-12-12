# Answer: Set login limits on NixOS

```nix
security.pam.loginLimits = [
  { domain = "alice"; type = "soft"; item = "nofile"; value = "4096"; }
];
```

- It is the default of every service's `security.pam.services.NAME.limits`: each
  stack gets `session required pam_limits.so conf=/nix/store/...-limits.conf`.
  Set `limits` on one service to give it its own list.
- The fields are the columns of `limits.conf(5)`.
- systemd services don't go through PAM: `systemd.services.NAME.serviceConfig.LimitNOFILE`.

**Remember:** `security.pam.loginLimits = [ { domain; type; item; value; } ];`
