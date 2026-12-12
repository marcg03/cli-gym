sed -i 's/mov \$0, %rdi/mov $7, %rdi/' hello.s
as -o hello.o hello.s
ld -o hello hello.o
