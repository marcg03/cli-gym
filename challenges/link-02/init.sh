ln -s "$(cd "$(dirname "$(command -v gcc)")/../lib" && pwd)" static-libs
gcc -o bin/alpha hello.c
gcc -no-pie -o bin/bravo hello.c
gcc -static -Lstatic-libs -o bin/charlie hello.c
gcc -static-pie -Lstatic-libs -o bin/delta hello.c
gcc -Wl,-z,now -o bin/echo hello.c
rm hello.c
