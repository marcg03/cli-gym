sed -nE '/[0-9]/{s/[^0-9]*([0-9]+).*/\1/p;q}' server.log > out.txt
