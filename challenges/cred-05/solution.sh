ps -o comm= -p "$(ps -o ppid= -p "$(pgrep -u alice -x sleep)" | tr -d ' ')" > out.txt
