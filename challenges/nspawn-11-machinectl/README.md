# Answer: Find a running container's leader

```sh
machinectl list
machinectl show web -p Leader --value > out.txt
machinectl status web
```

- nspawn registers containers with `systemd-machined`; `machinectl` lists,
  inspects (`status`, `show`), enters (`shell`, `login`) and stops
  (`poweroff`, `terminate`) them.

**Remember:** `machinectl list`, `machinectl show NAME`.
