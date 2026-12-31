sed -i 's/^before = .*/before = int(gdb.parse_and_eval("balance"))/' change.py
