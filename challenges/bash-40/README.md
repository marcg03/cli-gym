# Answer: Unmask a fake sudo

```sh
bash -lic 'type -a sudo'      # an alias, then ~/.cache/.b/sudo before the real one
grep -n sudo .bashrc .profile
# delete the alias line in .bashrc and the PATH line for ~/.cache/.b in .profile
rm -r .cache/.b
```

- Userspace: what `sudo` means is decided by your shell, before anything runs:
  alias, then function, then builtin, then the first match in `PATH`. Anyone
  who can write your dotfiles or a folder early in your `PATH` can put a
  look-alike there that shows a password prompt.
- Kernel: it only execs the file the shell picked. Only the real `sudo` is a
  setuid file, so only it gets root.
- `type -a NAME` shows every meaning in order. `which` searches only `PATH` and
  misses aliases and functions. `\sudo` or `command sudo` skip aliases.

**Remember:** `type -a sudo` before trusting a prompt; not `which`.
