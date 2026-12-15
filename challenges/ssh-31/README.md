# Answer: Show a key's fingerprint the old way

```sh
ssh-keygen -l -E md5 -f id_ci.pub > out.txt
```

- The default since OpenSSH 6.8 is `SHA256:` plus base64. Older tools and
  some consoles still show MD5 colon pairs; `-E md5` lets you compare them.
- The line is `BITS FINGERPRINT COMMENT (TYPE)`. `ssh -o FingerprintHash=md5`
  makes ssh show host keys that way too.

**Remember:** `ssh-keygen -l -E md5` prints the fingerprint as MD5 hex pairs.
