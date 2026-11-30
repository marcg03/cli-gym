cat > by_region.py <<'EOF'
from itertools import groupby
rows = sorted(l.split() for l in open('sales.txt') if l.strip())
for region, group in groupby(rows, key=lambda r: r[0]):
    print(region, sum(int(r[1]) for r in group))
EOF
