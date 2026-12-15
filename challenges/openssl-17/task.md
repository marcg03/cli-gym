`leaf.pem` was issued by the intermediate CA in `inter.pem`, which the root in
`root.pem` signed. You trust only the root. Check that leaf.pem is valid and
save openssl's verdict (`leaf.pem: OK` when it is) to `out.txt`.
