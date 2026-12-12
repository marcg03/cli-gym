# Answer: Keep the network in an nsjail

```sh
nsjail -Mo -Q -c / -E PATH -N -- "$@"
```

- nsjail makes a new network namespace by default: `-N`
  (`--disable_clone_newnet`) keeps the machine's. Each `--disable_clone_*`
  keeps one namespace.

**Remember:** `-N`: nsjail isolates the network by default.
