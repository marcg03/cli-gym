# git

## objects
What are git's four object types?
---
Blob, tree, commit and tag (annotated). Each is stored under the hash of its
content, so an object never changes: a new version is a new object.

## blob
What is a blob?
---
The contents of one file, nothing else: no name, no mode. Two files with the
same bytes share one blob.

## tree
What is a tree object?
---
One directory listing: for each entry a mode, a type, a hash and a name.
Entries point to blobs (files) and other trees (subdirectories).

## commit-object
What does a commit object hold?
---
One root tree (the whole snapshot), its parent commits, author, committer and
the message. A commit is a snapshot, not a diff: a diff is computed between
two trees.

## parents
How many parents can a commit have?
---
None for a root commit (the first one), one for an ordinary commit, two or
more for a merge commit. The first parent is the branch you were on when you
merged.

## annotated-tag
Annotated tag vs lightweight tag?
---
A lightweight tag (`git tag v1`) is just a ref to a commit. An annotated tag
(`git tag -a`) is a tag object with tagger, date and message, which then
points to the commit; the ref points to the tag object.

## object-id
How is an object's id (hash) computed?
---
SHA-1 (SHA-256 in new-format repos) of a header `<type> <size>\0` followed by
the content. Same content, same id, on every machine.

## ref
What is a ref?
---
A name that points to an object id, kept in `.git/refs/` or
`.git/packed-refs`: `refs/heads/<branch>`, `refs/tags/<tag>`,
`refs/remotes/<remote>/<branch>`. `main` is short for `refs/heads/main`.

## branch
What is a branch, physically?
---
A ref under `refs/heads/` holding one commit id. Committing on it moves it to
the new commit. Deleting it deletes the name, not the commits.

## head
What is `HEAD`?
---
What is checked out. Normally a symbolic ref naming a branch (`.git/HEAD`
says `ref: refs/heads/main`), so a commit moves that branch. `@` is short for
`HEAD`.

## detached-head
What is a detached HEAD?
---
`HEAD` holds a commit id directly instead of a branch name. New commits move
only `HEAD`; once you switch away, they belong to no branch and only the
reflog still finds them.

## reachable
What does "reachable from X" mean?
---
X itself and every commit you reach from it by following parents (and the
trees and blobs they point to). Objects reachable from no ref, reflog or index
are garbage, removed by `git gc` after a grace period.

## three-trees
What are git's three trees?
---
`HEAD` (the last commit), the index (the next commit being prepared) and the
working tree (the files on disk). `add` copies working tree to index, `commit`
index to a new `HEAD`, `restore`/`checkout` the other way.

## index
What is the index (staging area, cache)?
---
`.git/index`: the full snapshot of the next commit, not a list of changes.
`git add` copies a file's current content into it. Man pages say "index",
"staging area" and "cache" for the same thing (`--cached` = `--staged`).

## tracked
Tracked, untracked, ignored: what decides it?
---
Tracked = in the index. Untracked = not in the index. Ignored = untracked and
matched by `.gitignore`. Ignore rules never apply to a file that is already
tracked: `git rm --cached` first.

## diff-sides
Which two trees does each `git diff` compare?
---
`git diff`: index vs working tree (unstaged). `git diff --staged`: `HEAD` vs
index (staged). `git diff HEAD`: `HEAD` vs working tree (both).
`git diff A B`: commit A vs commit B.

## pre-post-image
What are the pre-image and post-image of a diff?
---
The pre-image is the old side (`a/`, `-` lines), the post-image the new side
(`b/`, `+` lines). "File names in the post-image tree" means names as they are
after the change, so a renamed file shows its new name.

## hunk
What is a hunk?
---
One block of changed lines with some context, headed
`@@ -12,4 +12,5 @@`: start line and line count in the pre-image (`-`), then
in the post-image (`+`).

## revision
What is a revision (rev) in a man page?
---
Any expression naming an object: a full or unique short hash, a ref name,
`HEAD`, or one built from them with `~ ^ @{} :`. The full grammar is
`man gitrevisions` (7). `git rev-parse <rev>` shows what it resolves to.

## commit-ish
What is a commit-ish?
---
Anything that resolves to a commit: a commit id, a branch, `HEAD~2`, or an
annotated tag pointing to a commit (git peels the tag). Where a man page says
`<commit-ish>`, any of these works.

## tree-ish
What is a tree-ish?
---
Anything that resolves to a tree: a tree id, any commit-ish (it means the
commit's root tree), or `<rev>:<dir>` (a subdirectory). `git ls-tree`,
`git archive` and `git restore --source` take one. It is always a whole tree:
to pick some files of it, add a pathspec after `--`
(`git restore -s v1 -- '*.py'`).

## peel
What does "peeling" mean, and what is `X^{type}`?
---
Following an object to the one it points to until it has the wanted type: a
tag to its target, a commit to its tree. `v1^{commit}` is the commit a tag
names, `HEAD^{tree}` the root tree, `v1^{}` peels tags until a non-tag.

## tilde
What is `X~N`?
---
The Nth ancestor of X following first parents only: `HEAD~1` is the parent,
`HEAD~3` the great-grandparent. `X~` = `X~1`.

## caret
What is `X^N`?
---
The Nth parent of X, which matters for merges: `M^1` is the branch merged into,
`M^2` the branch merged in. `X^` = `X^1` = `X~1`, and `X~2` = `X^^`.

## at-brace
What do `@{...}` suffixes mean?
---
Reflog and branch lookups: `main@{2}` = where main was two moves ago,
`main@{yesterday}` = where it was then, `@{-1}` = the branch checked out
before this one, `main@{u}` (`@{upstream}`) = its upstream.

## rev-colon-path
What is `<rev>:<path>`, and `:<path>`?
---
`HEAD~2:src/a.c` is that file (a blob) or folder (a tree) in that commit.
Paths are from the top of the repo (`./a.c` for relative). `:a.c` alone is the
version in the index.

## two-dot
What does `A..B` mean in `git log`?
---
Commits reachable from B but not from A: what B has that A lacks. Same as
`B ^A` (`^A` = exclude what A reaches). A missing side means `HEAD`:
`origin/main..` = my commits not pushed yet.

## three-dot
What does `A...B` mean in `git log`?
---
The symmetric difference: commits reachable from either A or B but not both.
`--left-right` marks each with `<` (A only) or `>` (B only).

## dots-in-diff (medium)
What do `A..B` and `A...B` mean in `git diff`?
---
Not ranges. `git diff A..B` = `git diff A B` (the two endpoints).
`git diff A...B` = from the merge base of A and B to B: only what B changed
since it split off.

## merge-base
What is a merge base?
---
The best common ancestor of two commits, where their histories split.
A merge compares both sides against it (three-way merge). `git merge-base A B`
prints it.

## is-ancestor
How do you check that a commit is reachable from `HEAD`?
---
`git merge-base --is-ancestor COMMIT HEAD`: it prints nothing, the exit code is
the answer (0 yes, 1 no). "Reachable from HEAD" and "ancestor of HEAD" are the
same question, and a commit counts as its own ancestor. The order matters:
swapped, it asks whether HEAD is an ancestor of COMMIT.

## is-ancestor-error (medium, react)
A script runs `if git merge-base --is-ancestor "$c" HEAD; then ... else echo "not
merged"; fi`. It says "not merged" for a mistyped hash. Why?
---
Exit code 1 means "not an ancestor", but an error such as an unknown commit is
128, and `if` sends every non-zero code to `else`. Test for 1 explicitly, or
check the commit first with `git rev-parse --verify -q "$c^{commit}"`.

## is-ancestor-shallow (hard, react)
In a CI clone made with `--depth 1`, `git merge-base --is-ancestor` says an old
commit isn't in `HEAD`, though it is. Why?
---
Git can only follow the parents it has. A shallow clone cuts history off, so
the walk stops early: exit 1 if the commit was fetched some other way, 128 if
it is missing altogether. Run `git fetch --unshallow` first.

## contains-vs-merged (medium)
`git branch --contains C` vs `git branch --merged C`?
---
Opposite directions. `--contains C`: branches that can reach C (who has this
fix?). `--merged C`: branches whose tip C can reach (what is already in, so
safe to delete?). Without C, both use `HEAD`.

## fast-forward
What is a fast-forward?
---
When the branch you update is an ancestor of the other, git just moves the
branch pointer forward: no merge commit, no new commit at all. `--no-ff`
forces a merge commit, `--ff-only` refuses anything else.

## ours-theirs (medium)
What are "ours" and "theirs" during a merge, and during a rebase?
---
Merge: ours = the branch you're on, theirs = the one coming in. Rebase: swapped,
ours = the base you're replaying onto, theirs = your own commit being replayed.

## conflict-stages (medium)
What does the index hold for a file in conflict?
---
Three numbered versions instead of one: stage 1 the merge base, 2 ours,
3 theirs (`git show :2:file`). `git add file` replaces them with one stage 0
version, which marks it resolved.

## rebase
What does a rebase do to commits?
---
It replays each commit on a new base as a new commit (new id); the old ones
stay only in the reflog. Rebase only commits nobody else has.

## remote
What is a remote, and `origin`?
---
A named URL of another repository, stored in `.git/config`. `origin` is just
the name `git clone` gives the one you cloned from.

## remote-tracking
What is a remote-tracking branch (`origin/main`)?
---
A local ref, `refs/remotes/origin/main`, recording where the server's `main`
was at your last fetch or push. Only `fetch` and `push` move it; you never
commit on it.

## upstream
What is a branch's upstream?
---
The remote-tracking branch it follows (`branch.<name>.remote` and `.merge`
in config). `git push`, `git pull` and `git status` (ahead/behind) use it with
no arguments. `git push -u` or `git branch -u` sets it; `@{u}` names it.

## bare
What is a bare repository?
---
A repository with no working tree: the `.git` contents directly in a folder,
usually named `name.git`. Servers keep bare repositories, since nobody edits
files there.

## pathspec
What is a pathspec?
---
The path arguments that limit a command to some files. Relative to the current
folder, and wildcards match across `/` (`'*.c'` matches `src/a.c`; quote it).
Magic: `':!*.md'` (exclude), `':/path'` (from the top).

## double-dash
What does `--` do in a git command?
---
Separates revisions from paths: `git log -- main` is about a file named
`main`, `git checkout main -- a.c` restores `a.c` from `main`. Without it git
guesses, and errors out when a name could be both.

## reflog
What is the reflog?
---
A local log of every position of `HEAD` and of each branch, read with
`git reflog` and named `HEAD@{n}`. It finds commits after a bad reset or
rebase. Not pushed or cloned; entries expire (90 days by default).

## reflog-vs-tilde
`HEAD@{3}` vs `HEAD~3`?
---
`HEAD~3` follows parents: three commits back in history. `HEAD@{3}` counts
moves of `HEAD` (commit, checkout, reset, rebase...): where HEAD was three
moves ago, which can be on another branch or a commit history no longer has.

## reflog-shift
What is `HEAD@{1}` right after a `git reset --hard`, and does it stay so?
---
The commit you just left, so `git reset --hard HEAD@{1}` undoes the reset.
The numbers count from now: every new move shifts all entries by one, so
read `git reflog` again before using an old number.

## head-vs-branch-reflog (medium)
`HEAD@{2}` vs `main@{2}` vs `@{2}`?
---
`HEAD@{2}` reads HEAD's log, which includes switching branches and commits
made elsewhere. `main@{2}` reads main's own log: only moves of main. A bare
`@{2}` means the current branch's log, not HEAD's. (`@{-2}` is different: the
branch checked out two switches ago.)

## reflog-date-fallback (medium)
What does `HEAD@{1 hour ago}` give when the reflog is younger than that?
---
The oldest entry, with a warning ("log for 'HEAD' only goes back to ...");
it does not fail. The date is when the ref moved locally, not the commit date.

## reflog-fresh-clone (medium)
Why does `HEAD@{1}` fail in a fresh clone?
---
The reflog is local and not cloned: a clone starts with one entry
("clone: from ..."), so there is no `@{1}` yet ("log for 'HEAD' only has 1
entries"). Moves made after the clone do get logged.

## reset-modes
What do `git reset --soft`, `--mixed` and `--hard` change?
---
All move the current branch to the given commit. `--soft` stops there,
`--mixed` (default) also resets the index, `--hard` also resets the working
tree (uncommitted changes lost).

## porcelain-plumbing
Porcelain vs plumbing commands?
---
Porcelain: user commands (`status`, `commit`, `log`) whose output may change.
Plumbing: low-level commands for scripts (`cat-file`, `rev-parse`,
`update-ref`, `ls-tree`) with stable output. `--porcelain` on a porcelain
command asks for a stable, script-friendly format.

## stash-ref (medium)
Where is a stash stored?
---
As commits (working tree, index, optionally untracked files) on the ref
`refs/stash`; `stash@{0}`, `stash@{1}` are entries of its reflog. A dropped
stash is an unreachable commit until gc.

## loose-packed (medium)
Loose objects vs packfiles?
---
A loose object is one compressed file, `.git/objects/ab/cdef...`. A packfile
(`.git/objects/pack/*.pack` plus `.idx`) holds many objects, stored as deltas
against each other. `git gc` packs loose objects; fetch and clone transfer packs.

## dangling (medium)
Unreachable vs dangling objects?
---
Unreachable: no ref (or reflog) leads to it. Dangling: unreachable and also
not pointed to by any other unreachable object, so the tip of lost work.
`git fsck --unreachable` / `--lost-found` list them.

## refspec
What is a refspec?
---
`[+]src:dst` mapping refs from one repository to another for fetch and push.
`+` allows non-fast-forward updates. Default fetch:
`+refs/heads/*:refs/remotes/origin/*`. An empty src (`:old`) on push deletes.

## config-levels (medium)
Where does git read config from, and which wins?
---
System (`/etc/gitconfig`), global (`~/.gitconfig` or
`~/.config/git/config`), local (`.git/config`), then worktree; later wins,
and `-c key=value` beats all. `git config --show-origin` shows the file.

## worktree (medium)
What is a linked worktree?
---
An extra working tree with its own `HEAD` and index, sharing the repository's
objects and refs (`git worktree add`). A branch can be checked out in only one
worktree at a time.

## submodule (medium)
What does the parent repository store for a submodule?
---
A gitlink: a tree entry with mode `160000` holding one commit id of the other
repository, plus its URL in `.gitmodules`. The parent pins a commit, not a
branch.

## shallow (medium)
What is a shallow clone?
---
A clone with history cut at some depth (`--depth`). The cut commits are listed
in `.git/shallow` and look like root commits; `git fetch --unshallow` fetches
the rest.

## partial-clone (hard)
What is a partial clone?
---
A clone that skips some objects (`--filter=blob:none`: no file contents, only
commits and trees). The server is recorded as a promisor remote, and git
fetches missing blobs on demand when it needs them.

## replace (hard)
What does `git replace` do?
---
Adds a ref `refs/replace/<id>` so git shows another object wherever the
original one is asked for, without rewriting history. `--graft` uses it to
give a commit other parents, e.g. none to cut history off.

## approxidate
Which dates do `git log --since` and `--until` take?
---
Git's loose "approxidate" grammar: `'2 weeks ago'`, `2.weeks.ago`,
`yesterday`, `'last friday'`, `noon`, `2026-01-31`. Unknown words are
ignored rather than rejected, so check the result.

## log-graph
How do you see the shape of a repository's history?
---
`git log --graph --oneline --all`: every branch and tag as a text graph.
`--decorate` shows ref names (default on a terminal), `--simplify-by-decoration`
keeps only labeled commits, `--date-order` / `--topo-order` choose the
ordering.

## log-files
Which `git log` options show what each commit changed?
---
`--stat` (files with +/- bars), `--shortstat` (one total line),
`--numstat` (numbers for scripts), `--name-only`, `--name-status` (A M D R
letters), `-p` (full patch). They work for `git show` too.

## log-filters
Which `git log` options limit which commits show?
---
`-n 5` (or `-5`), `--since`/`--until`, `--author`, `--grep` (`-i`, `--all-match`),
`-S`/`-G` (changes matching), `--first-parent`, `--merges` / `--no-merges`,
`--diff-filter=ADMR`, `-- PATH`, `--reverse` (oldest first), `--all`, `A..B`.

## log-format (medium)
Which `--format` placeholders do you use most?
---
`%h`/`%H` short/full hash, `%s` subject, `%b` body, `%an`/`%ae` author name
and email, `%cn` committer, `%ad` author date (style with `--date=short`,
`iso`, `relative`, `format:%Y-%m`), `%ar` relative date, `%d` ref names,
`%p` parent hashes, `%n` newline.

## diff-forms
What does each form of `git diff` compare?
---
- `git diff`: work tree vs index (unstaged changes).
- `--staged` (`--cached`): index vs HEAD.
- `git diff HEAD`: work tree vs HEAD (both).
- `git diff A B` or `A..B`: the two commits.
- `git diff A...B`: merge base of A and B vs B (what B changed).
- `-- PATH` limits any of them.

## diff-output
Which options change what `git diff` prints?
---
`--stat`, `--name-only`, `--name-status`, `--word-diff` (words in lines),
`-w` (ignore whitespace), `--check` (whitespace errors, non-zero exit), `-U0` (no
context), `--color-moved` (moved lines in another color), `-M` (find
renames), `--diff-algorithm=histogram`.

## status-flags
Which `git status` options matter?
---
`-s` short (two columns: index, work tree; `??` untracked), `-b` the branch
line with ahead/behind, `--porcelain=v2` stable format for scripts, `-uno`
hide untracked files (fast on huge repos), `--ignored` show ignored files.

## add-flags
`git add -A` vs `-u` vs `-p` vs `-N`?
---
- `-A` (`--all`): stage everything, new and deleted files too.
- `-u`: only already-tracked files (changes and deletions, no new files).
- `-p`: choose hunks one by one (`y` `n` `s` split `e` edit `q`).
- `-N`: record a new path without content (intent to add), so `git diff`
  shows it.

## commit-a (react)
`git commit -a` left a new file out. Why?
---
`-a` stages changes to tracked files only (like `git add -u`) before
committing. New files must be added with `git add` first.

## commit-flags
Which `git commit` options do you use most?
---
`-m msg` (repeat for paragraphs), `-a`, `--amend` (`--no-edit` keeps the
message), `-v` (show the diff in the editor), `--fixup=COMMIT` (for
autosquash), `--author='N <e>'`, `--allow-empty`, `-n`/`--no-verify` (skip
pre-commit and commit-msg hooks), `-S` (sign).

## branch-flags
Which `git branch` options do you use most?
---
`-a` all (with remote-tracking), `-r` remote-tracking only, `-v`/`-vv` tip
and upstream, `-m old new` rename, `-d` delete merged (`-D` force),
`--contains C`, `--merged`/`--no-merged`, `--sort=-committerdate`, `-u
origin/x` set upstream, `--show-current`.

## switch-restore
What did `git switch` and `git restore` split out of `checkout`?
---
`switch`: branches only (`-c new`, `-` previous, `--detach REV`, DWIM from a
remote branch). `restore`: files only (`--staged` unstage, `--source=REV`
another version, `-p` hunks, `--worktree` default). `checkout` still does both,
which made `git checkout name` ambiguous.

## merge-flags
Which `git merge` options do you use most?
---
`--no-ff` (always a merge commit), `--ff-only` (refuse unless fast-forward),
`--squash` (stage the combined changes, no merge commit), `--no-commit`,
`--abort`, `--continue`, `-X ours`/`-X theirs` (pick a side in conflicting
hunks only), `-m msg`, `--no-edit`.

## squash-merge (medium, react)
After `git merge --squash feature` and a commit, `git branch -d feature`
refuses. Why?
---
A squash makes a new commit with the same changes; feature's commits aren't
in main's history, so git sees feature as unmerged. Use `branch -D` once
you're sure.

## rebase-flags (medium)
Which `git rebase` options do you use most?
---
`-i` (edit the todo list: pick, reword, edit, squash, fixup, drop, exec),
`--onto NEW OLD`, `--autosquash` (place fixup! commits), `--autostash`,
`-x CMD` (run tests after each commit), `--update-refs` (move stacked
branches too), `--continue`, `--skip`, `--abort`, `--root`.

## cherry-pick-flags
Which `git cherry-pick` options matter?
---
`-x` (note the original hash in the message), `-n` (apply, don't commit),
`A..B` (a range, A excluded), `-e` (edit message), `-m 1` (pick a merge
commit), `--continue`/`--skip`/`--abort`.

## picked-not-reachable (medium, react)
You cherry-picked a commit onto main, but git says main doesn't contain it.
Why?
---
The copy has other parents, so it is another commit with another hash.
Reachability follows hashes, not changes. The same goes for a commit you
rebased: the original is no longer in the branch.

## git-cherry (medium)
What does `git cherry HEAD feature` show?
---
feature's commits that aren't reachable from `HEAD`, compared by their patch:
`-` = `HEAD` already has the same change under another hash, `+` = it doesn't.
`-v` adds the subjects. Several commits squashed into one still show `+`:
no single patch matches.

## revert-merge (hard)
How do you revert a merge commit, and what is the catch?
---
`git revert -m 1 MERGE`: undo relative to the first parent (main's side).
Catch: the branch's commits stay "merged", so merging the branch again
brings nothing. To re-merge, revert the revert first.

## stash-cmds
Which `git stash` commands and options do you use?
---
`push -m msg [-- paths]`, `-u` (untracked), `-k` (keep the index), `-p`
(hunks), `list`, `show -p stash@{1}`, `apply` (keep) vs `pop` (drop after),
`drop`, `clear`, `branch NAME` (new branch from a stash).

## tag-kinds
Annotated vs lightweight tags?
---
Annotated (`git tag -a v1 -m msg`): an object with tagger, date, message,
optionally signed (`-s`). Lightweight (`git tag v1`): just a ref to a commit.
Releases use annotated; `git describe` ignores lightweight unless `--tags`.
`git tag -l 'v1.*'`, `-d` delete, `git push origin v1` or `--tags`.

## push-flags
Which `git push` options do you use most?
---
`-u origin br` (push and set upstream), `--force-with-lease` (force, unless
the server moved since your fetch), `--tags` / `--follow-tags` (annotated tags
on pushed commits), `--delete br` (or `:br`), `origin HEAD` (current branch),
`-n` dry run. `push.autoSetupRemote true` makes `-u` automatic.

## fetch-pull-flags
Which `git fetch` and `git pull` options do you use?
---
fetch: `--prune` (drop deleted remote branches), `--all` (every remote),
`--tags`, `--depth`/`--unshallow`. pull: `--rebase` (rebase instead of merge),
`--ff-only` (refuse to create a merge), `--autostash`. Set the default with
`pull.rebase true` or `pull.ff only`.

## remote-cmds
Which `git remote` commands do you use?
---
`git remote -v` (URLs), `add NAME URL`, `set-url NAME URL` (`--push` for a
separate push URL), `rename`, `remove`, `show NAME` (branches, tracking),
`prune NAME`, `get-url`. `git ls-remote NAME` lists the server's refs
without fetching.

## clone-flags
Which `git clone` options matter?
---
`--branch B` (check out B; also a tag), `--single-branch`, `--depth N`
(shallow), `--filter=blob:none` (partial), `--recurse-submodules`, `--bare`
(no work tree, for servers), `--mirror` (bare plus all refs, for backups),
`-o NAME` (remote name), `--sparse`.

## clean-flags
Which `git clean` options decide what gets deleted?
---
`-n` dry run, `-f` required to delete, `-d` folders too, `-x` ignored files
as well, `-X` only ignored files, `-i` interactive, `-e PATTERN` exclude.
`git clean -ndx` first, then `-fdx`, for a pristine tree.

## describe (medium)
What does `git describe` print?
---
The nearest annotated tag reachable from a commit, the number of commits
since it, and `g` + the short hash: `v1.2-14-g2a3b4c5`. `--tags` includes
lightweight tags, `--always` falls back to the hash, `--dirty` marks local
changes, `--abbrev=0` gives the tag only. Build scripts use it for versions.

## grep-flags
Which `git grep` options do you use?
---
`-n` line numbers, `-i` ignore case, `-w` whole words, `-l` file names only,
`-c` counts, `-e A --and -e B` (both on a line), `-p` show the function,
`REV` search another commit (`git grep TODO v1.0`), `-- '*.py'` limit paths.
A range needs expanding: `git grep TODO $(git rev-list A..B)`.
Searches tracked files only; `--untracked` adds others.

## config-useful (medium)
Which git settings do many people turn on?
---
`init.defaultBranch main`, `pull.rebase true`, `push.autoSetupRemote true`,
`fetch.prune true`, `rebase.autoStash true`, `rebase.autoSquash true`,
`merge.conflictStyle zdiff3` (base shown in conflicts), `diff.algorithm
histogram`, `rerere.enabled true`, `branch.sort -committerdate`,
`help.autocorrect prompt`.

## config-cmds
How do you read and write git settings?
---
`git config --global key value` (`--local` default, `--system`),
`git config --get key`, `--list --show-origin` (where each comes from),
`--unset key`, `-e` (edit the file). Files: `/etc/gitconfig`,
`~/.gitconfig` or `~/.config/git/config`, `.git/config`.

## bisect-cmds
Which `git bisect` commands do you use?
---
`start BAD GOOD`, `good`, `bad` (or `old`/`new`), `skip` (untestable commit),
`run ./test.sh` (exit 0 good, 125 skip, other 1-127 bad), `log`, `reset` (back to
where you started). It halves the range each step: 1000 commits take ~10
tests.

## mv-rm
What do `git mv` and `git rm` do?
---
`git mv old new`: rename and stage both sides. `git rm file`: delete and
stage; `--cached` untrack but keep the file; `-r` folders. Git stores no
renames; it detects them by content when diffing (`-M`, `--follow`).

## archive (medium)
How do you export a commit's files without `.git`?
---
`git archive --prefix=app-1.0/ -o app-1.0.tar.gz v1.0` (format from the
extension, or `--format=zip`). Timestamps come from the commit, so the
archive is reproducible; `export-ignore` in `.gitattributes` leaves files
out.

## restore-where (medium)
`git restore FILE`, `git restore -S FILE`, `git restore -SW FILE`: what does
each write, and where does the content come from without `--source`?
---
- Plain (`-W`, `--worktree`): the working tree only, from the index.
- `-S` (`--staged`): the index only, from `HEAD` (unstaging); the
  working tree is untouched.
- `-S -W`: both, from `HEAD`.
- `-s REV` (`--source=REV`) replaces the default source with any commit,
  tag or tree, for whichever of the two is written: `git restore -s
  HEAD~3 app.py` brings back an old version in the working tree only.
- A path that the source doesn't have is deleted (no-overlay mode).

## restore-vs-checkout (medium, react)
`git checkout REV -- PATH` vs `git restore --source=REV PATH`: why aren't
they the same?
---
- checkout writes the index and the working tree; plain restore
  writes only the working tree, so `git status` shows ` M` instead of
  `M ` (staged). `git restore -s REV -SW PATH` writes both.
- checkout is overlay mode: it adds and overwrites but never deletes, so
  files under PATH that REV doesn't have stay. restore deletes them
  (`--overlay` / `checkout --no-overlay` switch modes).
- A path missing in REV: checkout fails ("pathspec did not match"),
  restore deletes the file.

## pathspec-magic (medium)
Name the pathspec magic words and their short forms.
---
- `:(exclude)PATH`, short `:!PATH` or `:^PATH`: drop matches
  (`git diff -- . ':!*.lock'`). With only excludes, git adds `.`.
- `:(top)PATH`, short `:/PATH`: from the repository root, wherever you are.
- `:(icase)`: case-insensitive. `:(literal)`: `*` and `?` are plain
  characters. `:(glob)`: shell-style, `*` stops at `/` and `**/` spans
  folders.
- Combine with commas: `':(top,icase)src/*'`. Quote them all: the shell
  would expand `*` and `!`.

## rev-path-relative (hard, react)
In `src/`, `git show HEAD:a.py` fails with "path 'src/a.py' exists, but not
'a.py'". Why, when `git log -- a.py` works there?
---
`REV:path` is relative to the repository root; pathspecs (after `--`) are
relative to the current folder. Write `HEAD:src/a.py`, or `HEAD:./a.py`
(`./` makes it relative to the current folder).
