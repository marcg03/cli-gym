# The program to install.
mkdir -p tree/bin tree/share
printf '#!/bin/sh\necho hello from greet\n' > tree/bin/greet
chmod +x tree/bin/greet
seq 20000 > tree/share/numbers.txt
tar -czf payload.tar.gz -C tree bin share
rm -rf tree
