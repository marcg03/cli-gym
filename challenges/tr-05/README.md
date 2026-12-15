# Answer: Keep only some characters

```sh
tr -cd '0-9\n' < phones.txt > out.txt
```

- `-c` complements the set (every character not in it); with `-d` that keeps
  only the set. Put `\n` in the set or the lines merge into one.

**Remember:** `tr -cd SET`: delete everything not in SET.
