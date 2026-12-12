# Answer: Read a NixOS option's final value

```sh
nix eval --json --file eval.nix config.networking.firewall.allowedTCPPorts > out.txt
```

- The final value merges every module, including the ones nixpkgs brings: the
  openssh module adds port 22 itself (`services.openssh.openFirewall`).
- For a flake: `nix eval --json .#nixosConfigurations.<host>.config.<option>`.
  On a running system, `nixos-option <option>` shows the value and where it was set.

**Remember:** read `config.<option>` with `nix eval`, don't guess it from your files.
