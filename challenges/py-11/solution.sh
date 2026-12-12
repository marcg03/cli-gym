cat > total.py <<'EOF'
import csv
with open('orders.csv', newline='') as f:
    print(round(sum(float(r['amount']) for r in csv.DictReader(f)), 2))
EOF
