# Answer: Make a shortcut for a command

```sh
echo "alias ll='ls -l'" >> ~/.bashrc
source ~/.bashrc
```

- `alias name='command'` makes a shortcut for interactive shells. `alias` lists
  them, `unalias ll` removes one.
- Typed at the prompt, it lasts until you exit. In `~/.bashrc` it's set up in
  every new shell. `source ~/.bashrc` loads it now.

**Remember:** `alias ll='ls -l'` in `~/.bashrc`.
