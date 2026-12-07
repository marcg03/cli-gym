# Answer: Report the directory to the terminal

```sh
osc7_cwd() { printf '\e]7;file://%s%s\e\\' "$HOSTNAME" "$PWD"; }
PROMPT_COMMAND="osc7_cwd${PROMPT_COMMAND:+; $PROMPT_COMMAND}"
```

- OSC 7 sends a `file://HOST/PATH` URL; bash runs `PROMPT_COMMAND` before each
  prompt. Characters such as spaces should be percent-encoded (foot's wiki
  has a full version).
- Put it in `~/.bashrc` to keep it; zsh uses a `precmd` hook.

**Remember:** `\e]7;file://host/path\e\\` from `PROMPT_COMMAND`.
