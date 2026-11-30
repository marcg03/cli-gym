# Answer: Allow an action with a polkit rule

```js
// /etc/polkit-1/rules.d/50-greeter.rules
polkit.addRule(function(action, subject) {
  if (action.id == "org.freedesktop.systemd1.manage-units" &&
      action.lookup("unit") == "greeter.service" &&
      subject.user == "alice") {
    return polkit.Result.YES;
  }
});
```

- Rules are JavaScript, read in name order; the first that returns a result wins.
  polkit reloads them when the folder changes.
- `action.lookup()` reads details the service passes (systemd: `unit`, `verb`).
  `subject.isInGroup("wheel")` is the usual group check.
- `journalctl -u polkit` shows rule errors. `pkcheck` tests a decision.

**Remember:** `polkit.addRule(function(action, subject) { ... return polkit.Result.YES; })`.
