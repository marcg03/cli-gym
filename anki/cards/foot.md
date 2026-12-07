# foot

## foot
What is foot?
---
A fast, small terminal emulator for Wayland only (no X11). Its config is
`~/.config/foot/foot.ini`, an ini file with sections like `[main]`,
`[scrollback]`, `[colors-dark]`, `[cursor]`, `[key-bindings]`.

## server
What are `foot --server` and `footclient`?
---
One foot process that owns every window: `footclient` asks it for a new one,
which opens faster and shares fonts and glyph caches. The catch: if the server
crashes, every window goes. Often started as a systemd user service
(`foot-server.socket`).

## term
Which TERM does foot set, and what are the alternatives?
---
`foot`, from foot's own terminfo (recent ncurses ships it too); `foot-direct`
describes 24-bit color for the few programs that need it (Emacs). Set it with
`term=` in `[main]` or `foot -t`; `xterm-256color` works on hosts without the
foot entry.

## colorterm
How do programs in foot know they can use 24-bit color?
---
foot sets `COLORTERM=truecolor` for its child. The `foot` terminfo entry itself
says 256 colors.

## check-config
How do you check a foot.ini without opening a window?
---
`foot --check-config` (`-C`): parses the config, prints any error with its line
number, exits 0 if it is fine. `-c PATH` reads another file, `-o
section.key=value` overrides one option.

## shell-integration (medium)
Which foot features need help from the shell, and what must it print?
---
New windows in the current directory (Ctrl+Shift+N) need OSC 7 from the prompt.
Jumping between prompts (Ctrl+Shift+Z/X) needs OSC 133;A before each prompt.
Piping the last command's output needs OSC 133;C and 133;D.

## keys
Which default foot keys should you know?
---
Ctrl+Shift+C/V copy and paste, Shift+PageUp/PageDown scroll, Ctrl+Shift+R search
the scrollback, Ctrl+Shift+O URL mode, Ctrl+Shift+N new window, Ctrl+Shift+U
Unicode input, Ctrl+plus/minus/0 font size.

## url-mode
What is foot's URL mode?
---
Ctrl+Shift+O labels every URL on screen with letters; typing a label opens it
with `[url] launch` (`xdg-open ${url}` by default). OSC 8 links are included.

## osc52-security (medium)
Can a program in foot read your clipboard with OSC 52?
---
By default yes, both ways. `[security] osc52=` limits it: `copy-enabled` lets
programs set the clipboard but not read it, `disabled` blocks both.
