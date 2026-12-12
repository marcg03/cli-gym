gcc -fsanitize=thread -g -o counter counter.c
grep -n 'counter++' counter.c | cut -d: -f1 > out.txt
