cat > money.py <<'EOF'
class Money:
    def __init__(self, val):
        self.val = val

    def to_string(self):
        cents = int(self.val["cents"])
        return f"{cents // 100}.{cents % 100:02} {self.val['currency'].string()}"

def lookup(val):
    if val.type.strip_typedefs().tag == "money":
        return Money(val)

gdb.pretty_printers.append(lookup)
EOF
