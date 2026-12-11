`/root/box.sh` runs its arguments in a sandbox: `bash box.sh cmd args`.
You run it as root. Keep uid 0, but set the securebit that stops root from
getting capabilities at exec, locked so the command can't undo it.
