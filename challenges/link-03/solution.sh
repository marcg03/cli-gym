sed -i 's/ -lm -o orbit orbit.o/ -o orbit orbit.o -lm/' build.sh
bash build.sh
