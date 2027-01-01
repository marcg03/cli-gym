sed -i 's/--pipe --wait/--scope/; s,/root/build.sh,./build.sh,' run.sh
TARGET=release ./run.sh
