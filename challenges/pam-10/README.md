# Answer: Set a user's limits with pam_limits

```sh
echo 'alice soft nofile 4096' >> /etc/security/limits.conf
su - alice -c 'ulimit -Sn'      # 4096
```

- A line is `domain type item value`. Domain: a user, `@group`, `*`. Type:
  `soft` (the default, the user may raise it up to hard), `hard`, `-` (both).
  Items: `nofile`, `nproc`, `core`, `memlock`, `as`, `cpu`, `priority`...
- `pam_limits` runs in the `session` step and calls `setrlimit`: the kernel keeps
  the limits per process, children inherit them. Only new sessions get them.
- Services started by systemd don't go through PAM: they use `LimitNOFILE=`.
- On NixOS: `security.pam.loginLimits = [ { domain = "alice"; type = "soft";
  item = "nofile"; value = "4096"; } ];`

**Remember:** `limits.conf`: `alice soft nofile 4096`.
