gcc -c -o main.o main.c
gcc -c -o util.o util.c
rm main.c util.c
ln -s "$(cd "$(dirname "$(command -v gcc)")/../lib" && pwd)" static-libs
