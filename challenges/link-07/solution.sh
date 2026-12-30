echo libc.so.6 > out.txt
sed -i -e 's/^extern float time;/static float game_time;/' -e 's/\btime\b/game_time/g' game.c
