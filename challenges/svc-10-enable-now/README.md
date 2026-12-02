# Answer: Enable and start in one command

```sh
systemctl enable --now backup
```

- `--now` also starts it. `disable --now` disables and stops it.

**Remember:** `systemctl enable --now name`.
