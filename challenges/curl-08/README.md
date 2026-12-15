# Answer: Log in with a user name and password

```sh
curl -s -u ana:s3cret http://127.0.0.1:8080/private > out.txt
```

- `-u ana` alone asks for the password, keeping it out of history and `ps`.
- Basic auth is only base64, not encryption: use it over HTTPS.
- `--netrc` reads credentials from `~/.netrc` (`machine host login ana
  password s3cret`); `--digest`, `--negotiate`, `--ntlm` pick other schemes.

**Remember:** `curl -u user:password` sends HTTP Basic credentials.
