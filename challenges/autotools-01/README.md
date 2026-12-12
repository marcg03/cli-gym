# Answer: configure, make, make install

```sh
./configure --prefix=$PWD/opt
make
make install
```

- `./configure` checks the system and writes the Makefiles; `--prefix`
  (default /usr/local) sets where `make install` puts `bin/`, `lib/`,
  `include/`, `share/`. `./configure --help` lists the project's options
  (`--enable-x`, `--with-y`).
- `CC=clang CFLAGS=-O0 ./configure` picks compiler and flags.

**Remember:** `./configure --prefix=DIR && make && make install`.
