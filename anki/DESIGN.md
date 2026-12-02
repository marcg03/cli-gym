# Anki deck

Every drill is one Anki card, so the gym and Anki reinforce each other: Anki
says *when* to review a drill, the gym is where you type it for real.

## Build

```sh
nix build .#anki-deck        # result/cli-gym.apkg, every drill on the branch
```

`anki/gen.py` reads `challenges/` and writes the package with genanki.
`python3 anki/gen.py challenges out.apkg git- jq-` builds a partial deck by id
prefix.

## The card

| Side  | Content |
|-------|---------|
| Front | title, `task.md`, two `nix run` commands, the drill id |
| Back  | the front, then `README.md`, the **Remember** line highlighted, kind and difficulty |

Grade yourself on whether you could produce the command (or the idea, for a
react drill) before turning the card over.

Note type `cli-gym drill`, fields: Order, Id, Title, Task, Answer, Remember,
Run, Tool, Kind, Difficulty, Extra. Run and Extra are empty for now, kept so a
later addition doesn't change the field list.

The two commands come from the template and the Id field: `nix run
'github:marcg03/cli-gym/claude/main#<id>'` plays from anywhere, `nix run
'.#<id>'` plays from a checkout. The flake reference is quoted so zsh doesn't
treat `#` as a glob. One click on a command selects all of it, for Ctrl+C
(desktop Anki's webview doesn't let a card write to the clipboard).

## One deck, with a progression

Everything is in one deck, `cli-gym`. The order of new cards is the
progression, set by the generator:

1. remember, easy
2. remember, medium + react, easy
3. remember, hard + react, medium
4. react, hard

Each drill says its kind and difficulty in `default.nix`: `difficulty = "easy"`
(easy, medium or hard) and `kind = "react"` for a gotcha or symptom drill
(default `remember`, one flag or option).

Within a stage, about 70% of the cards come from foundational tools (shell
suites, bash, zsh, the text tools, find, xargs, perm, user, proc, git, ssh,
systemd) and 30% from the others. Each tool's drills are spread evenly over the
stage, in id order, and the same tool never comes twice in a row. When a stage
runs out of foundational drills, the rest of it is other tools. The list and
the share are at the top of `gen.py`.

Tags: `tool::<tool>`, `area::<area>`, `kind::<kind>`, `difficulty::<level>`,
and `foundational` or `other`, for filtered decks such as `tag:kind::react`.
Drills listed in `anki/eval-only.txt` (they build, but nobody has played them
yet) also get `eval-only` and a note on the back; `-tag:eval-only` leaves them
out.

## Which build is in Anki

The deck description (shown when you click the deck) says which commit it was
built from, for example *Built from cli-gym commit d5f8926, 2026-12-02*
(`-dirty` when built with uncommitted changes). Every note also gets the tag
`build::<commit>`. Each import replaces the tags, so after an import
`-tag:build::<commit>` in the browser lists the notes that the latest build
didn't include.

## What Anki keeps on reimport

Tested with Anki 26.09's importer (the one the desktop app uses), importing a
new build over a collection with studied cards:

| Kept | Replaced by the new build |
|------|---------------------------|
| review history, intervals, due dates | card text (all fields) |
| suspended and buried cards | the card templates and CSS |
| flags | tags (your own tags are dropped) |
| the deck's options | |

So:

- **Mark cards with flags, not tags.** Anki's own `leech` tag is dropped too,
  but the leech stays suspended.
- **Fix a card in the repo, not in Anki.** An edit made in Anki is overwritten
  by the next build.
- Anki recognizes a note by its GUID, made from the drill id. **A drill id must
  never be renamed**: a renamed drill is a new card, and the old one keeps the
  history alone.
- The note type's id, name and field list are fixed in `gen.py`. **Never
  change the fields**: Anki then reports the notes as conflicting, doesn't
  update them, and makes a copy of the note type. Templates and CSS can change.
- The deck id is fixed too. New cards always land in `cli-gym`. Existing cards
  stay in whatever deck you moved them to.

## Updating the deck

On Marc's side, each time:

1. `git pull`, then `nix build .#anki-deck`.
2. In Anki: File > Create Backup (Anki keeps automatic backups too).
3. File > Import `result/cli-gym.apkg`. Keep the defaults: Merge note types
   off, Update notes *if newer*, Update note types *if newer*.
4. The import log should say *N new, M updated*, and nothing conflicting.
5. If the log lists retired notes: Browse, search `tag:retired`, select all,
   delete. `deck:cli-gym -tag:build::<commit>` should then find nothing.
6. Optional, to put new drills where they belong in the progression: Browse,
   switch to cards, search `deck:cli-gym is:new`, sort by the Sort Field
   column (Order), select all, Cards > Reposition: start 0, step 1, randomize
   and shift off. Only new cards move; studied cards are untouched.

New drills arrive already placed by Order; step 6 is only needed because the
new cards you haven't seen yet keep their old place. The deck options must
show new cards in deck order (Anki's default: gather order *Deck*, sort order
*Card type, then order gathered*), not random.

On the repo side:

- A new drill sets `difficulty` and, if it is a gotcha or symptom, `kind`.
- A removed drill goes in `anki/retired.txt` (one id per line). The next build
  replaces its card with a "Retired" stub tagged `retired`, so step 5 finds it.
- A drill that was never booted goes in `anki/eval-only.txt`; take it out once
  it has been played and works.
- Never rename a drill id, never change the note type's fields or the ids in
  `gen.py`.

## Open questions

1. One card per drill, or also a reverse card for some (Remember line on the
   front, command on the back)?
