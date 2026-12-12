# Answer: A Python script with its own libraries

```python
#!/usr/bin/env nix-shell
#! nix-shell -i python3 -p "python3.withPackages (ps: [ ps.pyyaml ])"
import yaml
```

- `-p` takes Nix expressions, so quote one with spaces. `withPackages`
  makes a Python that can import them; `-p python3 python3Packages.pyyaml`
  works too, through `PYTHONPATH`.
- The `nix-shell` shebang stays common: most scripts in the wild use it.
- `-i python3`: run the script with the shell's `python3`. Python ignores
  the second `#!` line, a comment to it.

**Remember:** `-i python3 -p "python3.withPackages (ps: [ ps.pkg ])"`.
