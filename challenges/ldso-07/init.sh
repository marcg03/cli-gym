mkdir -p old new
gcc -shared -fPIC -o old/libver.so old.c
gcc -shared -fPIC -o new/libver.so new.c
gcc -o app main.c -Lold -lver -Wl,--disable-new-dtags,-rpath,'$ORIGIN/old'
rm old.c new.c main.c
