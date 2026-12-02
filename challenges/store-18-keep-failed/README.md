# Answer: Look inside a failed build

```sh
nix-build pkgs.nix -A broken --keep-failed
# note: keeping build directory ".../build"
cp <that directory>/config.log out.txt
```

- Normally Nix deletes the build directory. `--keep-failed` (`-K`, also for
  `nix build`) keeps it when the build fails, so you can read configure logs
  and test output.
- Delete it afterwards; it doesn't go away by itself.

**Remember:** `-K` / `--keep-failed` = keep the build dir of a failed build.
