# Answer: A hardcoded /usr path

```nix
postPatch = ''
  substituteInPlace motd.c --replace-fail /usr/share/motd $out/share/motd
'';
```

- On NixOS there is no /usr/share: a package finds its data in its own
  `$out`. `substituteInPlace` (from the stdenv) edits sources after
  unpacking; `--replace-fail` errors if the text isn't found, so the
  patch can't silently stop applying. `patches = [ ./fix.patch ];` for
  bigger changes.

**Remember:** `postPatch` + `substituteInPlace --replace-fail`.
