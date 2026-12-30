sed -i 's/^int score;/extern int score;/' score.h
sed -i '/#include/a\\nint score;' score.c
