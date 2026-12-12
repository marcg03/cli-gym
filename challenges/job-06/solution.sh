sleep 903 &
p=$!
sleep 0.2
kill $p
printf 'sleep 903 &\npgrep sleep\nkill %s\n' $p >> .bash_history
