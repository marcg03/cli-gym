gym-toolchain gcc -g -O0 -Wl,--build-id -o walk walk.c && rm walk.c
gym-toolchain gdb -q -batch -ex run -ex 'generate-core-file core' ./walk >/dev/null 2>&1
gym-toolchain gcc -g -Wl,--build-id -o tool2 tool2.c && rm tool2.c
gym-toolchain gcc -g -Wl,--build-id -o tool3 tool3.c && rm tool3.c
gym-toolchain gcc -g -Wl,--build-id -o tool5 tool5.c && rm tool5.c
for f in tool2 tool3 tool5 walk; do
    id=$(gym-toolchain readelf -n $f | sed -n 's/.*Build ID: //p')
    mkdir -p debug/.build-id/${id:0:2}
    gym-toolchain objcopy --only-keep-debug $f debug/.build-id/${id:0:2}/${id:2}.debug
done
rm tool2 tool3 tool5 walk
