# Answer: Read the system locale

```sh
localectl status > out.txt
```

- It shows the `LANG` and other locale variables and the keyboard layout.
  `set-locale LANG=...` and `set-keymap` change them.

**Remember:** `localectl` for language and keyboard.
