CFLAGS = -g

app: main.o geo.o
	gcc -o app main.o geo.o

%.o: %.c
	gcc $(CFLAGS) -c $<
