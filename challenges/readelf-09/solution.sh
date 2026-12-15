readelf -p .comment app | sed -n 's/^ *\[ *[0-9a-f]*\] *//p' | grep '^GCC' > out.txt
