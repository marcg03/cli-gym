gcc -dM -E - < /dev/null | awk '$2 == "__SIZEOF_LONG__" {print $3}' > out.txt
