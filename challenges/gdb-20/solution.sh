cat > callers.py <<'EOF'
total = {}

class Take(gdb.Breakpoint):
    def stop(self):
        frame = gdb.selected_frame()
        caller = frame.older().name()
        total[caller] = total.get(caller, 0) + int(frame.read_var("bytes"))
        return False

Take("take")
gdb.execute("run")
with open("out.txt", "w") as f:
    for caller, n in total.items():
        print(caller, n, file=f)
EOF
gdb -q -batch -x callers.py ./pool
