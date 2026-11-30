cat > .git/hooks/pre-commit <<'EOF'
#!/bin/sh
! git diff --cached | grep -q '^+.*DEBUG'
EOF
chmod +x .git/hooks/pre-commit
