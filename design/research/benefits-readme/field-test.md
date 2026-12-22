# Field test of the kaizen skill `benefits` on devvm's README: the record

## For people

The skill's full argumentation was run on devvm's README without the person, on 2026-12-18 and
2026-12-22, by a session of Claude Fable 5.2 with sub-agents. All thirteen steps were done, in
three stretches: the run stopped after the fact checks of step 11 because its estimated cost
(about $44) had passed the stopping point of $38 (ceiling $50), and reported; the coordinator
raised the ceiling to $65 (stop at $60), and the rework, the first reader and the hand-over
followed. The estimate at the end is about $50. Usage limits interrupted the run twice, for four
hours and for four days. Finding 2 below was written at the first stop and still holds: within the
first ceiling the run ended before the steps that serve the reader.

The five findings about the skill that matter most:

- **1** The cost cannot be measured as the skill asks. `usage.py` prints tokens, not dollars, names
  no prices, and in a run that is itself a sub-agent it finds the caller's session, not the run's
  own. The run stopped on an estimate with assumed prices, and the largest single cost (the
  inventory, about $8) came first, before any text existed.
- **2** Thirteen steps did not fit a $50 ceiling for a product of this size (a 6,600-line script,
  ten axes of variants): the steps that make the text better for its reader (rework, first reader)
  come last and were the ones cut. The skill has no order for what to drop.
- **3** The skill contradicts itself on purpose and motive: step 5 takes the product statement's
  purpose only from first-hand or relayed lines, the tone and the drafter's brief also allow
  `[record]` lines. Both fact checkers then reported the first screen's "It is for ..." and "Today
  that work runs ..." as unsourced, though the brief's first-screen order demands both sentences.
  Without the person a first screen cannot meet both rules.
- **4** "Variants" is not delimited. Step 11 wants them named once on the first screen, the
  fact-checker brief wants a reader who stops there to know "which variants exist"; the product
  statement had ten axes, the draft named one, and both checkers reported it.
- **5** The blind argument check works and is worth its cost: 22 of 35 arguments were doubted, all
  for a scope too wide, none for being false, each with a line of code. But step 8 comes after the
  walker's table and the session's wording, so the same scope errors were first written and then
  found; the walker's brief does not ask for the inventory's scopes that step 7 requires.

Further findings are in the table at the end.

## For agents

Not reviewed by a person. Written in the agent machine `werkstatt-dev`. Skill:
`plugins/kaizen/skills/benefits/SKILL.md` of the worktree `run-v2` of `/home/dev/skills`, text id
`5bd82281`; `version.py benefits 5bd82281` printed "kaizen 0.6.1-dev.5, commit 046e08d: benefits
current" (the skill says it is silent when all is well: it was not). Project: worktree
`/home/dev/devvm/.worktrees/why-a`, branch `why-a` from `upstream/main` at f9c3479.

### Conditions of the run

- The person could not be reached and left nothing; their yes to the full argumentation and the
  ceiling ($50, stop and report at $38) came with the task, as did "everything on paper" and "no
  ranking". No stand-in was invented and nobody answered for the person.
- Allowed: devvm's help and reading commands, `tests/run.sh unit`, help and manual pages of
  installed tools and their own documentation on the web. No machine or container was made.
- Read from the tracker with `werkstatt-read`: modama-rdm/devvm 1, 3, 8, 16, 17, 21, 23, 25, 28,
  30, 38 (copies in the session's scratch folder); 51 does not exist there. Not read: any
  `uellue-bot/*` item, modama-rdm/devvm#39.
- Times are UTC from `date`; a sub-agent's minutes are its own report. Costs are **estimates**:
  token counts from `usage.py` per sub-agent, priced at assumed rates for both models ($5 per
  million input tokens, $25 output, cache read $0.50, cache write $6.25); the rates were not looked
  up. The session's own share could not be measured and is put at $8.

### Per step

| Step | What was done | By whom | Minutes | Est. cost | Put to the person / came back |
|---|---|---|---|---|---|
| Start | Read the skill, `benefits-full.md`, `benefits-briefs.md`, `load-indicators.md`, `words.md`, `desires.md`, `ledger.md`; ran `version.py`; said the form (full) | session, Fable 5.2 | 12:43, 2 | in the session's share | The one-line proposal with its estimate was not sent: the yes and the ceiling were given. No estimate was made beforehand |
| 1 Frame | `frame.md`: the text, where it appears, what it does, the split into `docs/`, the constraint that devvm's messages name README sections | session | 2 | session | to confirm in step 6: not confirmed |
| 2 Inventory | `inventory.md`: 157 rows in 16 areas, 9 differences between text and code; unit tests run (661 passed) | sub-agent, Opus 5.5 | 7 | $8.19 | |
| 3 Why | `why.md`: every heading filled or "nothing found"; thin | session | 4 | session | |
| 4 Readers | `readers.md`: 13 readers; the profile of the reader who lives in the before, assumed | session | 2 | session | to confirm: not confirmed |
| 5 Product statement | `product-statement.md`, compared with `variants.md` (14 axes from the code alone) | session; variants: sub-agent, Fable 5.2 | 3; 2 | $1.78 | to confirm: not confirmed |
| 6 Round | Not held. The message that would have been sent is `round.md` (12 numbered items); the questions are on top of `handover.md` | session | 1 | session | 12 questions put on paper; nothing came back |
| 7 What it spares | `spares.md`, on paper: three ways without devvm and devvm's default, 16 question rows, 6 events devvm adds | sub-agent, Opus 5.5 | 6 | $3.82 | |
| 8 Arguments | `arguments.md`: 35 arguments (17 fixed, 11 spared, 3 variant, 4 area), pressure points; two blind checks; corrections | session; checkers: Opus 5.5 and Fable 5.2 | 2; 4 and 7 | $3.22 and $3.73, plus $2.86 for the Fable checker's first attempt, lost to the interruption | no ranking (the person's wish) |
| Interruption | A usage limit stopped the session and both checkers at 12:59. The Opus checker's file was complete (its final message was lost), the Fable checker had written nothing. Continued at 17:10 on the coordinator's word; only the Fable checker was started again, with the same brief | | 251 idle | | |
| 9 Outline | `outline.md`: 8 sections, 14 documents split off, coverage in both directions. Written while the checkers ran; unchanged by their findings | session | 3 | session | |
| 10 Draft | `README.md` anew (2,322 words, first screen 251), `docs/` corrected, `draft-notes.md`; then `draft-check.md` by the session (8 findings, 4 to correct) | sub-agent, Fable 5.2; session | 7; 4 | $4.03 | |
| 11 Fact checks | `fact-check-1.md` (22 findings, 4 questions), `fact-check-2.md` (21 findings, 4 questions); no wrong command or link. **The rework was not run** | sub-agents, Opus 5.5 and Fable 5.2 | 6 and 6 | $4.64 and $3.31 | |
| Stop | After the fact checks the estimate was about $44 (sub-agents $35.58, session about $8), above $38. No further sub-agent was started; a first hand-over and this record were written and committed (0d8c69e), and the run reported | session | 6 | session | |
| Continued | The coordinator raised the ceiling to $65, stop and report at $60, and told the run to finish | | | | |
| 11 Rework | `README.md` reworked with the findings of `draft-check.md` and both fact checks (2,856 words, first screen 259); `rework-notes.md` accounts for each finding; one correction in `docs/containers.md`; unit tests "All passed" | sub-agent, Fable 5.2, which wrote none of the checks | 5 | $2.30 | |
| Interruption | A usage limit stopped the run after the rework was committed (faf5bfa), from 2026-12-18 17:43 until 2026-12-22 13:00. No sub-agent was cut off. Continued on the coordinator's word, with Opus for the sub-agents still to start | | about 4 days idle | | |
| 12 First reader | `first-reader.md`: four answers from the first screen alone, all agreeing with the product statement and the why; 4 unknown terms on the first screen; on the first steps 8 events on paper, 6 caused by the text, 2 by devvm. The session mended five of the text's in `README.md` (two edits, quoting `install.sh:39-48` and `devvm:571-590`); the sixth (how to tell whether the workstation has KVM) has no source in devvm and went to the hand-over | sub-agent, Opus 5.5; corrections: session, Fable 5.2 | 2; 3 | $0.74 | |
| 13 Hand-over | `handover.md` rewritten for the finished state: the why and its open questions, the product statement, the readers, the first reader, then the text, the findings and what became of each, what was not checked, models and cost | session | 8 | session | 23 numbered questions for the person: 12 of the round, 11 about the product |

Working time about 75 minutes without the interruptions. Estimated cost at the end: sub-agents
$38.62, the session's share guessed at $11, about $50. Which blind output is whose: the files
numbered 1 are Opus 5.5's, those numbered 2 Fable 5.2's (the skill keeps this key out of what
sub-agents read; it is written here only after all of them ended).

### Where the skill was unclear or wrong, and what was decided

| # | Where | What | Decision in this run |
|---|---|---|---|
| 1 | `benefits-full.md`, cost | `usage.py` gives tokens, no dollars; no price source is named; a run that is a sub-agent cannot find its own transcript with it | assumed rates, said to be assumed; the session's share guessed |
| 2 | the whole | Cost against the ceiling: steps 2 to 8 took about $24 before a line of text; the estimate asked for at the start has no basis the skill gives (minutes and dollars "from the size of the code and the number of variants", without a rule) | no estimate made; stopped at $38 as told, with steps 11 (rework) to 12 undone |
| 3 | step 5 against the tone and the drafter brief | purpose from "first-hand or relayed lines" in step 5; "first-hand, relayed and record lines" in the tone and the briefs | the statement leaves the purpose out; the brief let the drafter use `[record]` lines; both fact checkers reported the result |
| 4 | step 11 against the fact-checker brief | "the variants are named once, in the sentence that says what the product is" against "a reader who stops there knows which variants exist"; which axes are "variants" is open | left to the person (hand-over) |
| 5 | step 7 against the walker brief | step 7 wants each row to name "the inventory row and its scope"; the brief asks only for a source and the variants, and does not give the walker the inventory. Step 7 also says "after the round", though without a person nothing waits for it | the walker ran beside the inventory, with `file:line`; the session added inventory rows in `arguments.md`. The scopes were then wrong in 22 arguments |
| 6 | step 3, the marker `[answered]` | "an issue ... of theirs with no agent's trailer" does not fit a tracker: issues have no trailers, and the owner's account posts agents' drafts (pull request bodies; an issue that starts "Verbatim from work on ...") | used `werkstatt-read`'s mark "an agent's draft" where it had one; a text that says it is pasted was filed as `[record]` |
| 7 | step 3, thin | The rule (first-hand words on the before, on what was wrong, and on whom it is for) was easy to apply and gave a clear "thin" | none needed |
| 8 | `words.md` | Its entry for "benefits argumentation, pressure point, product statement" still describes raters who keep what they "find compelling", which step 8 forbids | not used with the person (no person) |
| 9 | SKILL.md, first line | `version.py` is "silent when all is well"; it printed a line | passed on here |
| 10 | step 9 | Nothing says what to do when the product's own messages name sections of the text being split | the README keeps a section under each name; a question about the product |
| 11 | step 9 and the drafter brief | "moved and corrected, not written anew" for 14 documents is real work (headings, eleven links, five corrections) that the skill counts in no step; the session copied the sections, the drafter corrected them | recorded; both fact checkers confirmed that every old line is still there |
| 12 | Rules, the ledger | A new ledger must be announced and the person asked whether the repository is public: impossible without the person | no ledger started; the friction lines are these rows |
| 13 | Blind sub-agents | "Do not name ... a number for your output" while the session must give each a file name; "key files stay in the scratch folder" while "the record names each blind sub-agent's model" | files numbered 1 and 2 by the session; the key written into this record after the last sub-agent ended |
| 14 | step 8 | "The pressure points are the fixed arguments, then the spared events": with 17 fixed arguments, which of them the first screen carries is the session's choice; the skill gives no rule among fixed arguments | the two with first-hand words first, then the spared row with a goal undone |
| 15 | step 6, without the person | Clear and easy to follow: nothing asked, questions on top of the hand-over. The cost of it is that every later step works on an assumed reader and no purpose | followed |
| 16 | step 7, the result | The walker found six events devvm itself adds (above all: Enter at the first `setup` makes agent machines the default, and the next `create` refuses), and one question devvm does not settle (git hooks in the shared checkout). This part of the skill found the most that an owner would want to know | all in the hand-over as questions about the product |
| 17 | sub-agents and the rules | Two sub-agents changed lines with `sed -i` or an inline script although their rules asked for the Edit tool, and one fact checker saw a line of a file its brief excluded; each said so itself | recorded; results read |
| 19 | step 11, the rework | The findings ask for scopes, and each scope is a clause: the README grew from 2,322 to 2,856 words in the rework, the first screen from 251 to 259. The skill has no step that weighs a true clause against the length, and its brief forbids the fact checkers to judge it (their "true but irrelevant" lists are suggestions) | left to the person in the hand-over |
| 20 | step 12 | "Fable corrects it" does not say whether by a sub-agent or the session, nor whether a correction after the first reader is checked again | the session (Fable) made five small corrections from the code's messages; not checked again |
| 21 | step 12, the result | The first reader's four answers matched at once; its use was in the first steps: it found what the text left out because writer and checkers knew it (what `install.sh` and `setup` print, whether the workstation has KVM), for $0.74, the cheapest step of the run | recorded |
| 22 | a run in stretches | The files per step made both restarts easy: what was complete could be told from the files alone. The skill does not say so, but its "each step's output is a file" carried it | recorded |
| 18 | step 10, the session's check | Asked of a session that also wrote the arguments and the outline: it found tone and coverage, but the factual errors (the name from the folder, "clean" on Ubuntu 24.04) only the blind checkers found | recorded |

### What was put to the person and what came back

Nothing was put to the person during the run. On paper for them: `round.md` (12 items) and
`handover.md` (23 numbered questions: the 12, and 11 about the product). Nothing came back.

### Skill friction (the line the skill asks for, kept here instead of a ledger)

- 2026-12-22, benefits (full, without the person): passed its first cost limit after the fact
  checks and was finished only on a raised one; cost not measurable with `usage.py`; purpose and
  "variants" rules contradict between steps and briefs.
