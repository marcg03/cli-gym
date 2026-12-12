# Answer: Add a PAM rule on NixOS

```nix
security.pam.services.su.rules.session.su-log = {
  order = config.security.pam.services.su.rules.session.unix.order + 10;
  control = "optional";
  modulePath = "${pkgs.linux-pam}/lib/security/pam_exec.so";
  args = [ "type=open_session" "/etc/su-log" ];
};
```

- `rules.STEP.NAME` adds one line; NixOS sorts each step by `order`. Its own
  rules have names (`unix`, `rootok`, `wheel`, `limits`...) and orders: set yours
  relative to one of them, since their numbers may change between releases.
- `settings = { key = value; }` writes `key=value` arguments (`true` writes the
  bare key), `args` adds raw ones. `enable = false` removes a built-in rule.
- The generated file shows each rule's name and order: `# su-log (order 10210)`.

**Remember:** `security.pam.services.SVC.rules.STEP.NAME = { order; control; modulePath; args; };`
