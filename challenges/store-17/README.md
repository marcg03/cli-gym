# Answer: Read the log of a failed build

```sh
nix log -f pkgs.nix broken | grep '^error:' > out.txt
```

- Nix keeps the log of every build, failed or not, in /nix/var/log/nix.
  `nix log <installable or store path>` prints it; `nix-store -l <drv>` is
  the old form.
- For a live build, `nix build -L` (`--print-build-logs`) shows the whole log
  instead of the last lines.

**Remember:** `nix log` = the build output, after the fact.
