echo 'extern int level;' > level.h
sed -i 's/^extern float level;/#include "level.h"/' main.c
sed -i '1i #include "level.h"\n' level.c
