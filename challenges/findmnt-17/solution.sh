cat > binds.sh <<'EOF'
dev=$(findmnt -n -o SOURCE /persist)
findmnt -rn -S "$dev" -o TARGET,FSROOT | awk '$2 != "/" { print $1 }'
EOF
