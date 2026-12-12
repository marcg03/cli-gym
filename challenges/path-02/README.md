# Answer: Take the folder off a path

```sh
dirname $(cat paths.txt) > out.txt
```

- `dirname` drops the last part. A bare name gives `.`. It takes several paths.

**Remember:** `dirname path`.
