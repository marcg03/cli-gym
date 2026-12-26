PREFIX = /usr/local
OBJS = src/tinyfx.o src/presets.o
CFLAGS = -O2 -Iinclude

libtinyfx.a: $(OBJS)
	$(AR) rcs $@ $(OBJS)

install: libtinyfx.a
	mkdir -p $(PREFIX)/lib
	cp libtinyfx.a $(PREFIX)/lib/
