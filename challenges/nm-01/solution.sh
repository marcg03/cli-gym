nm --defined-only lib.o | awk '$2 == "T" {print $3}' > out.txt
