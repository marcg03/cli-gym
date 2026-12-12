nm -D --defined-only libshop.so | awk '$2 == "T" {print $3}' | sort > out.txt
