cat > box.sh <<'EOF'
setpriv --securebits=+noroot,+noroot_locked "$@"
EOF
