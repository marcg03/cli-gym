"""Build an Anki deck (.apkg) from the challenges folder: one note per drill.

    python3 gen.py CHALLENGES_DIR OUT.apkg [ID_PREFIX...]

The note GUID comes from the drill id only, so regenerating the deck and
importing it again updates existing notes and keeps their review history.
"""
import os, re, sys, zlib
import genanki, markdown

# Never change these: Anki matches the note type and decks by id.
MODEL_ID = 1733000000
ROOT = "cli-gym"

AREAS = {
    "Shell": "bash zsh redirect pipe expand quote flow script env job hist rl shell path echo",
    "Text": "grep sed awk head tail wc cut tr sort uniq paste comm seq tac cat diff sum",
    "Files": "ls cp mv rm mkdir ln touch truncate stat file du df find xargs tar gzip perm",
    "Search and data": "rg fd fzf ast-grep jq yq sqlite",
    "Git": "git",
    "Nix": "nix nixlang module flake overlay nixos facter direnv",
    "Secrets": "gpg age sops ssh-to-age pass openssl",
    "System": "user proc ps kill svc unit timer journal sd ulimit sysctl findmnt free vmstat top dmesg lsblk date sys",
    "Remote and sessions": "ssh rsync tmux",
    "Build": "gcc make",
    "Debug": "gdb strace ltrace valgrind perf",
    "Binaries": "readelf objdump nm ldd xxd hexdump od strings asm patchelf addr2line size objcopy cxxfilt ld",
    "Python": "py",
    "Automation": "timeout flock parallel hyperfine watch entr cron",
}
AREA = {tool: area for area, tools in AREAS.items() for tool in tools.split()}

# Until drills say it themselves (see DESIGN.md), guess "react" from the task text.
REACT = re.compile(r"\b(fails?|broken|but|should|stuck|refuses|ignores|crash|fix|find (out|why|which|who))\b", re.I)

CSS = """
.card { font-family: sans-serif; font-size: 17px; text-align: left; max-width: 46em; margin: auto; }
pre, code { font-family: monospace; }
pre { background: #f2f2f2; padding: 0.6em; overflow-x: auto; }
.nightMode pre { background: #2a2a2a; }
.title { font-weight: bold; margin-bottom: 0.6em; }
.tags { color: #888; font-size: 13px; }
.remember { border-left: 4px solid #4a8; padding-left: 0.6em; margin: 0.8em 0; }
.run { color: #888; font-size: 14px; }
"""

MODEL = genanki.Model(
    MODEL_ID, "cli-gym drill",
    fields=[{"name": n} for n in ["Id", "Title", "Task", "Answer", "Remember", "Run"]],
    templates=[{
        "name": "Drill",
        "qfmt": '<div class="title">{{Title}}</div>{{Task}}<div class="tags">{{Id}}</div>',
        "afmt": '{{FrontSide}}<hr id="answer">{{Answer}}'
                '<div class="remember">{{Remember}}</div><div class="run">{{Run}}</div>',
    }],
    css=CSS, sort_field_index=0)

def html(text):
    return markdown.markdown(text, extensions=["fenced_code"])

def tool_of(id):
    m = re.match(r"^(.*?)-\d{2,3}-", id)
    return m.group(1) if m else None

def deck_name(id):
    tool = tool_of(id)
    if tool is None:
        return f"{ROOT}::Challenges"
    return f"{ROOT}::{AREA.get(tool, 'Other')}::{tool}"

def title_of(path):
    m = re.search(r'title = "([^"]*)"', open(path).read())
    return m.group(1) if m else ""

def note(dir, id):
    task = open(f"{dir}/task.md").read()
    readme = open(f"{dir}/README.md").read()
    readme = re.sub(r"^# Answer:.*\n", "", readme)
    m = re.search(r"\n\*\*Remember:\*\* (.*)\s*$", readme, re.S)
    remember = m.group(1).strip() if m else ""
    answer = readme[:m.start()] if m else readme
    tool = tool_of(id) or "challenge"
    kind = "react" if REACT.search(task) else "remember"
    return genanki.Note(
        model=MODEL,
        fields=[id, title_of(f"{dir}/default.nix"), html(task), html(answer),
                html("**Remember:** " + remember) if remember else "",
                f"<code>nix run .#{id}</code>"],
        guid=genanki.guid_for(ROOT, id),
        tags=[tool, AREA.get(tool, "other").replace(" ", "_").lower(), kind])

def main():
    src, out, *prefixes = sys.argv[1:]
    decks = {}
    for id in sorted(os.listdir(src)):
        dir = f"{src}/{id}"
        if not os.path.isfile(f"{dir}/task.md") or (prefixes and not id.startswith(tuple(prefixes))):
            continue
        name = deck_name(id)
        if name not in decks:
            decks[name] = genanki.Deck((zlib.crc32(name.encode()) << 20) + 1, name)
        decks[name].add_note(note(dir, id))
    genanki.Package(list(decks.values())).write_to_file(out)
    print(f"{sum(len(d.notes) for d in decks.values())} notes in {len(decks)} decks -> {out}")

main()
