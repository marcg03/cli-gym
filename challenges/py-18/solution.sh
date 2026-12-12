cat > count.py <<'EOF'
import subprocess
r = subprocess.run(['ls', '-1', 'data'], capture_output=True, text=True, check=True)
print(len(r.stdout.split()))
EOF
