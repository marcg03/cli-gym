# Answer: Keep the last few generations

```sh
nix-env -p system --delete-generations +2
```

- `+N` keeps the last N generations, a safer clean-up than `old` because you
  can still roll back.
- `nix profile wipe-history` and `nix-collect-garbage` take
  `--delete-older-than` instead; there is no `+N` there.

**Remember:** `--delete-generations +N` = keep the last N.
