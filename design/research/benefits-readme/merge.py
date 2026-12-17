"""Merge two statement tables into one shuffled, numbered file and a key file.

Usage: merge.py A.md B.md OUT.md KEY.md SEED
Rows are markdown table rows whose first cell is not a header or separator.
Columns expected: item | stakeholder | desire | statement | state | scope | source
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
        if cells[0].lower() in ("#", "id", "no", "n"):
            continue
        if cells[0].isdigit():
            cells = cells[1:]
        if cells[0].lower() == "item" or len(cells) < 7:
            continue
        # a statement may contain a pipe; join the middle back together
        if len(cells) > 7:
            cells = cells[:3] + [" | ".join(cells[3:len(cells) - 3])] + cells[-3:]
        out.append(cells)
    return out


a, b, out, key, seed = sys.argv[1:6]
allrows = [("A", r) for r in rows(a)] + [("B", r) for r in rows(b)]
random.Random(int(seed)).shuffle(allrows)
with open(out, "w", encoding="utf-8") as f, open(key, "w", encoding="utf-8") as k:
    f.write("# Statements (step 5), merged and shuffled\n\n")
    f.write("Merged by the session from two blind writers' tables; ids in shuffled order. "
            "Not reviewed by a person.\n\n")
    f.write("| id | item | stakeholder | desire | statement | state | scope | source |\n")
    f.write("|---|---|---|---|---|---|---|---|\n")
    k.write("| id | writer |\n|---|---|\n")
    for n, (w, r) in enumerate(allrows, 1):
        sid = f"S{n:03d}"
        f.write("| " + " | ".join([sid] + r[:7]) + " |\n")
        k.write(f"| {sid} | {w} |\n")
print(len(rows(a)), len(rows(b)), len(allrows))
