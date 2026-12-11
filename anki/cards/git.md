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
`git archive` and `git restore --source` take one.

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
