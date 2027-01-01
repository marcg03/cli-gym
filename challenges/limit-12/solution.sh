printf '#!/bin/sh\nsystemd-run --scope -p MemoryMax=200M ./build.sh\n' > run.sh
./run.sh
