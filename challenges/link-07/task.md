`./build.sh` builds `game.so` without a warning, but `./play`, which loads it,
dies with a segmentation fault on the first frame.

1. The variable that `game.c` writes to was found in another library. Save that
   library's file name (like `libfoo.so.1`) to `out.txt`.
2. Fix `game.c` so that, after `./build.sh`, `./play` prints `played 1.5 s`.
