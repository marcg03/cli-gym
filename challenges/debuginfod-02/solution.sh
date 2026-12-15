DEBUGINFOD_URLS=http://127.0.0.1:8002 gdb -q -batch -iex 'set debuginfod enabled on' -ex bt ./walk core 2>/dev/null | grep '^#0' | tail -1 | sed 's/.* in //; s/ (.*//' > out.txt
