`sops -e -i secrets/wireguard.yaml` fails. Fix `.sops.yaml` so files like it are
encrypted for the same hosts, then encrypt it.
