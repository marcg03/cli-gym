cat > box.sh <<'EOF'
bwrap --ro-bind / / --dev /dev --cap-drop ALL "$@"
EOF
