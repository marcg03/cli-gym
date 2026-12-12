cat > answer.nix <<'EOF'
''
  #!/bin/sh
  echo $HOME
  echo ''${USER}
''
EOF
