`./build.sh` links `game.so` without complaint, and only `./play`, which loads
it, finds out that a variable is missing. Change `build.sh` so that the link
itself fails when nothing defines a symbol `game.so` uses, and still works when
nothing is missing. Leave `game.c` broken.
