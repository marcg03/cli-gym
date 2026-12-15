gcc -shared -fPIC -o lib/libaudit.so audit.c
gcc -o report report.c
rm audit.c report.c
