# Answer: Refuse before the password prompt

```
auth      sufficient  pam_rootok.so
auth      requisite   pam_wheel.so use_uid
auth      required    pam_unix.so
```

- `required`: a failure is remembered, but the stack goes on, so `pam_unix`
  still asks for the password and the answer only comes at the end.
  `requisite`: a failure ends the stack at once.
- So the check moves above `pam_unix` and becomes `requisite`; either change
  alone still asks.
- `required` hides which step failed (an attacker learns nothing from the
  prompt); `requisite` saves typing a password that can't work.

**Remember:** `requisite` stops at the first failure; `required` runs on.
