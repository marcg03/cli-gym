# Answer: Search the messages

```sh
journalctl -u chatty -g 'job 2' -o cat > out.txt
```

- `-g` (`--grep`) filters messages by a regular expression, case-insensitive if
  it's all lowercase.

**Remember:** `journalctl -g pattern`.
