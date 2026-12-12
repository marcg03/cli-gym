# Answer: List polkit actions

```sh
pkaction | grep -c '^org\.freedesktop\.login1\.' > out.txt
pkaction | grep login1       # reboot, power-off, suspend...
```

- An action is one thing a user can ask for, such as
  `org.freedesktop.login1.reboot`. Services define them; rules decide who gets them.

**Remember:** `pkaction`.
