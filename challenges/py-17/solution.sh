cat > sizes.py <<'EOF'
from pathlib import Path
for p in sorted(Path('logs').rglob('*.log')):
    print(p, p.stat().st_size)
EOF
