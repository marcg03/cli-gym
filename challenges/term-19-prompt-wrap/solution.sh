cat > prompt.sh <<'EOF'
# A colored prompt: user@host in green, the directory in blue.
PS1='\[\e[1;32m\]\u@\h\[\e[0m\]:\[\e[1;34m\]\w\[\e[0m\]\$ '
EOF
