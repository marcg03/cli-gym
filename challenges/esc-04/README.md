# Answer: Print a clickable link

```sh
printf '\e]8;;https://nixos.org/manual\e\\manual\e]8;;\e\\\n'
```

- OSC 8 starts a link (`ESC]8;;URL ESC\`), the text follows, and an OSC 8
  with an empty URL ends it. The part between the two `;` takes options such
  as `id=`.
- `ls --hyperlink`, gcc and systemd print links this way.

**Remember:** `\e]8;;URL\e\\ text \e]8;;\e\\`.
