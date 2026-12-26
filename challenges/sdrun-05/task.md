`/root/box.sh` runs its arguments in a sandbox: `./box.sh cmd args`.
The command starts in `/`, as every service does. Make it start in the folder
`box.sh` was run from.
