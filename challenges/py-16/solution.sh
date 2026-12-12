cat > money.py <<'EOF'
from decimal import Decimal, ROUND_HALF_UP
for l in open('prices.txt'):
    if l.strip():
        print(Decimal(l.strip()).quantize(Decimal('0.01'), rounding=ROUND_HALF_UP))
EOF
