cat > view.sh <<'EOF'
#!/usr/bin/env bash
tput smcup
cat notes.txt
sleep 2
tput rmcup
EOF
