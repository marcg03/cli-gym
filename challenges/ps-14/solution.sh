ps -o lstart= -D '%F %T' -p "$(pgrep -f 'worker 4242')" > out.txt
