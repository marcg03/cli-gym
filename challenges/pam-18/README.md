# Answer: Fix a wheel check that never runs

```
auth sufficient .../pam_rootok.so
auth required pam_wheel.so use_uid           # moved up from below pam_unix
auth sufficient .../pam_unix.so likeauth try_first_pass
auth required .../pam_deny.so
```

- `sufficient` ends the step as soon as it succeeds (if nothing `required`
  failed before it): with the right password, `pam_unix` returns and the
  `pam_wheel` line below it never runs.
- NixOS's stacks are built that way: each way in is `sufficient`, then
  `pam_deny` at the end. Checks that must always run go above them.
- A wrong password still fails: `pam_wheel` and `pam_deny` both run then, which
  hides the bug from a quick test.

**Remember:** a `required` line below a `sufficient` one that succeeds never runs.
