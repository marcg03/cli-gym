readelf --debug-dump=info app | grep -m1 DW_AT_producer | grep -o ' -O[0-9a-z]*' | tail -1 | tr -d ' ' > out.txt
