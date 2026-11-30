# Answer: Show invisible characters

```sh
cat -A config.txt > out.txt
```

- `-A` shows tabs as `^I`, each line end as `$`, a Windows line end as `^M$`. It
  finds trailing spaces and stray `\r` that break configs and scripts.

**Remember:** `cat -A`.
