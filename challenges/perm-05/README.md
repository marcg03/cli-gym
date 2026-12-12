# Answer: Choose the permissions of new files

```sh
umask 077
touch private.txt
mkdir vault
```

- New files start from 666 and folders from 777, minus the umask's bits.
  The usual umask 022 gives 644 and 755. 077 removes everything for group and
  others.
- `umask` alone prints the current one. It lasts for this shell.

**Remember:** `umask 077` for private new files.
