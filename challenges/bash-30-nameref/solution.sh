cat > lib.sh <<'EOF'
set_var() {
    local -n ref=$1
    ref=$2
}
EOF
