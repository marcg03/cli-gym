`/root/box.sh` runs its arguments in a sandbox: `./box.sh cmd args`.
You run it as root. Using `capsh`, remove `cap_chown` from the bounding set
(root keeps every other capability).
