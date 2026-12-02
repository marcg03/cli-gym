# Answer: Allow one command with sudo

```sh
visudo          # opens /etc/sudoers safely: it checks the syntax before saving
# alice ALL=(root) NOPASSWD: /run/current-system/sw/bin/systemctl restart greeter
sudo -l -U alice
```

- The form: who, on which hosts = (as whom) options: commands. Commands need full
  paths (`command -v systemctl`), and the arguments given must match.
- Most distros include `/etc/sudoers.d/` (`visudo -f /etc/sudoers.d/alice`); NixOS
  uses `security.sudo.extraRules`.
- `%wheel ALL=(ALL) ALL` is the usual admin group line.

**Remember:** `visudo`, `user ALL=(root) NOPASSWD: /full/path args`.
