# Answer: Find why limits.conf is ignored

```sh
pam=$(dirname "$(readlink -f "$(command -v faillock)")")/..   # linux-pam in the store
strings "$pam/lib/security/pam_limits.so" | grep limits.conf
# /nix/store/...-linux-pam-1.7.2/etc/security/limits.conf
sed -i 's|pam_limits.so$|pam_limits.so conf=/etc/security/limits.conf|' /etc/pam.d/su
```

- NixOS builds linux-pam with its configuration directory in the store: with no
  `conf=`, `pam_limits` reads the store's `limits.conf`, never `/etc`'s. Same for
  `pam_access` (`accessfile=`), `pam_time` (`conffile=`), `pam_env`,
  `pam_faillock` (`faillock.conf`).
- NixOS's own stacks always pass the file: `security.pam.loginLimits` becomes
  `pam_limits.so conf=/nix/store/...-limits.conf`.
- On other distributions the default is `/etc/security/limits.conf` plus
  `/etc/security/limits.d/*.conf`.

**Remember:** on NixOS, PAM modules' default config files are in the store: pass `conf=`.
