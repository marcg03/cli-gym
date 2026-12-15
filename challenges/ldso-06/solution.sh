LD_BIND_NOW=1 ./nightly 2>&1 | sed -n 's/.*undefined symbol: \([A-Za-z_0-9]*\).*/\1/p' | head -1 > out.txt
