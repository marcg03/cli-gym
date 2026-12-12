for m in veth bridge; do lsmod | grep -qw "^$m" && echo yes || echo no; done > out.txt
