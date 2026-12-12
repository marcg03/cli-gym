# Answer: Let users open a folder they can't list

```sh
chmod 711 /srv/vault        # or: chmod o=x /srv/vault (and g=x)
```

- Kernel: on a folder, `x` (search) lets path lookup pass through it to a name
  you give; `r` lets you read its list of names (`getdents`, what `ls` does).
  With `x` and no `r`, `cat /srv/vault/key.txt` works and `ls /srv/vault` is
  denied.
- That's how some home folders and web roots hide their contents while still
  serving known paths.

**Remember:** folder `--x` = enter by name, no listing.
