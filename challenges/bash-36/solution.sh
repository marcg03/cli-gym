c=$(bash -x build.sh 2>&1 | grep '^+' | tail -n 1 | sed 's/^+ //')
grep -nxF "$c" build.sh | cut -d: -f1 > out.txt
