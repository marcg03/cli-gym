cat > box.sh <<'EOF'
setpriv --landlock-access fs --landlock-rule path-beneath:execute,read-file,read-dir:/ --landlock-rule path-beneath::/root/work "$@"
EOF
