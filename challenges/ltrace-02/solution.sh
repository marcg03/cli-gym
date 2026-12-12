ltrace ./report 2>&1 | sed -n 's/^getenv("\([^"]*\)").*/\1/p' > out.txt
