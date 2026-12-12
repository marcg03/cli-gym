cat > box.sh <<'EOF'
bwrap --ro-bind / / --dev /dev --clearenv --setenv PATH "$PATH" "$@"
EOF
