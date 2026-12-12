# Answer: Read a PAM stack

```sh
awk '$1 == "auth" { for (i = 3; i <= NF; i++) if ($i ~ /\.so$/) { n = split($i, p, "/"); print p[n]; break } }' /etc/pam.d/su > out.txt
cat /etc/pam.d/su
# auth  sufficient  .../pam_rootok.so
# auth  required    .../pam_unix.so ...
```

- Each program using PAM has a file in `/etc/pam.d/`. Lines: type, control, module,
  arguments. Types: `auth` (who are you), `account` (may you: expired, locked,
  time), `password` (change it), `session` (set up: limits, home, logs).
- Controls: `required` (must pass, keep going), `requisite` (stop at once),
  `sufficient` (pass and stop if nothing required failed), `optional`.
- NixOS writes full store paths; other distros just `pam_unix.so`.

**Remember:** `/etc/pam.d/<service>`, read top to bottom per type.
