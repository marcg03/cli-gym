cat > len.py <<'EOF'
class Len(gdb.Function):
    def __init__(self):
        super().__init__("len")

    def invoke(self, node):
        n = 0
        while node:
            n += 1
            node = node["next"]
        return n

Len()
EOF
gdb -q -batch -ex 'source len.py' -ex 'break poll_once if $len(inbox) == 12' -ex run -ex 'output tick' ./inbox 2>/dev/null | tail -n 1 > out.txt
