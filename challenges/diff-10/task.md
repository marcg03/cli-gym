A colleague changed a copy of `config/app.conf` and sent you `fix.patch`, a
diff of their two copies. This folder is a git repository, and
`git apply fix.patch` fails here:

    error: app.conf.new: No such file or directory

Change `fix.patch` so that the same command, run from this folder, makes your
colleague's changes to `config/app.conf`. Only `fix.patch` is checked.
