When a command in `proj/.envrc` fails, direnv carries on and you get a
half-set environment. Make a failing command or an unset variable stop
the load of `proj/.envrc` instead. Allow it.
