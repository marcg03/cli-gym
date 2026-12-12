cat > box.sh <<'EOF'
setpriv --bounding-set=-all "$@"
EOF
