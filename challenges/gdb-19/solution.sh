cat > empty.py <<'EOF'
it = gdb.parse_and_eval("head")
while it:
    if it["qty"] == 0:
        print(it["name"].string())
    it = it["next"]
EOF
gdb -q -batch -x empty.py ./stock core.dump 2>/dev/null | grep -E '^[a-z]+-[0-9]+$' > out.txt
