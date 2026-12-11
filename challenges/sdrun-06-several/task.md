`/root/box.sh` runs its arguments in a sandbox: `bash box.sh cmd args`.
Lock the command down with unit properties: no network, its own `/tmp`, the
home folders hidden and no way to gain privileges.
