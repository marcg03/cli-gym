cat > note.sh <<'EOF'
#!/usr/bin/env bash
echo 'Note:'
printf '\e[5 q'
read -r note
printf '\e[0 q'
echo "$note" >> notes.txt
EOF
