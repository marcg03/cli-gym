# Answer: Make a plain diff work with git

```sh
sed -i -e '1s|.*|--- a/config/app.conf|' -e '2s|.*|+++ b/config/app.conf|' fix.patch
```

- A diff names its file in the `---` and `+++` lines. Plain `diff` writes the
  two names it was given; git needs the path of the file in the repository.
- `git apply` drops the first part of each path (`-p1`), so `a/` and `b/` have
  to be there: with only `config/app.conf` it looks for `app.conf`.
- The `@@` lines and the changes stay as they are. Any editor does the job.
- Another way: `patch config/app.conf < fix.patch` makes the changes, then
  `git diff` writes them as a git patch.
- To get these names from the start: `diff -u --label a/PATH --label b/PATH`.
- `git apply --check fix.patch` tests a patch without changing anything.

**Remember:** for git, `--- a/path` and `+++ b/path`, from the top of the
repository.
