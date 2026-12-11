cat > /root/as-alice <<'EOF'
#!/bin/sh
exec setpriv --reuid=alice --regid=users --init-groups -- "$@"
EOF
