gcc -c -o orbit.o orbit.c
rm orbit.c
ln -s "$(cd "$(dirname "$(command -v gcc)")/../lib" && pwd)" static-libs
chmod +x build.sh
