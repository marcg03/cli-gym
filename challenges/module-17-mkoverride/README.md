# Answer: Beat a forced value

```nix
port = lib.mkOverride 10 8443;
```

- Every definition has a priority; the lowest number wins, and equal ones
  are merged (or conflict). Plain values are 100, `mkDefault` 1000,
  option defaults 1500, `mkForce` 50.
- `mkOverride N value` sets any priority; below 50 beats mkForce.

**Remember:** lower priority number wins: `lib.mkOverride 10`.
