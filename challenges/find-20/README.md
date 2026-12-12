# Answer: Find all hard links to a file

```sh
find . -samefile data/master.db > out.txt       # or: find . -inum "$(stat -c %i data/master.db)"
```

- Hard links are several names for one inode; `ls -l` shows the link count.
  Deleting one name frees nothing until the count reaches 0.

**Remember:** `-samefile`, `-inum`, link count in `ls -l`.
