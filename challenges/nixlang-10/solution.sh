cat > answer.nix <<'EOF'
let d = import ./data.nix; in rec {
  host = d.host;
  port = d.port;
  url = "http://${host}:${toString port}";
}
EOF
