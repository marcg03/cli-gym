cat > first.sh <<'EOF'
#!/bin/sh
# usage: ./first.sh FILE
sed -nE '/[0-9]/{s/[^0-9]*([0-9]+).*/\1/p;q}' "$1"
EOF
