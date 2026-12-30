# Part of the bashrc of every challenge's shell.
# Bash writes history only on exit. This saves each line to ~/.bash_history as soon
# as it has run, so the job control and history drills can check what you typed.
PROMPT_COMMAND="history -a${PROMPT_COMMAND:+; $PROMPT_COMMAND}"
# A line is not in that file yet while it runs. So PS0, which bash expands just
# before it runs a line, notes the line in /dev/shm/.gym-line, where gym check (see
# gym.sh) finds your command when both are on one line. Saving it to the history
# that early instead would make a first `ls -A` or `grep -r` in /root find it there.
# ${ ...; } (bash 5.3) runs in the shell itself, without a process for every line.
PS0='${ { HISTTIMEFORMAT= history 1 > /dev/shm/.gym-line; } 2> /dev/null; }'
