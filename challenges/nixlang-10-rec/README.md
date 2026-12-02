# Answer: Refer to other attributes of the same set

```nix
rec {
  host = d.host;
  port = d.port;
  url = "http://${host}:${toString port}";
}
```

- In a `rec { }` set, attributes see each other. A `let` does the same and is
  usually clearer.

**Remember:** `rec { }` or `let ... in`.
