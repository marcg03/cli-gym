# Answer: Delete a firewall table

```sh
nft delete table inet old     # its chains and rules go with it
nft flush ruleset             # deletes everything: careful on a remote machine
```

**Remember:** `nft delete table family name`.
