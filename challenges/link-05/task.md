`level` is 3, so `./game` should print `speed 4.5`, but it prints a number close
to zero, and `./build.sh` gives no warning. Fix it so that a mistake like this
can't compile again: `level.c` and `main.c` must both get their knowledge of
`level` from one new file, `level.h`.
