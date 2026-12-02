nft list ruleset | sed -n 's/.*dport \([0-9]*\) drop.*/\1/p' > out.txt
