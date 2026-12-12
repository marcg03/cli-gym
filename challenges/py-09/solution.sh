python3 - <<'EOF'
s = open('tool.py').read().replace('cleanup()\n', 'if __name__ == "__main__":\n    cleanup()\n')
open('tool.py', 'w').write(s)
EOF
