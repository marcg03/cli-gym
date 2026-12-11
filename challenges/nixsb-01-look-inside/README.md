# Answer: See what a Nix build sandbox holds

```sh
cat > probe.nix <<'END'
builtins.derivation {
  name = "probe";
  system = builtins.currentSystem;
  builder = "/bin/sh";
  args = [ "-c" "for f in /*; do echo $f; done > $out" ];
}
END
nix build -f probe.nix          # legacy: nix-build probe.nix
cp result out.txt               # /bin /build /dev /etc /nix /proc /tmp
```

- The sandbox is a new root with only: the inputs' store paths, `/build` (the
  working folder), a minimal `/dev`, `/proc`, `/etc` (passwd, group, hosts),
  `/tmp`, and `sandbox-paths` such as `/bin/sh` (a busybox shell). No network.

**Remember:** Build sandbox: inputs, /build, /dev, /proc, minimal /etc, /bin/sh.
