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

## Concept cards

Some things are just facts to memorize, not worth a drill: what a capability
allows, what a process state means. Those are plain question and answer
cards, written in `anki/cards/<tool>.md`, one file per tool (the tool is the
file name, as in the drill ids: `cap.md`, `proc.md`):

```markdown
# Linux capabilities

## net-bind-service
What does `CAP_NET_BIND_SERVICE` allow?
---
Binding to ports below 1024 without being root.

## sys-admin (medium)
Why is `CAP_SYS_ADMIN` called "the new root"?
---
It covers mounts, namespaces and dozens of other admin operations.
```

- Each card starts with `## <name>`; its id is `<tool>/<name>`
  (`cap/net-bind-service`). Like a drill id, it must never be renamed.
- Optional attributes in parentheses after the name: `medium` or `hard`
  (default easy) and `react` (default remember).
- The front and the back are Markdown, split by a line `---`.
  Text before the first card (a `#` title) is ignored.
- To remove a card, add its id to `anki/retired.txt`.

They go in the same deck with their own note type, `cli-gym concept` (fields
Order, Id, Front, Back, Tool, Kind, Difficulty, Extra), so the drill note type
never changes. They follow the same progression as the drills, and within a
tool and stage the concept cards come first, in file order, before that tool's
drills. They are tagged `concept`, so `tag:concept` or `-tag:concept` picks
them out.

## One deck, with a progression

Everything is in one deck, `cli-gym`. The order of new cards is the
progression, set by the generator:

1. remember, easy
2. remember, medium + react, easy
3. remember, hard + react, medium
4. react, hard
5. cross-tool, kinds A and B, and combo drills (easy, then medium, then hard)
6. cross-tool, kind C (easy, then medium, then hard)

Stages 5 and 6 are the cross-tool layer, after every tool's own drills: the
same concept seen across tools, so a habit from one doesn't misfire in another.
A: same idea, different grammar (time specs, patterns, sizes, ranges, null
lists, paths, option syntax, exit codes, legacy vs new Nix CLI). B: same
intent, different flag (pager, headers, plain output, JSON, columns, sort,
color, quiet, dry run, assume yes, follow, depth). C: same flag, different
meaning (-h, -n, -i, ...). Each family is its own tool, named x<family>
(`xtime`, `xpager`; kind C is `xflag`), listed in `CROSS` and `CROSS_FLAG` at
the top of `gen.py`; its cards are in `anki/cards/x<family>.md`.

Combo drills (`combo-NN`, tool `combo`, listed in `COMBO`) chain two or more
staple tools in a proven idiom that neither tool teaches alone (`du | sort -h`,
`git ls-files -z | xargs -0 sed -i`). They need each tool's own cards first, so
they also take stage 5.

Each drill says its kind and difficulty in `default.nix`: `difficulty = "easy"`
(easy, medium or hard) and `kind = "react"` for a gotcha or symptom drill
(default `remember`, one flag or option).

Within a stage the cards are shuffled, but the shuffle is fixed: each drill's
place comes from a hash of its id, so it is the same in every build and doesn't
move when other drills are added. A new drill lands at its own place among the
cards you haven't seen yet, and a batch of new drills is spread through the
queue, not stacked at the front. Foundational tools (shell suites, bash, zsh,
the text tools, find, xargs, perm, user, proc, git, ssh, systemd, the nix
store, generation, registry and rebuild drills, and the terminal track: tty, vt,
term, stty, tput, infocmp, tic, esc, locale, scriptcmd, foot) fall in the first 70% of each
stage, so they come sooner and run out first. Packaging drills (deriv, cpkg,
pypkg) take the last 12% of each stage, in that order, and the tooling they
build on (gcc, make, cmake, pkg-config, meson, autotools, ELF tools, gdb, and
the Python tools py, pip, pyproj, pytest, uv, ruff, mypy) stays before it, so you
write a derivation only after the tool steps it wraps. Within one tool and stage,
concept cards come first, then the drills in id order, so a tool's basics come
before its later drills. Each tool goes through four layers: concepts (cards),
flags (easy drills), use cases (medium drills), situations (react drills); the
stages put them in that order. The
list and the share are at the top of `gen.py`.

A drill that uses other tools without teaching them, such as reading the
initrd with zstd and cpio, names them in its `default.nix`: `prereqs = [ "zstd"
"cpio" ];`. It then comes right after the last card of those tools in its own
stage or an earlier one, so their basics are done first. Unlike the fixed
places above, this place moves when those tools get new cards.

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
- A drill id is `<tool>-<NN>` (`store-03`), with no slug: a slug named the
  flag or command to type, which gave the answer away on the card and in the
  gym. `gen.py` refuses an id with a slug. On 2026-12-12 every drill lost its
  slug; `anki/legacy-ids.txt` maps each new id to its old one, and `gen.py`
  makes the GUID and the position from the old id, so those notes kept their
  history and their place. That file is frozen: new drills need no line.
- A title says the goal, never the flag, option, command or function you are
  meant to type (not "Force a value" for `lib.mkForce`). Naming the tool being
  drilled, or something the task itself already names, is fine.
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

New drills arrive at their place in the progression, so there is nothing to
reposition. Don't use Reposition on this deck: it renumbers the cards and new
drills would no longer fall in among them. The deck options must show new
cards in deck order (Anki's default: gather order *Deck*, sort order *Card
type, then order gathered*), not random.

Cards you haven't seen keep the place they had when first imported. To give
them the current one (once after the switch to fixed places, or after drills
change difficulty), delete the unseen cards and import again: Browse, search
`deck:cli-gym is:new`, select all, Notes > Delete, then File > Import. Unseen
cards have no review history, so nothing is lost but flags or suspensions on
cards you never studied.

On the repo side:

- A new drill sets `difficulty` and, if it is a gotcha or symptom, `kind`.
- A removed drill goes in `anki/retired.txt` (one id per line). The next build
  replaces its card with a "Retired" stub tagged `retired`, so step 5 finds it.
- A drill that was never booted goes in `anki/eval-only.txt`; take it out once
  it has been played and works.
- A new drill's id is `<tool>-<next number>`, with no slug.
- Never rename a drill id or a concept card id, never change the note types'
  fields or the ids in `gen.py`.

## Open questions

1. One card per drill, or also a reverse card for some (Remember line on the
   front, command on the back)?
