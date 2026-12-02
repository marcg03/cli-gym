cat > tags.py <<'EOF'
def add_tag(tag, tags=None):
    if tags is None:
        tags = []
    tags.append(tag)
    return tags

for t in open('input.txt').read().split():
    print(add_tag(t))
EOF
