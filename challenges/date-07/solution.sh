cat > next-month.sh <<'EOF'
#!/bin/sh
date -d "$(date -d "$1" +%Y-%m-15) +1 month" +%B
EOF
