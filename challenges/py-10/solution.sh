cat > top.py <<'EOF'
from collections import Counter
words = open('text.txt').read().lower().split()
for w, n in Counter(words).most_common(3):
    print(w, n)
EOF
