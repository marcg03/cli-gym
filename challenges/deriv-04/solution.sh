cat > default.nix <<'EOF'
derivation {
  name = "tool";
  system = builtins.currentSystem;
  builder = "/bin/sh";
  outputs = [ "out" "doc" ];
  args = [ "-c" "echo tool > $out; echo 'see man tool' > $doc" ];
}
EOF
nix-build -A all >/dev/null 2>&1
