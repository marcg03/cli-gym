sleep 904 & sleep 904 & sleep 904 &
sleep 0.2
pkill -f 'sleep 904'
printf '%s\n' 'sleep 904 & sleep 904 & sleep 904 &' "pkill -f 'sleep 904'" >> .bash_history
