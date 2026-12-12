zsh -f <<'EOF'
autoload -U zmv
zmv '(*).jpeg' '$1.jpg'
EOF
