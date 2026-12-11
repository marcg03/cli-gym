# Answer: Write a firejail profile

```sh
cat > /root/box.profile <<'END'
net none
private-tmp
END
```

- A profile holds the command-line options without `--`, one per line.
  `include other.profile` chains them; `~/.config/firejail/NAME.profile`
  overrides `/etc/firejail/NAME.profile` for the program NAME.

**Remember:** A profile line is an option without `--`.
