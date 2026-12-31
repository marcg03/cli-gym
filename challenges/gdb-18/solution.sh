cat > sum.py <<'EOF'
orders = gdb.parse_and_eval("orders")
total = 0
for i in range(300):
    o = orders[i]
    if o["paid"]:
        total += int(o["qty"] * o["price"])
print(total)
EOF
gdb -q -batch -x sum.py ./shop core.dump 2>/dev/null | tail -n 1 > out.txt
