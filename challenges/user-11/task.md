The account with uid `1001` was deleted, and the next account created here will
get that number again. First give every file on this system still owned by uid
`1001` to `root`, so that the new account doesn't inherit them. Leave files of
other deleted accounts alone.
