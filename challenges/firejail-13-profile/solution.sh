printf 'net none\nprivate-tmp\n' > /root/box.profile
cat > box.sh <<'EOF'
firejail --quiet --profile=/root/box.profile "$@"
EOF
