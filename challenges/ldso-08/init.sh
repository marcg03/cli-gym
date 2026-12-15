mkdir -p a b
gcc -shared -fPIC -o b/libb.so b.c
gcc -shared -fPIC -o a/liba.so a.c -Lb -lb
gcc -o app main.c -La -la -Wl,-rpath-link,b -Wl,-rpath,'$ORIGIN/a:$ORIGIN/b'
rm a.c b.c main.c
