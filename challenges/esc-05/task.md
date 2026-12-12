`build.sh` prints `working...`, waits, then prints `done` on the next line.
Make `done` replace the `working...` line instead, by moving the cursor up and
erasing that line with escape sequences.
