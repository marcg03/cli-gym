"""Build the Anki deck (.apkg) from the challenges folder: one note per drill.

    python3 gen.py CHALLENGES_DIR OUT.apkg [ID_PREFIX...]

Everything Anki uses to recognize a note stays fixed between builds, so
importing a new build updates the cards and keeps the review history (see
DESIGN.md): the note GUID comes from the drill id only, and the note type,
its fields and the deck have fixed ids. A drill renamed to its plain
<tool>-<NN> id keeps its old id as its key (legacy-ids.txt).
"""
import os, re, sys, zlib
import genanki, markdown

# Never change these ids, the note type's name or its FIELDS: Anki matches
# notes, the note type and the deck by them. Templates and CSS may change.
MODEL_ID = 1764547200
DECK_ID = 1764547201
ROOT = "cli-gym"
FIELDS = ["Order", "Id", "Title", "Task", "Answer", "Remember", "Run",
          "Tool", "Kind", "Difficulty", "Extra"]

# Drills removed from the gym: they become a "retired" stub to delete in Anki.
RETIRED = os.path.join(os.path.dirname(os.path.abspath(__file__)), "retired.txt")
# Concept cards: plain question and answer, one file per tool (see DESIGN.md).
CARDS = os.path.join(os.path.dirname(os.path.abspath(__file__)), "cards")
CONCEPT_MODEL_ID = 1764547202
CONCEPT_FIELDS = ["Order", "Id", "Front", "Back", "Tool", "Kind", "Difficulty", "Extra"]
# Drills never booted or played yet: tagged eval-only, with a note on the card.
EVAL_ONLY = os.path.join(os.path.dirname(os.path.abspath(__file__)), "eval-only.txt")
# Old ids of renamed drills, "<new> <old>" per line: the GUID and the position
# hash use the old id, so Anki keeps the notes' history. Frozen.
LEGACY = os.path.join(os.path.dirname(os.path.abspath(__file__)), "legacy-ids.txt")

# Foundational tools come in the first EARLY of each stage, other tools spread
# over all of it.
FOUNDATIONAL = set("""
    shell redirect pipe expand quote flow script env job hist rl bash zsh
    grep sed awk cut sort uniq tr head tail wc find xargs perm user proc git ssh
    svc unit timer journal sd store gen registry rebuild cache
    tty vt term stty tput infocmp tic esc locale scriptcmd foot
    man info""".split())
EARLY = 0.7

# Packaging combines language tooling with Nix, so it comes after that tooling:
# these tools take the last LATE_SPAN of each stage, in this order, and the
# tooling they build on is kept out of it.
LATE = ["deriv", "cpkg", "pypkg"]
BEFORE_LATE = set(("gcc make cmake pkgconf meson autotools ld ldd readelf nm objcopy patchelf gdb core "
                   "debuginfod ldso binpatch procmem link musl elf "
                   "py pip pyproj pytest uvpy ruff mypy").split())
LATE_SPAN = 0.12
STAGE_SPAN = 100000  # positions per stage: 100000 to 699999

# Cross-tool layer: comparisons of one idea across tools, played only once
# every tool's own drills are done. Same idea, different grammar (A) and same
# intent, different flag (B) take stage 5; same flag, different meaning (C)
# takes stage 6, since it needs each tool known well. Inside these stages,
# easy comes before medium before hard.
CROSS = set("""
    xtime xpat xsize xrange xnull xpath xopt xexit xnix xnixopt
    xpager xhead xplain xjson xcol xsort xcolor xquiet xdry xyes xfollow xdepth xsh""".split())
CROSS_FLAG = set(["xflag"])
# Combo drills chain staple tools (du | sort -h, git ls-files -z | xargs -0
# sed -i...) in proven idioms. They need every tool's own cards first, so
# they share stage 5 with the cross-tool layer.
COMBO = set(["combo"])

# Progression: stages of (kind, difficulty), played in this order.
STAGES = [
    [("remember", "easy")],
    [("remember", "medium"), ("react", "easy")],
    [("remember", "hard"), ("react", "medium")],
    [("react", "hard")],
]

AREAS = {
    "Shell": "bash zsh redirect pipe expand quote flow script env job hist rl shell path echo",
    "Terminal": "tty vt term stty tput infocmp tic esc locale scriptcmd foot",
    "Docs": "man info manpage",
    "Text": "grep sed awk head tail wc cut tr sort uniq paste comm seq tac cat diff sum",
    "Files": "ls cp mv rm mkdir ln touch truncate stat file du df find xargs tar gzip zstd cpio perm",
    "Search and data": "rg fd fzf ast-grep jq yq sqlite",
    "Git": "git",
    "Nix": "nix nixcli nixlang module flake overlay nixos facter direnv store gen registry rebuild cache pkgs rfc nixdocs",
    "Packaging": "deriv cpkg pypkg",
    "Secrets": "gpg age sops ssh-to-age pass openssl",
    "System": "user proc ps kill svc slice limit unit timer journal sd sdtime ulimit sysctl findmnt free vmstat top htop btop dmesg lsblk date sys",
    "Remote and sessions": "ssh rsync tmux",
    "Editors and TUIs": "vim nvim helix lazygit yazi",
    "Build": "gcc make cmake pkgconf meson autotools",
    "Debug": "gdb core debuginfod procmem strace ltrace valgrind perf bisect",
    "Binaries": "readelf objdump nm ldd xxd hexdump od strings asm patchelf binpatch addr2line size objcopy cxxfilt ld ldso link musl",
    "Python": "py pip pyproj pytest uvpy ruff mypy",
    "Automation": "sleep timeout flock parallel hyperfine watch entr cron",
    "Storage": "part fs lvm luks swap raid imp dm blk vfs",
    "Kernel": "mod drv udev kern log oom oops hang fw initrd boot cg cap mem sched uring kvm bpf ftrace trace elf sym fhs tmpfiles",
    "Network": "net nft",
    "Processes": "fork exec dup wait sig pgrp fds cred maps clone errno poll pthread omp",
    "Platform": "dbus polkit pam nss logind sudo",
    "Sandboxing": "ns userns chroot pivot prop landlock seccomp harden bwrap setpriv capsh sdrun firejail nsjail ovl nspawn crun runc podman skopeo nixc nixsb bridge beyond",
    "Graphics": "raylib glsl uv gpgpu",
    "Cross-tool": " ".join(sorted(CROSS | CROSS_FLAG)),
    "Combos": " ".join(sorted(COMBO)),
}
AREA = {tool: area for area, tools in AREAS.items() for tool in tools.split()}

CSS = """
.card { font-family: sans-serif; font-size: 17px; text-align: left; max-width: 46em; margin: auto; }
pre, code { font-family: monospace; }
pre { background: #f2f2f2; padding: 0.6em; overflow-x: auto; }
.nightMode pre { background: #2a2a2a; }
.title { font-weight: bold; margin-bottom: 0.6em; }
.meta { color: #888; font-size: 13px; }
.remember { border-left: 4px solid #4a8; padding-left: 0.6em; margin: 0.8em 0; }
.run { margin-top: 0.8em; font-size: 14px; }
.cmd { display: flex; align-items: center; gap: 0.5em; margin: 0.3em 0; }
.cmd .where { color: #888; min-width: 6em; }
.cmd code { flex: 1; background: #f2f2f2; padding: 0.3em 0.5em; overflow-x: auto; white-space: nowrap; user-select: all; -webkit-user-select: all; }
.nightMode .cmd code { background: #2a2a2a; }
"""

# Where the gym is played from: a box for each, built from the drill id; one
# click selects the whole command for Ctrl+C. Quoted so zsh leaves # alone.
REMOTE = "github:marcg03/cli-gym/claude/main"
RUN = (
    '<div class="run">'
    f'<div class="cmd"><span class="where">From GitHub</span>'
    f'<code onclick="cliGymSelect(this)">nix run \'{REMOTE}#{{{{Id}}}}\'</code></div>'
    '<div class="cmd"><span class="where">In the repo</span>'
    '<code onclick="cliGymSelect(this)">nix run \'.#{{Id}}\'</code></div></div>'
    """<script>
function cliGymSelect(el) {
  var r = document.createRange(); r.selectNodeContents(el);
  var s = window.getSelection(); s.removeAllRanges(); s.addRange(r);
}
</script>""")

MODEL = genanki.Model(
    MODEL_ID, "cli-gym drill",
    fields=[{"name": n} for n in FIELDS],
    templates=[{
        "name": "Drill",
        # the commands are on the front: you run the drill before turning the card
        "qfmt": '<div class="title">{{Title}}</div>{{Task}}' + RUN + '<div class="meta">{{Id}}</div>',
        "afmt": '{{FrontSide}}<hr id="answer">{{Answer}}'
                '<div class="remember">{{Remember}}</div>{{#Extra}}<div>{{Extra}}</div>{{/Extra}}'
                '<div class="meta">{{Kind}}, {{Difficulty}}</div>',
    }],
    css=CSS, sort_field_index=0)  # Order: the browser's Sort Field column

CONCEPT_MODEL = genanki.Model(
    CONCEPT_MODEL_ID, "cli-gym concept",
    fields=[{"name": n} for n in CONCEPT_FIELDS],
    templates=[{
        "name": "Concept",
        "qfmt": '{{Front}}<div class="meta">{{Tool}}</div>',
        "afmt": '{{FrontSide}}<hr id="answer">{{Back}}{{#Extra}}<div>{{Extra}}</div>{{/Extra}}'
                '<div class="meta">{{Kind}}, {{Difficulty}}</div>',
    }],
    css=CSS, sort_field_index=0)

def html(text):
    return markdown.markdown(text, extensions=["fenced_code"])

# Drill ids are <tool>-<NN>; retired ids may still carry the old -<slug>.
def number_of(id):
    m = re.match(r"^.*?-(\d{2,3})(-|$)", id)
    return int(m.group(1)) if m else 0

def tool_of(id):
    m = re.match(r"^(.*?)-\d{2,3}(-|$)", id)
    return m.group(1) if m else "challenge"

def legacy_ids():
    out = {}
    if os.path.exists(LEGACY):
        for l in open(LEGACY):
            l = l.split("#")[0].split()
            if l:
                out[l[0]] = l[1]
    return out

def attr(text, name, default):
    m = re.search(rf'\b{name} = "([^"]*)"', text)
    return m.group(1) if m else default

def load(dir, id):
    nix = open(f"{dir}/default.nix").read()
    readme = open(f"{dir}/README.md").read()
    readme = re.sub(r"^# Answer:.*\n", "", readme)
    m = re.search(r"\n\*\*Remember:\*\* (.*)\s*$", readme, re.S)
    tool = tool_of(id)
    if re.match(r"^.*?-\d{2,3}-", id):
        sys.exit(f"{id}: a drill id is <tool>-<NN>, with no slug: a slug gives the answer away")
    return {
        "id": id, "key": LEGACY_IDS.get(id, id), "tool": tool, "title": attr(nix, "title", ""),
        "kind": attr(nix, "kind", "remember"), "difficulty": attr(nix, "difficulty", "easy"),
        "task": open(f"{dir}/task.md").read(),
        "answer": readme[:m.start()] if m else readme,
        "remember": m.group(1).strip() if m else "",
        "prereqs": re.findall(r'"([^"]+)"', (re.search(r"^  prereqs = \[([^]]*)\]", nix, re.M) or [None, ""])[1]),
    }

def load_concepts(dir):
    """anki/cards/<tool>.md: each card is a `## <name>` heading, optionally
    `## <name> (medium)` or `(hard, react)`, then the front, a line `---`,
    and the back, in Markdown. The card id is <tool>/<name>."""
    out = []
    for file in sorted(os.listdir(dir)) if os.path.isdir(dir) else []:
        if not file.endswith(".md"):
            continue
        tool = file[:-3]
        text = open(f"{dir}/{file}").read()
        for i, part in enumerate(re.split(r"^## ", text, flags=re.M)[1:]):
            head, _, body = part.partition("\n")
            m = re.match(r"^(\S+)\s*(?:\(([^)]*)\))?\s*$", head)
            if not m:
                sys.exit(f"{file}: bad card heading: {head}")
            attrs = [a.strip() for a in (m.group(2) or "").split(",") if a.strip()]
            front, sep, back = ("\n" + body).partition("\n---\n")
            if not sep:
                sys.exit(f"{file}: card {m.group(1)} has no --- line between front and back")
            out.append({
                "id": f"{tool}/{m.group(1)}", "tool": tool, "concept": True, "index": i,
                "kind": "react" if "react" in attrs else "remember",
                "difficulty": next((a for a in attrs if a in ("easy", "medium", "hard")), "easy"),
                "front": front.strip(), "back": back.strip(),
            })
    ids = [c["id"] for c in out]
    if len(ids) != len(set(ids)):
        sys.exit("duplicate concept card ids")
    return out

def position(d):
    """A drill's place in the new-card queue, computed from the drill alone so
    it never changes when other drills are added: the stage, then a fixed
    shuffle from a hash of the id. Foundational drills fall in the first
    EARLY of the stage, so they come sooner and run out first."""
    stage = next((i for i, st in enumerate(STAGES) if (d["kind"], d["difficulty"]) in st), None)
    if stage is None:
        sys.exit(f"unknown kind or difficulty: {d['id']}")
    h = zlib.crc32(d.get("key", d["id"]).encode()) / 2**32
    if d["tool"] in CROSS or d["tool"] in CROSS_FLAG or d["tool"] in COMBO:
        stage = len(STAGES) + (d["tool"] in CROSS_FLAG)
        h = (["easy", "medium", "hard"].index(d["difficulty"]) + h) / 3
    elif d["tool"] in FOUNDATIONAL:
        h *= EARLY
    elif d["tool"] in LATE:
        i = LATE.index(d["tool"])
        h = 1 - LATE_SPAN + (i + h) * LATE_SPAN / len(LATE)
    elif d["tool"] in BEFORE_LATE:
        h *= 1 - LATE_SPAN
    return (stage + 1) * STAGE_SPAN + int(h * (STAGE_SPAN - 1))

def order(drills):
    """(position, drill) pairs in queue order. Within a tool and stage, the
    drills take that tool's positions in id order, so its basics come first."""
    slots = {}
    for d in drills:
        slots.setdefault((d["tool"], position(d) // STAGE_SPAN), []).append(d)
    out = []
    for ds in slots.values():
        ps = sorted(position(d) for d in ds)
        # concept cards first, in file order, then the drills in id order
        ds = sorted(ds, key=lambda d: (not d.get("concept"), d.get("index", 0),
                                       number_of(d["id"]), d["id"]))
        out += zip(ps, ds)
    return sorted(after_prereqs(out), key=lambda pd: (pd[0], pd[1].get("key", pd[1]["id"])))

def after_prereqs(placed):
    """A drill with `prereqs = [ "zstd" "cpio" ];` in its default.nix uses those
    tools without teaching them: it moves to just after the last card of those
    tools in its stage or an earlier one, unless it already comes later. So the
    tools' basics come first, and their harder cards don't drag it to a later
    stage."""
    last = {}
    for p, d in placed:
        s = p // STAGE_SPAN
        last[(d["tool"], s)] = max(last.get((d["tool"], s), 0), p)
    out = []
    for p, d in placed:
        for t in d.get("prereqs", []):
            if not any(tool == t for tool, _ in last):
                sys.exit(f"{d['id']}: prereqs {t}, which has no drills or cards")
        s = p // STAGE_SPAN
        before = [q for (t, st), q in last.items() if t in d.get("prereqs", []) and st <= s]
        out.append((max([p] + [q + 1 for q in before]), d))
    return out

def ids_in(path):
    if not os.path.exists(path):
        return []
    return [l.split("#")[0].strip() for l in open(path) if l.split("#")[0].strip()]

def note(d, pos, rev, untested):
    tool = d["tool"]
    extra = ("<p><i>Not played yet: this drill was only evaluated, so its setup or "
             "check may be wrong.</i></p>") if untested else ""
    return genanki.Note(
        model=MODEL,
        fields=[f"{pos:06d}", d["id"], d["title"], html(d["task"]), html(d["answer"]),
                html("**Remember:** " + d["remember"]) if d["remember"] else "",
                "", tool, d["kind"], d["difficulty"], extra],
        guid=genanki.guid_for(ROOT, d["key"]),
        due=pos,
        tags=[f"tool::{tool}", "area::" + AREA.get(tool, "other").replace(" ", "_").lower(),
              f"kind::{d['kind']}", f"difficulty::{d['difficulty']}",
              "foundational" if tool in FOUNDATIONAL else "other", f"build::{rev}"]
             + (["eval-only"] if untested else []))

def concept_guid(id):
    return genanki.guid_for(ROOT, "concept", id)

def concept_note(c, pos, rev):
    tool = c["tool"]
    return genanki.Note(
        model=CONCEPT_MODEL,
        fields=[f"{pos:06d}", c["id"], html(c["front"]), html(c["back"]), tool,
                c["kind"], c["difficulty"], ""],
        guid=concept_guid(c["id"]), due=pos,
        tags=[f"tool::{tool}", "area::" + AREA.get(tool, "other").replace(" ", "_").lower(),
              f"kind::{c['kind']}", f"difficulty::{c['difficulty']}",
              "foundational" if tool in FOUNDATIONAL else "other", "concept", f"build::{rev}"])

def retired_note(id, pos, rev):
    if "/" in id:  # a concept card keeps its own note type
        return genanki.Note(
            model=CONCEPT_MODEL,
            fields=[f"{pos:06d}", id, f"<p>Retired: {id}</p>",
                    "<p>This card was removed. Delete this note.</p>", id.split("/")[0], "", "", ""],
            guid=concept_guid(id), due=pos, tags=["retired", f"build::{rev}"])
    return genanki.Note(
        model=MODEL,
        fields=[f"{pos:06d}", id, f"Retired: {id}",
                "<p>This drill was removed from the gym. Delete this note.</p>",
                "", "", "", tool_of(id), "", "", ""],
        guid=genanki.guid_for(ROOT, LEGACY_IDS.get(id, id)), due=pos, tags=["retired", f"build::{rev}"])

LEGACY_IDS = legacy_ids()

def main():
    src, out, *prefixes = sys.argv[1:]
    ids = [id for id in sorted(os.listdir(src))
           if os.path.isfile(f"{src}/{id}/task.md")
           and (not prefixes or id.startswith(tuple(prefixes)))]
    concepts = [c for c in load_concepts(CARDS) if not prefixes or c["id"].startswith(tuple(prefixes))]
    drills = order([load(f"{src}/{id}", id) for id in ids] + concepts)
    rev = os.environ.get("BUILD_REV", "unknown")
    date = os.environ.get("BUILD_DATE", "")
    deck = genanki.Deck(DECK_ID, ROOT, description=
        f"Built from cli-gym commit {rev}" + (f", {date}" if date else "") + ".")
    untested = set(ids_in(EVAL_ONLY))
    for pos, d in drills:
        deck.add_note(concept_note(d, pos, rev) if d.get("concept")
                      else note(d, pos, rev, d["id"] in untested))
    retired = ids_in(RETIRED)
    retired = [id for id in retired if id and id not in ids
               and id not in LEGACY_IDS.values()  # renamed, not retired
               and id not in {c["id"] for c in concepts}
               and (not prefixes or id.startswith(tuple(prefixes)))]
    for pos, id in enumerate(retired, 900000):
        deck.add_note(retired_note(id, pos, rev))
    genanki.Package(deck).write_to_file(out)
    print(f"{len(drills) - len(concepts)} drills, {len(concepts)} concept cards and {len(retired)} retired notes, build {rev} -> {out}")

main()
