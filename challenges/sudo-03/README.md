# Answer: Give a user sudo

```sh
usermod -aG wheel alice     # -a: append, or she loses her other groups
id alice
grep wheel /etc/sudoers     # %wheel ALL=(ALL:ALL) ALL
```

- The group is `wheel` on Fedora, Arch and NixOS, `sudo` on Debian and Ubuntu.
- It takes effect at her next login.

**Remember:** `usermod -aG wheel user`.
