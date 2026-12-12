printf '%%.o: %%.c\n\tgcc -c $< -o $@\n' >> Makefile
make -s
