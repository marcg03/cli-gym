# Answer: A sanitizer build

```nix
hardeningDisable = [ "fortify" ];
dontStrip = true;
buildPhase = ''
  $CC -g -O1 -fno-omit-frame-pointer -fsanitize=address,undefined fill.c -o fill
'';
installPhase = "install -Dm755 fill $out/bin/fill";
```

- `fortify` clashes with the sanitizers, and stripping would remove the
  file:line information from the reports.
- Running `result/bin/fill` now aborts with
  `heap-buffer-overflow ... fill.c:5`.

**Remember:** sanitizers = `-fsanitize=...` + `hardeningDisable fortify` + `dontStrip`.
