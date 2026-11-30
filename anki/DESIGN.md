# Anki deck: design proposal

The deck turns every drill into one Anki card, so the gym and Anki reinforce
each other: Anki says *when* to review a drill, the gym is where you actually
type it. This folder holds a working prototype; the open questions at the end
need Marc's answer before the full version.

## Build

```sh
nix build .#anki-deck        # result/cli-gym.apkg, every drill on the branch
```

`anki/gen.py` reads `challenges/` and writes the package with genanki (from
nixpkgs, with python-markdown for formatting). It runs as a plain derivation,
so the deck is reproducible from a git revision. `python3 anki/gen.py
challenges out.apkg git- jq-` builds a partial deck by id prefix.

## One card per drill

| Side  | Content |
|-------|---------|
| Front | title, `task.md`, the drill id |
| Back  | `README.md` (the command and short explanation), the **Remember** line highlighted, and `nix run .#<id>` |

One note type, `cli-gym drill`, with the fields Id, Title, Task, Answer,
Remember, Run. The card is graded on whether you can produce the command (or
the idea, for react drills) before turning it over; the Run line is there to go
and do it for real when a card keeps failing.

## Stable identity

- Note GUID = `guid_for("cli-gym", drill id)`. Regenerating the deck and
  importing it again matches the same notes, updates their text, and keeps the
  review history. New drills arrive as new cards.
- The note type id and deck ids are fixed numbers derived from names, so they
  never change between builds.
- Consequence: **a drill id must never be renamed once it is in the deck.**
  Renaming creates a new card and the old one keeps its history alone.

## Decks and tags

`cli-gym::<area>::<tool>`, for example `cli-gym::Text::grep`,
`cli-gym::Debug::gdb`. Areas: Shell, Text, Files, Search and data, Git, Nix,
Secrets, System, Remote and sessions, Build, Debug, Binaries, Python,
Automation. The scenario challenges (borked-nginx, dns-broken...) go in
`cli-gym::Challenges`. Studying a parent deck includes its children, so you can
grind one tool, one area, or everything.

Tags on each note: the tool, the area, and `remember` or `react`, so a filtered
deck such as `tag:react` mixes all the "notice the gotcha" cards.

## Remember vs react

The drills don't record their kind yet; the prototype guesses from the task
text (words like *fails*, *but*, *should*, *fix*), giving 769 remember and 89
react. The guess misses obvious gotchas such as ssh-06 (first match wins).
Proposal: add an optional `kind = "react";` to the challenge contract
(default remember), set it once for all existing drills, and have new drills
set it when written. The generator then reads the field instead of guessing.

## Adding drills over time

1. New drills land on claude/main as today.
2. `nix build .#anki-deck`, then File > Import the `.apkg` in Anki.
3. Anki matches existing notes by GUID: updated text replaces the old (cards
   keep their schedule), new drills appear as new cards in their deck.

Anki's import never deletes, so a removed drill stays in the collection; the
generator could keep a list of retired ids and tag them `retired` for a quick
search-and-delete. Cards moved to another deck by the generator stay where they
were in Anki (decks are only applied to new cards).

## Open questions for Marc

1. `kind` field: add it to the contract and classify all 858 drills, or keep
   the text guess?
2. Run line: `nix run .#<id>` (needs the repo checked out) or
   `nix run github:marcg03/cli-gym/claude/main#<id>` (works from anywhere)?
3. Should the scenario challenges be in the deck at all?
4. One card per drill, or also a reverse card for some (Remember line on the
   front, command on the back)?
5. Is the area grouping right, and should the decks follow the order you
   grind (level one first, then tier 1 tools)?
6. Never renaming drill ids from now on: OK as a rule?
