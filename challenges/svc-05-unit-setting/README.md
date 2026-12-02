# Answer: Read a setting of a service

```sh
systemctl cat worker
systemctl show -p Restart --value worker > out.txt
```

- `systemctl cat name` prints the unit file, with the path where it lives.
- `systemctl show name` prints every setting, defaults included. `-p` picks one.

**Remember:** `systemctl cat` for the file, `show -p` for one value.
