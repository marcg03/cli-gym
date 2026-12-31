import gdb


class Temp:
    def __init__(self, val):
        self.val = val

    def to_string(self):
        return f"{int(self.val['tenths']) / 10} C"


def lookup(val):
    if val.type.strip_typedefs().tag == "temp":
        return Temp(val)


gdb.pretty_printers.append(lookup)
