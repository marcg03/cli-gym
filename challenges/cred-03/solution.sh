python3 - <<'EOF'
p = "/root/drop.py"
s = open(p).read()
s = s.replace("os.setgroups([])\nos.setegid(100)\nos.seteuid(1000)", "os.setgroups([])\nos.setgid(100)\nos.setuid(1000)")
open(p, "w").write(s)
EOF
