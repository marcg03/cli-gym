# Answer: Set permissions with a number

```sh
chmod 640 report.txt
```

- Each digit is one class, owner, group, others, adding read 4, write 2,
  execute 1. So 6 = rw-, 4 = r--, 0 = ---.
- Common modes: 644 files, 755 folders and scripts, 600 secrets.

**Remember:** r=4 w=2 x=1, one digit per class.
