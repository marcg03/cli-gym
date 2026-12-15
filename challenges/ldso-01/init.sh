mkdir -p vendor/a vendor/b vendor/c
gcc -shared -fPIC -o vendor/a/libver.so a.c
gcc -shared -fPIC -o vendor/b/libver.so b.c
gcc -shared -fPIC -o vendor/c/libver.so.0 c.c
gcc -o app main.c -Lvendor/a -lver -Wl,-rpath,'$ORIGIN/vendor/c:$ORIGIN/vendor/a:$ORIGIN/vendor/b'
rm a.c b.c c.c main.c
