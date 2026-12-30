`./game` says `saved`, but `save.txt` stays empty. The library that saves the
score, `lib/libsave.so`, works fine in other programs. Fix `main.c` so that,
after `./build.sh`, `./game` leaves the line `score 42` in `save.txt`, still
saved by the library.
