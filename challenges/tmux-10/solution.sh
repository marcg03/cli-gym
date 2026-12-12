tmux send-keys -t job '/tmp/migrate.sh; tmux wait-for -S migrated' Enter
tmux wait-for migrated
echo done > out.txt
