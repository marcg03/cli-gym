sed -i 's|\\.yml\$|\\.ya?ml$|' .sops.yaml
sops -e -i secrets/wireguard.yaml
