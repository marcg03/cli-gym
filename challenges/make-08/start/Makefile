PREFIX = /usr/local
CFLAGS = -Wall -O2

score: score.c
	gcc $(CFLAGS) -o score score.c

test: score
	./score > test-output.txt

install: score
	mkdir -p $(PREFIX)/bin
	cp score $(PREFIX)/bin/

clean:
	rm -f score test-output.txt
