# Answer: Declare an option

```nix
options.greeting = lib.mkOption {
  type = lib.types.str;
};
```

- A module has two halves: `options` declares what can be set, `config` sets it.
  Setting an option nobody declared is an error, not a new key.
- `type` checks every definition; `default` and `description` are optional.

**Remember:** `options.x = lib.mkOption { type = lib.types.str; };`
