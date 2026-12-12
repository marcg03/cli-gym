jq -r .name app.json > jq.txt
yq -r .name app.yaml > yq.txt
nix eval --raw -f app.nix name > nix.txt
