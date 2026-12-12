`/root/box.sh` runs its arguments in a sandbox: `bash box.sh cmd args`.
It runs firejail with the profile `/root/box.profile`. Write that profile so
the sandbox has no network and its own `/tmp`.
