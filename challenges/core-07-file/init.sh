for p in billing mailer thumbs; do gcc -o $p crash.c; done
rm crash.c
n=1
for p in thumbs billing mailer; do
    gdb -q -batch -ex run -ex "generate-core-file core.$n" ./$p >/dev/null 2>&1
    n=$((n + 1))
done
