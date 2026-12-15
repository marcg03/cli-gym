gcc -shared -fPIC -Wl,-soname,libimg.so.1 -o lib/libimg.so.1 img.c
gcc -o viewer viewer.c -Llib -l:libimg.so.1 -Wl,-rpath,'$ORIGIN/lib'
gcc -shared -fPIC -Wl,-soname,libimg.so.2 -o lib/libimg.so.2 img.c
rm lib/libimg.so.1 img.c viewer.c
