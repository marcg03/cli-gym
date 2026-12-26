PREFIX = /usr/local

libchime.a: src/chime.o
	$(AR) rcs $@ src/chime.o

install: libchime.a
	mkdir -p $(PREFIX)/lib $(PREFIX)/include
	cp libchime.a $(PREFIX)/lib/
	cp src/chime.h $(PREFIX)/include/
