# Answer: Fill in empty submodules

```sh
git submodule update --init       # or clone with: git clone --recurse-submodules
```

- A clone leaves submodules empty. `update --init` registers and checks them out
  at the pinned commit; `--recursive` goes into nested ones.

**Remember:** `git submodule update --init --recursive`.
