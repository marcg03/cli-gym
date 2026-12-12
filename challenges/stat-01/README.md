# Answer: Print chosen file details

```sh
stat -c '%n %s' *.bin > out.txt
```

- `stat` alone shows everything about a file. `-c` picks: `%n` name, `%s` size,
  `%a` octal permissions, `%U` owner, `%y` modification time, `%i` inode.

**Remember:** `stat -c '%n %s %a' file`.
