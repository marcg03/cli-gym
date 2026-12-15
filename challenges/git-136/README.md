# Answer: Clone just one branch

```sh
git clone -q --single-branch --branch release /tmp/server.git shop
```

- `--branch` alone still fetches every branch, just checks out B.
  `--single-branch` also sets the fetch refspec to that one branch.
- Add `--depth 1` for only the last commit (implies single branch).

**Remember:** `git clone --single-branch --branch B URL` fetches and tracks only B.
