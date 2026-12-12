cat > handlers.py <<'EOF'
words = open('words.txt').read().split()
handlers = [lambda w=w: print(w) for w in words]
for h in handlers:
    h()
EOF
