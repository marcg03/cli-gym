# GnuPG

## agent (medium)
Who asks for your passphrase when gpg needs a secret key?
---
gpg-agent, which holds the secret keys and caches passphrases. It starts
pinentry, a separate small program (curses, tty or GUI), to prompt you.

## batch
What does `gpg --batch` do?
---
Never ask anything and allow no interactive commands: a question it would
ask becomes an error (or uses `--yes`). For scripts.

## passphrase-batch (medium, react)
`gpg --passphrase secret -d file.gpg` still pops up a pinentry prompt. Why?
---
`--passphrase` (and `--passphrase-file`, `--passphrase-fd`) is only used
with `--batch` and, since 2.1, `--pinentry-mode loopback`: otherwise the
agent asks through pinentry as usual.

## pinentry-mode (medium)
What are the `--pinentry-mode` values?
---
`default` (the agent's default, which is `ask`), `ask` (always use
pinentry), `cancel` (as if you pressed Cancel), `error` (fail with "No
Pinentry"), `loopback` (send the agent's question back to gpg, which
answers from `--passphrase...` or the terminal).

## loopback-agent (hard)
What must gpg-agent allow for `--pinentry-mode loopback` to work?
---
`allow-loopback-pinentry`, on by default since 2.1.12; a
`no-allow-loopback-pinentry` line in gpg-agent.conf turns it off.

## passphrase-safety (medium)
Why prefer `--passphrase-file` over `--passphrase`?
---
A `--passphrase` argument shows up in `ps` and shell history. A file (mode
600) or `--passphrase-fd` keeps it out of both.
