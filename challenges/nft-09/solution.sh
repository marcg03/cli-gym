nft add table ip nat
nft add chain ip nat postrouting "{ type nat hook postrouting priority 100; }"
nft add rule ip nat postrouting oifname dummy0 masquerade
