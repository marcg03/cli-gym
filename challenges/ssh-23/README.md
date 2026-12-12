# Answer: Sync over ssh on another port

```sh
rsync -a -e 'ssh -p 2222' site/ ops@localhost:site/
```

- `-e` sets the remote shell command, with its own options. rsync must be
  installed on both sides. `-z` compresses on slow links.

**Remember:** `rsync -e 'ssh -p 2222'`.
