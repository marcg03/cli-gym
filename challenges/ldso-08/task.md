`app` fails with `libb.so: cannot open shared object file`, although its
RUNPATH lists both `a/` and `b/`, and `b/libb.so` exists. `a/liba.so` is the
library that needs `libb.so`. Fix it without `LD_LIBRARY_PATH`, without moving
files and without changing `app`.
