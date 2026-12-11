# Answer: Build a minimal sandbox from nothing

```sh
bwrap --ro-bind /nix/store /nix/store \
  --ro-bind /run/current-system /run/current-system \
  --bind /root/work /root/work --chdir /root/work \
  --dev /dev --proc /proc --tmpfs /tmp \
  --unshare-pid --unshare-net --die-with-parent "$@"
```

- Start from nothing and add what the program needs: an allow list. On other
  distros that's `/usr` plus the `/bin`, `/lib` and `/lib64` links (`--symlink
  usr/lib /lib`).
- `--die-with-parent` kills the sandbox when its caller dies
  (`PR_SET_PDEATHSIG`).

**Remember:** Allow-list mounts, `--chdir`, `--unshare-pid --unshare-net --die-with-parent`.
