`/root/box.sh` runs its arguments in a sandbox: `bash box.sh cmd args`.
It uses `/srv/bare` instead, and nspawn refuses it: it "doesn't look like it
has an OS tree". Make it start, without changing `box.sh`.
