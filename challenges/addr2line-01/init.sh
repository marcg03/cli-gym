gcc -g -O0 -o app app.c && rm app.c
a=$(nm app | awk '$3 == "parse" {print $1}')
printf 'app[4242]: segfault at 0 ip offset 0x%x in app\n' $((0x$a + 0x14)) > crash.log
