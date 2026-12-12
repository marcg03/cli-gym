cat > box.sh <<'EOF'
bwrap --ro-bind / / --dev /dev --tmpfs /etc --ro-bind-data 3 /etc/app.conf "$@" 3<<'END'
port=8080
END
EOF
