# Answer: Run a one-off command as a throwaway user

```sh
systemd-run -P -q -E PATH -p DynamicUser=yes "$@"
```

- The quickest way to run an untrusted command as nobody in particular: a fresh
  uid from 61184 to 65519, a read-only system and a private `/tmp`.

**Remember:** `-p DynamicUser=yes`.
