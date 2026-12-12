# Answer: Give a firejail sandbox its own hostname

```sh
firejail --quiet --noprofile --hostname=box "$@"
```

- firejail always makes a UTS namespace, so no extra option is needed.

**Remember:** `--hostname=NAME`.
