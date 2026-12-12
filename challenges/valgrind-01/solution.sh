valgrind --leak-check=full ./names 2>&1 | sed -n 's/.*definitely lost: \([0-9,]*\) bytes.*/\1/p' > out.txt
