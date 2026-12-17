"""Mix second-round statements with first-round anchors under fresh ids (step 7).

Usage: python3 -I mix.py statements-round-2.md statements.md OUT.md KEY.md SEED S054 S197 ...
The desire column is hidden for every row, so that anchors and new rows look alike.
"""
import random
import sys


def rows(path):
    out = []
    for line in open(path, encoding="utf-8"):
        line = line.strip()
        if not line.startswith("|") or set(line) <= set("|-: "):
            continue
        line = line.replace("\\|", "\x00")
        cells = [c.strip().replace("\x00", "\\|") for c in line.strip("|").split("|")]
        if cells[0].lower() in ("#", "id", "item"):
            continue
        out.append(cells)
    return out


new, first, out, key, seed = sys.argv[1:6]
anchors = set(sys.argv[6:])
mixed = []
for r in rows(new):
    if r[0].isdigit():
        r = r[1:]
    # item, stakeholder, desire, statement, state, scope, source
    mixed.append(("new", None, r[1], r[3], r[4], r[5], r[2]))
for r in rows(first):
    if r[0] in anchors:
        # id, item, stakeholder, desire, statement, state, scope, source
        mixed.append(("anchor", r[0], r[2], r[4], r[5], r[6], r[3]))
random.Random(int(seed)).shuffle(mixed)
with open(out, "w", encoding="utf-8") as f, open(key, "w", encoding="utf-8") as k:
    f.write("# Statements, second round (step 7), mixed\n\nNot reviewed by a person.\n\n")
    f.write("| id | stakeholder | statement | state | scope |\n|---|---|---|---|---|\n")
    k.write("| id | kind | first-round id | desire |\n|---|---|---|---|\n")
    for n, (kind, old, who, text, state, scope, desire) in enumerate(mixed, 1):
        rid = f"R{n:02d}"
        f.write(f"| {rid} | {who} | {text} | {state} | {scope} |\n")
        k.write(f"| {rid} | {kind} | {old or ''} | {desire} |\n")
print(len(mixed))
