sed -i 's/^CFLAGS = -g$/CFLAGS = -g -MMD -MP/' Makefile
echo '-include $(wildcard *.d)' >> Makefile
make -s
