# Answer: Find the commit that broke a test

```sh
git bisect start HEAD <good-commit>
git bisect run sh test.sh
git log -1 --format=%s refs/bisect/bad > out.txt
git bisect reset
```

- bisect halves the range at each step. `bisect run` marks each commit good or
  bad from the script's exit code and prints the first bad commit.

**Remember:** `git bisect start BAD GOOD`, `git bisect run cmd`.
