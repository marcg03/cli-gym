# Answer: Use a variable as an attribute name

```nix
users = {
  ${user}.shell = "zsh";
};
```

- `${expr}` in an attribute name uses the value as the key; it works in paths
  too: `config.users.users.${user}.home`.
- Plain `user.shell` would create a key literally named `user`.

**Remember:** `${name}` as a key.
