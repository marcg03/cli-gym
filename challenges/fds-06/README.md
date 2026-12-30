# Answer: Finish an installer that is piped into sh

```sh
echo 'tar -xzf -' >> header.sh
./build.sh
cat install.run | sh
```

- `sh` reads the script from standard input, and `tar` inherits that same standard
  input. So `tar` gets the bytes that follow its own line: the payload.
- The shell makes this safe on purpose (userspace): when its script comes from a
  pipe it reads one byte at a time, so it never takes more than the line it is about
  to run.
- For the same reason a second line after `tar` would land in tar's input, not in
  the shell. Put it on the same line: `tar -xzf - && echo installed; exit`.
- Surprise: any command in a script run as `curl ... | sh` can swallow the rest of
  the script this way, `ssh` for one. Give it `< /dev/null`.
- Run as a file, `./install.run`, standard input is your terminal instead. Such
  installers find the payload by line number: `tail -n +N "$0" | tar -xz; exit`.

**Remember:** in `... | sh`, commands share the script's stdin: they read what follows their own line.
