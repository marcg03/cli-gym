`old-hash.txt` holds a sha256 hash in the old Nix base32 form, from an old
`sha256 = "...";`. Save the same hash in SRI form (`sha256-...`), as new
`hash = "...";` attributes use it, to `out.txt`.

