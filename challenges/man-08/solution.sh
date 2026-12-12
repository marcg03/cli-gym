man -l serve.1 | sed -n 's/.*default port is \([0-9]*\).*/\1/p' > out.txt
