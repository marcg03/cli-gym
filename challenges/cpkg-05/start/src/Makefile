PREFIX ?= /usr/local
zver: zver.c
	$(CC) $$(pkg-config --cflags zlib) zver.c $$(pkg-config --libs zlib) -o zver
install: zver
	mkdir -p $(PREFIX)/bin
	cp zver $(PREFIX)/bin/
