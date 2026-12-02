h=$(nft -a list chain inet hardening early | awk '/dport 8000-8999 drop/ { print $NF }')
nft delete rule inet hardening early handle "$h"
