perf record -q -o /tmp/perf.data ./hot >/dev/null 2>&1
perf report -i /tmp/perf.data --stdio --sort symbol 2>/dev/null | sed -n 's/^ *[0-9.]*%.*\] \([a-z_]*\).*/\1/p' | head -n 1 > out.txt
