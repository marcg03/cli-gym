nft add set inet filter blocked "{ type ipv4_addr; }"
nft add element inet filter blocked "{ 10.0.0.5, 10.0.0.6 }"
nft add rule inet filter input ip saddr @blocked drop
