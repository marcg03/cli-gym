This home folder's shell setup was tampered with, so that `sudo` in a new login
shell runs a fake that steals the password. Undo the tampering in the files
here, keeping the rest of the setup (the `ll` alias, `~/.local/bin` in `PATH`).
