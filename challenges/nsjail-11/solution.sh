printf 'mode: ONCE\nhostname: "box"\nenvar: "PATH"\nmount {\n  src: "/"\n  dst: "/"\n  is_bind: true\n}\n' > /root/box.cfg
cat > box.sh <<'EOF'
nsjail -Q -C /root/box.cfg -- "$@"
EOF
