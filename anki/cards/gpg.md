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

## import-secret (medium)
You import a secret key export (`--export-secret-keys`). What ends up where?
---
Both halves: the export holds the public key too. The public key goes to
`pubring.kbx` (`gpg -k`), the secret key to gpg-agent's store,
`private-keys-v1.d/<keygrip>.key` (`gpg -K` shows `sec`), since GnuPG 2.1.
The agent does the signing and decrypting; gpg never holds the key itself.
If the public key was already there, the import merges ("not changed",
then "secret key imported"). `gpg --show-keys file` shows `sec` without
importing.

## import-secret-prompt (medium, react)
`gpg --import secret.asc` asks for the key's passphrase, or fails with "No
pinentry" in a script, and only the public key arrives. Why?
---
Interactively, gpg 2.4 asks the agent for the passphrase while importing a
protected secret key. With no pinentry it gives up on the secret part.
`gpg --batch --import secret.asc` imports it without asking, still
encrypted with the same passphrase, which you then need to use it. Exporting
a secret key always needs the passphrase.

## import-trust (medium, react)
You moved your own key to a new machine with `--import`. Why does gpg show
its uid as `[unknown]`, and how do you fix it?
---
Imported keys get no owner trust, even your own secret key; only keys you
generate locally get ultimate trust automatically. Set it:
`gpg --edit-key FPR trust` (5 = ultimate), or in a script
`echo FPR:6: | gpg --import-ownertrust` (6 = ultimate in that file). Copy
all trust settings with `gpg --export-ownertrust`.

## ownertrust-vs-validity (medium)
gpg's owner trust vs validity?
---
- Owner trust: set by you (`gpg --edit-key FPR trust`): how far you trust
  this person to check others' keys before signing them. unknown, never,
  marginal, full, ultimate (your own keys, the anchors).
- Validity: computed by gpg: is this key really this user ID? It comes from
  signatures by keys you trust (one full or ultimate, or three marginal by
  default). Shown in brackets on the uid line: `[  full  ]`, `[ unknown]`.
- Both belong to the public key (by fingerprint, in `trustdb.gpg`); the
  secret key has no trust of its own. `gpg --edit-key` shows `trust:` and
  `validity:` side by side.

## ownertrust-not-validity (medium, react)
You set Bob's key to full owner trust, but gpg still warns "There is no
indication that the signature belongs to the owner". Why?
---
Owner trust says nothing about whether the key is Bob's: validity
stays unknown until a key you trust signs it. Check the fingerprint with
Bob, then sign it: `gpg --quick-lsign-key FPR` (local, not exported), and
it shows `[  full  ]`. Signing raises validity, never owner trust. The
exception: ultimate owner trust makes a key a trust anchor, so it becomes
valid by itself (meant only for your own keys).

## trust-levels (medium)
The owner trust levels of `gpg --edit-key FPR trust`, and what each does to
other keys' validity?
---
- 1 don't know (`q` in `--with-colons`): counts for nothing.
- 2 do NOT trust (`n`): their signatures are ignored.
- 3 marginal (`m`): 3 marginal signers make a key valid
  (`--marginals-needed`).
- 4 full (`f`): 1 full signer is enough (`--completes-needed`).
- 5 ultimate (`u`): the key itself is valid, and its signatures validate
  others: a trust anchor, for your own keys.
- Chains stop after `--max-cert-depth` steps (5 by default) from an
  ultimate key. `gpg --check-trustdb` prints the counts it used.

## trust-numbering (hard, react)
`echo FPR:5: | gpg --import-ownertrust` should make a key ultimate, but it
shows full. Why?
---
The ownertrust file numbers the levels differently from the `--edit-key`
menu: file 2 = don't know, 3 = never, 4 = marginal, 5 = full, 6 = ultimate;
menu 1..5 for the same. Use `FPR:6:` for ultimate; `gpg
--export-ownertrust` shows the format.

## ultimate-others (medium, react)
Why not just give every imported key ultimate trust?
---
Ultimate makes a key valid by itself and makes every key it signs valid
too: you'd accept a forged key as soon as any of those people (or someone
who stole their key) signed it, and you'd skip checking their own key's
fingerprint at all. For others, check the fingerprint, `gpg
--quick-lsign-key FPR` (valid, local only), and give owner trust full or
marginal only if you rely on their checks of other keys; otherwise leave it
at don't know.
