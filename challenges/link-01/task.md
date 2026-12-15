`main.o` and `util.o` are the compiled pieces of `calc`; there is no source.
Link them into `calc`, a fully static program that needs no shared library and
no loader at run time. The static C library (`libc.a`) is in `static-libs/`.
