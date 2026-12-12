ps -o comm= -p $(ps -o ppid= -p $(pgrep -f 'worker 4242')) > out.txt
