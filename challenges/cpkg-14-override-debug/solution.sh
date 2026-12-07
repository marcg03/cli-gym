cat > debug.nix <<'EOF'
(import ./package.nix).overrideAttrs (old: {
  env.NIX_CFLAGS_COMPILE = "-g -O0";
  hardeningDisable = [ "fortify" ];
  dontStrip = true;
})
EOF
nix-build debug.nix >/dev/null 2>&1
