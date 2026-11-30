SOPS_AGE_KEY=$(ssh-to-age -private-key -i etc/ssh/ssh_host_ed25519_key) sops -d secrets/xandikos.yaml > xandikos.yaml
