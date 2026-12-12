# Answer: Write a multi-line string

```nix
''
  #!/bin/sh
  echo $HOME
  echo ''${USER}
''
```

- `'' ''` strings drop the common indentation. Inside, `''${` writes a literal
  `${`, and `'''` a literal `''`. `$HOME` alone is fine.

**Remember:** `''${` escapes interpolation in `'' ''` strings.
