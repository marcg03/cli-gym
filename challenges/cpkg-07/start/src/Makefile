PREFIX ?= /usr/local
hello: hello.c
	$(CC) -O2 -o hello hello.c
install: hello
	mkdir -p $(PREFIX)/bin
	cp hello $(PREFIX)/bin/
check: hello
	./hello | grep -q 'hello from C' && echo "check: 1 test passed"
