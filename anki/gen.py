"""Build the Anki deck (.apkg) from the challenges folder: one note per drill.

    python3 gen.py CHALLENGES_DIR OUT.apkg [ID_PREFIX...]

Everything Anki uses to recognize a note stays fixed between builds, so
importing a new build updates the cards and keeps the review history (see
DESIGN.md): the note GUID comes from the drill id only, and the note type,
its fields and the deck have fixed ids.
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
# Drills never booted or played yet: tagged eval-only, with a note on the card.
EVAL_ONLY = os.path.join(os.path.dirname(os.path.abspath(__file__)), "eval-only.txt")

# Foundational tools come in the first EARLY of each stage, other tools spread
# over all of it.
FOUNDATIONAL = set("""
    shell redirect pipe expand quote flow script env job hist rl bash zsh
    grep sed awk cut sort uniq tr head tail wc find xargs perm user proc git ssh
    svc unit timer journal sd store gen registry rebuild""".split())
EARLY = 0.7
STAGE_SPAN = 100000  # positions per stage: 100000 to 499999

# Progression: stages of (kind, difficulty), played in this order.
STAGES = [
    [("remember", "easy")],
    [("remember", "medium"), ("react", "easy")],
    [("remember", "hard"), ("react", "medium")],
    [("react", "hard")],
]

AREAS = {
    "Shell": "bash zsh redirect pipe expand quote flow script env job hist rl shell path echo",
    "Text": "grep sed awk head tail wc cut tr sort uniq paste comm seq tac cat diff sum",
    "Files": "ls cp mv rm mkdir ln touch truncate stat file du df find xargs tar gzip perm",
    "Search and data": "rg fd fzf ast-grep jq yq sqlite",
    "Git": "git",
    "Nix": "nix nixlang module flake overlay nixos facter direnv store gen registry rebuild",
    "Secrets": "gpg age sops ssh-to-age pass openssl",
    "System": "user proc ps kill svc unit timer journal sd ulimit sysctl findmnt free vmstat top dmesg lsblk date sys",
    "Remote and sessions": "ssh rsync tmux",
    "Editors and TUIs": "vim nvim helix lazygit yazi",
    "Build": "gcc make",
    "Debug": "gdb strace ltrace valgrind perf",
    "Binaries": "readelf objdump nm ldd xxd hexdump od strings asm patchelf addr2line size objcopy cxxfilt ld",
    "Python": "py",
    "Automation": "timeout flock parallel hyperfine watch entr cron",
    "Storage": "part fs lvm luks swap raid imp dm blk vfs",
    "Kernel": "mod drv udev kern log oom oops hang fw initrd boot cg ns cap seccomp mem sched uring kvm bpf ftrace trace elf sym fhs tmpfiles",
    "Network": "net nft",
    "Platform": "dbus polkit pam nss logind sudo",
    "Graphics": "raylib glsl",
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

def html(text):
    return markdown.markdown(text, extensions=["fenced_code"])

def number_of(id):
    m = re.match(r"^.*?-(\d{2,3})-", id)
    return int(m.group(1)) if m else 0

def tool_of(id):
    m = re.match(r"^(.*?)-\d{2,3}-", id)
    return m.group(1) if m else "challenge"

def attr(text, name, default):
    m = re.search(rf'\b{name} = "([^"]*)"', text)
    return m.group(1) if m else default

def load(dir, id):
    nix = open(f"{dir}/default.nix").read()
    readme = open(f"{dir}/README.md").read()
    readme = re.sub(r"^# Answer:.*\n", "", readme)
    m = re.search(r"\n\*\*Remember:\*\* (.*)\s*$", readme, re.S)
    tool = tool_of(id)
    return {
        "id": id, "tool": tool, "title": attr(nix, "title", ""),
        "kind": attr(nix, "kind", "remember"), "difficulty": attr(nix, "difficulty", "easy"),
        "task": open(f"{dir}/task.md").read(),
        "answer": readme[:m.start()] if m else readme,
        "remember": m.group(1).strip() if m else "",
    }

def position(d):
    """A drill's place in the new-card queue, computed from the drill alone so
    it never changes when other drills are added: the stage, then a fixed
    shuffle from a hash of the id. Foundational drills fall in the first
    EARLY of the stage, so they come sooner and run out first."""
    stage = next((i for i, st in enumerate(STAGES) if (d["kind"], d["difficulty"]) in st), None)
    if stage is None:
        sys.exit(f"unknown kind or difficulty: {d['id']}")
    h = zlib.crc32(d["id"].encode()) / 2**32
    if d["tool"] in FOUNDATIONAL:
        h *= EARLY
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
        ds = sorted(ds, key=lambda d: (number_of(d["id"]), d["id"]))
        out += zip(ps, ds)
    return sorted(out, key=lambda pd: (pd[0], pd[1]["id"]))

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
        guid=genanki.guid_for(ROOT, d["id"]),
        due=pos,
        tags=[f"tool::{tool}", "area::" + AREA.get(tool, "other").replace(" ", "_").lower(),
              f"kind::{d['kind']}", f"difficulty::{d['difficulty']}",
              "foundational" if tool in FOUNDATIONAL else "other", f"build::{rev}"]
             + (["eval-only"] if untested else []))

def retired_note(id, pos, rev):
    return genanki.Note(
        model=MODEL,
        fields=[f"{pos:06d}", id, f"Retired: {id}",
                "<p>This drill was removed from the gym. Delete this note.</p>",
                "", "", "", tool_of(id), "", "", ""],
        guid=genanki.guid_for(ROOT, id), due=pos, tags=["retired", f"build::{rev}"])

def main():
    src, out, *prefixes = sys.argv[1:]
    ids = [id for id in sorted(os.listdir(src))
           if os.path.isfile(f"{src}/{id}/task.md")
           and (not prefixes or id.startswith(tuple(prefixes)))]
    drills = order([load(f"{src}/{id}", id) for id in ids])
    rev = os.environ.get("BUILD_REV", "unknown")
    date = os.environ.get("BUILD_DATE", "")
    deck = genanki.Deck(DECK_ID, ROOT, description=
        f"Built from cli-gym commit {rev}" + (f", {date}" if date else "") + ".")
    untested = set(ids_in(EVAL_ONLY))
    for pos, d in drills:
        deck.add_note(note(d, pos, rev, d["id"] in untested))
    retired = ids_in(RETIRED)
    retired = [id for id in retired if id and id not in ids
               and (not prefixes or id.startswith(tuple(prefixes)))]
    for pos, id in enumerate(retired, 900000):
        deck.add_note(retired_note(id, pos, rev))
    genanki.Package(deck).write_to_file(out)
    print(f"{len(drills)} drills and {len(retired)} retired notes, build {rev} -> {out}")

main()
