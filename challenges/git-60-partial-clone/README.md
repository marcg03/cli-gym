# Answer: Clone history without file contents

```sh
git clone --filter=blob:none file:///tmp/server.git shop
```

- A partial clone gets every commit and tree, and fetches file contents (blobs)
  on demand: full `git log`, small download. The server must allow filters.

**Remember:** `--filter=blob:none`.
