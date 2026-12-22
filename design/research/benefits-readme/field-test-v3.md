# Field test of the benefits skill, third version, on devvm's README (partial run)

By the session (Claude Opus 5.5), 2026-12-22, on branch `why-d` of devvm (code of
`upstream/main` f9c3479). Not reviewed by a person. The skill:
`plugins/kaizen/skills/benefits/SKILL.md` with `references/benefits-full.md` and
`references/benefits-briefs.md` of the worktree `run-v3` of uellue/skills. Steps 4 and 9 to
13 redone; steps 1 to 3, 5, 7, 8 reused from the earlier run of the second version for the
same commit, as the third version's cost rule allows. Ceiling 20 dollars, stop at 15.

## Per step

Cost: an estimate at list price per million tokens (input, output, cache read) of 8, 40,
0.20 for Fable 5.2, 4, 20, 0.20 for Opus 5.5 and 2, 10, 0.10 for Sonnet 5.5, as the earlier
run's record took them; from each sub-agent's reported token count and number of tool
calls, with the share of cache reads assumed, not measured. The session's own share is a
rough estimate.

| Step | What was done | By | Tokens | Cost |
|---|---|---|---|---|
| 0 | Skill and its two reference files and `load-indicators.md` read; the reused files read | session, Opus 5.5 | | 0.6 |
| 4 Readers | `readers-v3.md`: R1 by the new rule, R0, readers per variant and area | session | | 0.3 |
| 9 Outline | `outline-v3.md`: eight sections, coverage both ways, cited section names kept findable | session | | 0.4 |
| 10 Draft | `README.md` (3074 words, first screen 300), `draft-notes-v3.md`; the session's check `draft-check-v3.md` (5 findings) | Fable 5.2; session | 151k | 3.0; 0.3 |
| 11 Fact checks | `fact-check-v3-a.md` (17 findings), `fact-check-v3-b.md` (21); merged to 33 rows in `briefs-v3/11-rework.md` | Opus 5.5; Sonnet 5.5; session | 193k; 171k | 2.0; 1.0; 0.4 |
| 11 Rework | README 3489 words, first screen 271; 29 rows applied, 4 left by decision | Fable 5.2 | 116k | 3.0 |
| 12 First reader | `first-reader-v3.md`: four answers match; 13 events, 10 of them mendable in the text | Opus 5.5 | 51k | 0.4 |
| 12 Correction | Seven points of the first screen and first steps; README 3632 words, first screen 274 | Fable 5.2 | 67k | 1.0 |
| 13 Hand-over | `handover-v3.md`, this record | session | | 0.5 |
| | **Total** | 6 sub-agent runs and the session | | **about 13** (sub-agents 10.4, session about 2.5) |

## The result

- **The reader by the new rule:** someone who runs Claude Code on their own Linux
  workstation and has become uneasy, knowing a shell, `sudo`, git and Claude Code as a
  user, and nothing of virtual machines, containers or the tools that make them.
- **The first reader's answers:** what it is: one command for a separate machine, a VM or
  a container, where Claude Code works on the checkout without reaching the rest; for
  them: yes, the second paragraph "describes me almost word for word", unsure about the
  workstation's size; without it: keep running `claude` on the workstation and watch it,
  ask IT for a VM, or spend days learning; next: the installation link. All four match
  the product statement and the why.
- **Comparison with the alternatives:** in the reader's terms; no command, option or file
  of the other tools; one devvm-side term ("user and group id") the reader lacks.
- **First screen:** 274 words, above the brief's "about 250".

## Where the third version was unclear or wrong, and what the session decided

- **S1 The new reader rule conflicts with a first-hand reader.** Step 4 gives the reader
  "nothing of the tools the product replaces or drives". devvm drives Claude Code
  (`setup-dev` installs it), but the owner's reader "works with agents" (W33). Decided:
  first-hand words hold over the rule; the reader knows Claude Code as a user. The rule
  should say that a reader's first-hand description wins.
- **S2 Reuse across a changed reader.** The cost rule lets "a comparison" (`spares.md`)
  be reused, but step 7 counts against step 4's reader, which the new rule changed: the
  earlier count's profile knew ssh keys, `apt` and "VMs and containers as ideas". Decided:
  reuse as briefed and mark the counts a lower bound for the new reader
  (`readers-v3.md`). The rule should say that a comparison is reused only if the reader it
  counted against is unchanged, or else re-counted.
- **S3 The first screen's word limit does not hold** with the brief's other demands. The
  variants named and glossed in one sentence, R1's terms explained in place, and the
  fact checkers' scopes ("by default") grew it: 300, 271, 274. The rework brief says "keep
  within", the first reader asks for more (is a container as separate?). Decided: accept
  about 270. Either the limit or the demands should give.
- **S4 The drafter brief sends the drafter to "the current text"** as a source of examples.
  When the current text is an earlier run's output, that anchors the new text on it.
  Decided: forbid the old README, use the moved documents under `docs/` for examples.
- **S5 SKILL.md and step 12 differ** on the first reader: the skill's summary says "a first
  reader who sees only the first screen"; step 12 and the brief have it read on to the
  first steps. Followed step 12.
- **S6 The first steps depend on the host** (Podman or Docker installed changes what
  `setup` does), which both fact checkers and the first reader hit. The walker brief
  counts one host; the outline rule has no line for "first steps differ by what is
  installed". Decided: one sentence in step 1 of the README.
- **S7 Step 12 says Fable corrects every difference**; this run limited corrections to the
  first screen and first steps by its brief, and listed the rest. Worked well; the skill
  could say so, since text beyond the first steps (the barrier's terms) was where the
  reader would have stopped.
- **S8 No line on the project's ledger** (`## Skill friction`) was written: a partial run,
  and the brief named no ledger. Not a finding against the skill.

## Process notes (not about the skill)

- The session's rules file for all sub-agents forbade `fact-check-*.md` (the earlier run's
  files), which also caught this run's; the rework writer therefore worked from the
  merged table alone. A session error: name the earlier files exactly.
- The harness refused a file named `findings-v3.md` ("Subagents should return findings
  as text"); the merged findings were put into the rework's brief instead.
- `draft-notes-v3.md` replaces the brief's list of left-out facts of the old text, which
  the drafter was not to read.
