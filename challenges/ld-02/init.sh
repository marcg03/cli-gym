mkdir -p conf
printf 'port=8080\n' > conf/net.conf
printf 'user=ann\n' > conf/auth.conf
gcc -o cfgload cfgload.c
rm cfgload.c
