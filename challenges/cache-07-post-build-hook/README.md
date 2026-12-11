# Answer: Push every build to a cache

```sh
cat > ~/push.sh <<'EOF'
#!/bin/sh
exec nix copy --to "file:///root/cache" $OUT_PATHS
EOF
chmod +x ~/push.sh
echo "post-build-hook = $HOME/push.sh" >> ~/.config/nix/nix.conf
nix build -f pkgs.nix tools
```

- Nix runs the hook after each build with `OUT_PATHS` (and `DRV_PATH`) set;
  paths fetched from a cache don't trigger it. The build waits for the hook,
  so keep it quick. Legacy `nix-build pkgs.nix -A tools` runs it too.
- On NixOS: `nix.settings.post-build-hook`; typical hooks sign and upload to
  S3, Cachix (`cachix watch-exec` is the alternative) or attic.

**Remember:** `post-build-hook` gets `$OUT_PATHS`.
