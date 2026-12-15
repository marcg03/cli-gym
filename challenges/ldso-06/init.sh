gcc -shared -fPIC -o lib/libjobs.so jobs1.c
gcc -Wl,-z,lazy -o nightly nightly.c -Llib -ljobs -Wl,-rpath,'$ORIGIN/lib'
gcc -shared -fPIC -o lib/libjobs.so jobs2.c
rm jobs1.c jobs2.c nightly.c
