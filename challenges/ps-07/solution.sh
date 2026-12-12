ps -o etimes= -p "$(pgrep -f 'worker 4242')" | tr -d ' ' > out.txt
