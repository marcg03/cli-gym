Build `hello.c` twice as a fully static program: `hello-glibc` with the usual C
library (its `libc.a` is in `static-libs/`) and `hello-musl` with musl, whose
compiler here is `x86_64-unknown-linux-musl-gcc`. Both must run; compare their
sizes.
