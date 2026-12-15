# Answer: Delete a file with an unprintable name

```sh
ls -li inbox            # the inode number, first column
find inbox -inum 1234 -delete
```

- A name you can't type still has an inode number. `-inum N` selects by it,
  `-delete` removes that name: no quoting or escaping involved.
- `find inbox -name '*[[:cntrl:]]*' -delete` also works; `ls -b` shows the
  name with escapes. `-notes.txt` must stay: `rm -- -notes.txt` would be
  the way to delete a name starting with a dash.

**Remember:** `ls -i`, then `find -inum N -delete`.
