# Answer: Notice a failure inside a pipe

```sh
set -o pipefail
grep ERROR missing.log | sort
echo $? > out.txt
```

- A pipe's status is normally its last command's: sort succeeds, so 0.
- With `pipefail`, it's the last non-zero status: grep's 2.

**Remember:** `set -o pipefail` in scripts.
