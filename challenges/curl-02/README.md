# Answer: Download a page that has moved

```sh
curl -L -o guide.txt http://127.0.0.1:8080/old/guide.txt
```

- Without `-L`, curl saves the redirect response itself (here `moved`) and
  stops. `-L` follows up to 50 hops (`--max-redirs N`).
- `curl -sI URL` shows the status and `Location:` of one hop;
  `-w '%{url_effective}'` prints where you ended up.
- On a 301/302/303, curl turns a POST into a GET when following, as browsers
  do; `--post301` and friends keep it a POST.

**Remember:** `curl -L` follows redirects (3xx with a Location header).
