cat >> list.sh <<'EOF'
cpio -t > /dev/null
zstd -dc | cpio -t
EOF
