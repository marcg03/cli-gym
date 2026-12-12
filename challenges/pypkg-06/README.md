# Answer: Check that the module imports

```nix
pythonImportsCheck = [ "textstats" ];
```

- After install, it runs `python -c 'import textstats'` against the
  output: a cheap test that catches missing files and dependencies. Most
  nixpkgs Python packages have one.

**Remember:** `pythonImportsCheck = [ "module" ];`.
