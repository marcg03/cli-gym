# Answer: Append from a pipe

```sh
tr a-z A-Z < new.txt | tee -a history.txt
```

- `tee -a` appends instead of replacing, like `>>`.
- A common use: `echo line | sudo tee -a /etc/hosts`, because `sudo echo line >>
  /etc/hosts` runs the `>>` as you, not as root.

**Remember:** `tee -a` appends.
