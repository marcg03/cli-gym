cat > app/version.nix <<'EOF'
(builtins.getFlake (toString ./.)).inputs.nixpkgs.legacyPackages.x86_64-linux.tinyfx.version
EOF
