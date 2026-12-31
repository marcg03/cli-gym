import gdb

gdb.Breakpoint("deposit")
gdb.execute("run", to_string=True)
before = gdb.parse_and_eval("balance")
gdb.execute("finish", to_string=True)
after = gdb.parse_and_eval("balance")
print(f"before {before} after {after}")
