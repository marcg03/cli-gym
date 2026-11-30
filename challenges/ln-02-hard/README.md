# Answer: Make a hard link

```sh
ln data.txt copy.txt
```

- Both names point to the same inode: same contents, same permissions, a change
  through one shows through the other. The data stays until the last name is
  removed. `ls -li` shows the shared inode number and the link count.
- Hard links can't cross filesystems or point to folders.

**Remember:** `ln target name`, without `-s`.
