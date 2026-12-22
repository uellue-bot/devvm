# Field test of the kaizen skill `benefits` on devvm's README (2026-12-22)

Written by an agent (Claude Opus 5.5, the session the skill speaks to) in the agent machine `werkstatt-dev`; not reviewed by a person. The skill: kaizen 0.6.1-dev.6, commit 46224e6 (`version.py benefits d5f88731`: "benefits current"). The project: modama-rdm/devvm at f9c3479, branch `why-e`. The owner was away; their notes (`owner-notes.md`) stood in for the round. Everything was on paper: no machine or container was made.

## Result in short

- The full argumentation ran through all thirteen steps in about 50 minutes for about $28 at list price (ceiling $65, stop at $50).
- The why was not thin: the owner's notes cover the before, what was wrong, the reader and the point.
- README: 12,645 words became 4,254, with a first screen of 314 words; the old reference part moved to `docs/reference.md`.
- Two first readers gave four answers that matched the product statement and the why. The first did not understand 20 sentences, the second 24 (after the rework, in a longer text and a wider "first screen"; see finding 3).
- Most important for the owner: on a first `devvm setup`, Enter makes agent machines the default, and the README's main reader meets that at step 3 (`handover.md`, item 5).

## Per step

Prices: Opus 5.5 $4/$20 per MTok (cache read $0.20, write $5), Sonnet 5.5 $2/$10 ($0.10, $2.50), Fable 5.2 $8/$40 ($0.20, $10), from the claude-api skill bundled with Claude Code 2.1.345; tokens counted once per message id from the transcripts. Estimates, not invoices.

| Step | What was done | By (model) | Minutes | Est. cost |
|---|---|---|---|---|
| 1 Frame | `frame.md`; README cited by devvm's messages noted | session (Opus) | 3 | in session |
| 2 Inventory | 155 rows, 19 areas; `tests/run.sh unit`: 661 passed, 0 skipped (as `dev` in the groups libvirt and docker; CI's runner is in neither) | sub-agent (Opus) | 7.1 | $4.22 |
| 3 The why | owner's notes filed as `[answered]`; `werkstatt-read` of modama-rdm/devvm #1, #8, #16, #17, #21, #23, #28, #30, #38; requirements' quotes as `[relayed]`; not thin | session | 5 | in session |
| 4 Readers | the main reader from the owner's words; per variant and area | session | 2 | in session |
| 5 Product statement | statement by the session; variants list from the code alone; lists agreed | session; sub-agent (Opus) | 3; 2.0 | in session; $1.22 |
| 6 Round with the person | replaced by the notes; open questions on top of `handover.md` | session | 1 | in session |
| 7 What it spares | 4 ways without devvm and 2 with it, counted on paper: without, all heavy; with devvm, moderate | sub-agent (Opus) | 5.8 | $1.53 |
| 8 Arguments | 27 rows (10 fixed, 9 counted, 8 derived); two blind checkers: 8 and 6 doubts, 10 rows corrected | session; checkers (Opus, Sonnet) | 4; 1.5, 1.0 | in session; $0.71, $0.34 |
| 9 Outline | sections, coverage both ways; old README from "Prerequisites" moved to `docs/reference.md` with 3 corrections | session | 4 | in session |
| 10 Draft | written anew, 3,519 words; session's check: 3 text findings, 1 product finding | drafter (Fable); session | 4.7; 3 | $3.22 |
| 11 Fact checks, rework | two blind checkers, 19 and 20 findings, 12 shared; 24 applied after checking one-sided ones against the code | checkers (Opus, Sonnet); rework (Fable) | 7.4, 7.0; 2.6 | $2.57, $1.52; $1.67 |
| 12 First reader | reader 1: answers matched, 20 sentences not understood; correction; reader 2: answers matched, 24 sentences | Opus; Fable; Opus | 1.6; 3.2; 2.1 | $0.37; $1.69; $0.44 |
| 13 Hand-over | `handover.md`, this record | session | 5 | in session |
| Session overall | briefs, checks, commits, files | Opus | about 50 wall-clock | about $8 |

Sub-agents: $21.5; session: about $8 (about 27 % of the whole, against the skill's "about four tenths").

## Where the skill was unclear or wrong, and what was decided

1. **The product statement has no checker, and its error reached the first screen.** Step 5 says it "is not rated". The session's statement said that "other people's services" stay out of reach, but the network is not restricted (`defaults.env` 43). The argument checkers doubted the same claim in A1, but the statement was not corrected until the session's check of the draft, and both fact checkers still found it in the draft. Decision: corrected the statement in step 10. Proposal: give the product statement to the argument checkers as row 0.
2. **The walker misread a product default, and nothing in the skill checks its "events the product adds" against the code.** It read setup's agent-machine question as `[y/N]`, so the "default N fits". On a first run it is `[Y/n]` (`devvm` 474-475), so the main reader's first `create` stops. The drafter found it in the code; the session and both fact checkers confirmed it. Proposal: the session checks each "event the product adds" and each default the walker names against the code before step 8.
3. **The first reader's step has no measure of whether the corrections worked, and the text grows.** Step 12 ends with "the corrections are listed". The brief for this run asked for a count before and after, so the session ran a second fresh reader, at $0.44. The count went from 20 to 24 sentences as the text grew from 3,870 to 4,254 words. Each finding asks for a scope, and each first-reader question asks for an explanation; only the first screen has a length limit. The comparison is weak: the second reader's brief said "before the second `## ` line", which took the comparison table into its "first screen". That wording was the session's error; the skill says "before the second heading", and with `# title` that is the first `##`. Proposals: name the first screen by its end heading in the brief; give the body a length budget that the rework keeps; and when a later reader count matters, rerun the same reader brief.
4. **A run without the person: the order of steps 3 and 6, and the ledger.**
   - Step 3 says to derive the why first; step 6 files notes the person left as `[answered]`. With notes present, the session filed them in step 3. The skill could say so in step 3.
   - The skill's last rule asks for a line in the project's ledger. Starting the ledger needs the person's answer whether the repository is public (ledger template), so no ledger was created. The line is below.
5. **The cost estimate and the session's share.** For a 6,600-line tool with a 12,600-word README, the skill's example says $40 to $50. This run cost about $28, with a second first reader added, and the session's share was about 27 %. The range is good within the stated factor of two. The drafts were cheaper than expected: Fable's three passes cost $6.58.
6. **Moving reference material that the code cites.** devvm's messages cite README sections by name (about 25 places, one test). The skill allows "changed with the move or listed in the hand-over". The session listed them (`handover.md`, item 6), because changing code is beyond a text's run.
7. **"Key files stay in the scratch folder, outside what a sub-agent reads"** conflicts with the briefs, which must name the why, the inventory and the arguments for the drafter and the checkers. Decision: each brief names its files, and no other file of the scratch folder may be read. The skill could say that key files means the session's own notes and earlier runs.
8. **"Keep a message to about fifteen lines, one question at a time"**: not applicable without the person.
9. **The tone section is pasted into three briefs.** The session cut it out of SKILL.md with `sed`. A file of its own would be simpler to paste.

## Deviations of this run from its own rules

- The session prepended the derived-by line to `inventory.md` and `variants.md` with `cat`, and appended to two scratch files with heredocs. The standing rule is to edit with the Edit tool.
- One drafter pass used an inline Python replacement once, as it reported itself.
- The harness refused a scratch file named for the merged findings ("Subagents should return findings as text"), so the findings went into the rework brief instead.
- The harness moved the session's working directory to a worktree of /home/dev/skills mid-run. Nothing was read there; all paths stayed absolute.

## Skill friction (the line the skill asks for in the ledger)

- 2026-12-22, benefits: the product statement has no checker and a walker's misread default went unchecked; a first-reader correction has no "after" measure and grows the text; without the person the ledger cannot be started.
