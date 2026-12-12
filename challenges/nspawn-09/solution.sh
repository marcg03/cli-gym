cat > box.sh <<'EOF'
systemd-nspawn -q -P -D /srv/ct --setenv=MODE=test --chdir=/tmp "$@"
EOF
