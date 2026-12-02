# Answer: Hash a file

```sh
openssl dgst -sha256 -r release.tar | cut -d' ' -f1 > out.txt
openssl dgst -sha256 release.tar      # -r: "hash file" like sha256sum
```

- `dgst -sha256`, `-sha512`, `-md5`. `-hmac KEY` makes an HMAC.

**Remember:** `openssl dgst -sha256`.
