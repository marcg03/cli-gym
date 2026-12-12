sed -i 's|^build/app: main.c build$|build/app: main.c \| build|' Makefile
