cat > until-crash.py <<'EOF'
while gdb.selected_inferior().pid == 0:
    gdb.execute("run", to_string=True)
print(int(gdb.parse_and_eval("ticket")))
EOF
gdb -q -batch -x until-crash.py ./flaky 2>/dev/null | tail -n 1 > out.txt
