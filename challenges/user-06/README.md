# Answer: Give a folder tree to a user

```sh
chown -R bob project
```

- `-R` changes the folder and everything below it, like with chmod.
- `chown -R bob: project` also sets the group to bob's main group.

**Remember:** `chown -R user dir`.
