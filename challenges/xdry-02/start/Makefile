all: app

app: main.o util.o
	cc -o app main.o util.o

%.o: %.c
	cc -c $< -o $@
