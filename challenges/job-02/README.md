# Answer: Pause the command in front

Run `sleep 700`, then press **Ctrl-Z**.

- Ctrl-Z sends the foreground job the stop signal (SIGTSTP). It's paused, not
  ended, and the shell prints `[1]+ Stopped sleep 700`.
- Useful when you started something and need the prompt for a moment, like
  leaving vim to run a command.

**Remember:** Ctrl-Z pauses the job in front.
