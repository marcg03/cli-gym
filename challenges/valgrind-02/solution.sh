valgrind ./fill 2>&1 | grep -m 1 -o 'Invalid [a-z]* of size [0-9]*' > out.txt
