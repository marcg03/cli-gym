cat > greet.py <<'EOF'
import argparse
p = argparse.ArgumentParser()
p.add_argument('--name', default='world')
p.add_argument('--times', type=int, default=1)
a = p.parse_args()
for _ in range(a.times):
    print(f'hello, {a.name}')
EOF
