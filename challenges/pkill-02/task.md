The `logger` daemon reopens its log file when it receives SIGHUP. Send it
that signal, by name, without looking up its PID.
