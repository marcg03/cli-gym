# Answer: Apply a git-style patch

```sh
patch -p1 < fix.patch
```

- `-p1` strips one leading folder (`a/`, `b/`) from the paths in the patch;
  `-p0` uses them as written. `git apply` strips one by default.
- `-p` elsewhere: `mkdir -p` make parents, `cp -p` preserve times and modes,
  `ps -p` by PID, `ssh -p` port, `read -p` prompt, `nix-shell -p` packages,
  `git log -p` show patches.

**Remember:** `patch -p1` strips the `a/` `b/` prefix.
