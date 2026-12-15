gcc -O0 -o batch batch.c
rm batch.c
mkdir -p /tmp/.gym && cp batch /tmp/.gym/batch.orig
