# Answer: An import that does not exist

```nix
installer = system [ ./installer/configuration-minimal.nix ];
```

- "error: path '.../installer/configuration.nix' does not exist": a path literal
  must exist when it is used. Renaming a file without updating every reference
  breaks only the outputs that use it, so other hosts still evaluate.
- In a flake, a new file must also be `git add`ed, or Nix doesn't see it.

**Remember:** "path ... does not exist" = renamed file or not git-added.
