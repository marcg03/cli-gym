gcc -O2 -o sizer sizer.c
rm sizer.c
patchelf --set-interpreter "$(readlink -f "$(dirname "$(command -v gcc)")/../lib/ld-musl-x86_64.so.1")" sizer
