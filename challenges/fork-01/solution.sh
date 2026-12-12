strace -f -o trace.txt bash -c 'echo hi | tr a-z A-Z | wc -c'
grep -E 'clone|fork' trace.txt
echo 3 > out.txt; echo 2 >> out.txt
