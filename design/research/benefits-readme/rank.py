"""Rank the merged statements by two raters' scores (step 6 of the skill benefits).

Usage: python3 -I rank.py statements.md ratings-a.md ratings-b.md > ranking.md

Rules, as the skill states them, with the session's decisions where it is silent:
- score per rater = compelling x relevance; rank by the lower of the two;
- left out: statements whose state is not "built", and every statement either rater doubts;
- duplicates: either rater's duplicate-of links group statements; exclusions are applied
  first (decision), then of each group the earliest remaining id stays;
- disputed (one rater at 6 or more, the other at 4 or less) goes into the body;
- the top 10 to 12 are the pressure points; a tie at the cut stays whole up to 15,
  else the tied group goes to the body.
"""
import re
import sys


def table(path):
    out = []
    for line in open(path, encoding="utf-8"):
        line = line.strip()
        if not line.startswith("| S"):
            continue
        line = line.replace("\\|", "\x00")
        out.append([c.strip().replace("\x00", "|") for c in line.strip("|").split("|")])
    return out


def num(s):
    m = re.search(r"\d", s)
    return int(m.group()) if m else 0


stm = {r[0]: r for r in table(sys.argv[1])}
rat = []
for p in sys.argv[2:4]:
    d = {}
    for r in table(p):
        d[r[0]] = dict(c=num(r[1]), r=num(r[2]), doubt=not r[3].lower().startswith("y"),
                       dup=re.findall(r"S\d{3}", r[4]) if len(r) > 4 else [],
                       note=r[5] if len(r) > 5 else "")
    rat.append(d)

missing = [i for i in stm if i not in rat[0] or i not in rat[1]]
rows = {}
for i, s in stm.items():
    if i in missing:
        continue
    a, b = rat[0][i], rat[1][i]
    sa, sb = a["c"] * a["r"], b["c"] * b["r"]
    rows[i] = dict(id=i, sa=sa, sb=sb, low=min(sa, sb), built=s[5].lower().startswith("built"),
                   doubt=a["doubt"] or b["doubt"], dups=set(a["dup"] + b["dup"]),
                   disputed=max(sa, sb) >= 6 and min(sa, sb) <= 4, s=s,
                   notes=[a["note"], b["note"]])

# duplicate groups (union-find over the links), among the rows that survive exclusion
alive = {i for i, r in rows.items() if r["built"] and not r["doubt"]}
parent = {i: i for i in rows}


def find(x):
    while parent[x] != x:
        parent[x] = parent[parent[x]]
        x = parent[x]
    return x


for i, r in rows.items():
    for d in r["dups"]:
        if d in rows:
            parent[find(i)] = find(d)
groups = {}
for i in alive:
    groups.setdefault(find(i), []).append(i)
dropped_dup = {}
for g in groups.values():
    g.sort()
    for i in g[1:]:
        dropped_dup[i] = g[0]

cands = sorted((r for i, r in rows.items() if i in alive and i not in dropped_dup
                and not r["disputed"]), key=lambda r: (-r["low"], r["id"]))
pp = []
if cands:
    cut_score = cands[11]["low"] if len(cands) > 11 else cands[-1]["low"]
    above = [r for r in cands if r["low"] > cut_score]
    tied = [r for r in cands if r["low"] == cut_score]
    if len(above) + len(tied) <= 15:
        pp = above + tied
    else:
        pp = above
body_tie = [r for r in cands if r not in pp and r["low"] == (pp[-1]["low"] if pp else -1)]


def line(r):
    s = r["s"]
    return (f"| {r['id']} | {s[2]} | {s[3]} | {r['sa']} | {r['sb']} | {r["low"]} | {s[6]} | "
            f"{s[4]} |")


print("# Ranking (step 6)\n")
print("Computed by `rank.py` from `statements.md`, `ratings-a.md`, `ratings-b.md`; "
      "not reviewed by a person.\n")
print(f"Statements: {len(stm)}; rated by both: {len(rows)}; missing a rating: "
      f"{', '.join(missing) or 'none'}. Not built: "
      f"{sum(1 for r in rows.values() if not r['built'])}; doubted by a rater: "
      f"{sum(1 for r in rows.values() if r['built'] and r['doubt'])}; left out as duplicates: "
      f"{len(dropped_dup)}; disputed: {sum(1 for i in alive if rows[i]['disputed'])}; "
      f"candidates: {len(cands)}.\n")
print("## Pressure points\n")
print("| id | stakeholder | desire | score A | score B | lower | scope | statement |")
print("|---|---|---|---|---|---|---|---|")
for r in pp:
    print(line(r))
print("\n## Next below the cut (body)\n")
print("| id | stakeholder | desire | score A | score B | lower | scope | statement |")
print("|---|---|---|---|---|---|---|---|")
for r in cands[len(pp):len(pp) + 15]:
    print(line(r))
print("\n## Disputed (body)\n")
print("| id | stakeholder | desire | score A | score B | lower | scope | statement |")
print("|---|---|---|---|---|---|---|---|")
for r in sorted((rows[i] for i in alive if rows[i]["disputed"]), key=lambda r: -max(r["sa"], r["sb"])):
    print(line(r))
print("\n## Doubted by a rater (left out), with the raters' notes\n")
print("| id | stakeholder | desire | score A | score B | notes |")
print("|---|---|---|---|---|---|")
for r in sorted((r for r in rows.values() if r["built"] and r["doubt"]), key=lambda r: -max(r["sa"], r["sb"])):
    print(f"| {r['id']} | {r['s'][2]} | {r['s'][3]} | {r['sa']} | {r['sb']} | "
          f"{' / '.join(n for n in r['notes'] if n)} |")
print("\n## Left out as duplicates\n")
print(", ".join(f"{i} (of {k})" for i, k in sorted(dropped_dup.items())) or "none")
