# Field test of the kaizen skill `benefits` on devvm's README: the record

Not reviewed by a person. Written by the session that ran the skill (Claude Fable 5.2, a sub-agent of the coordinating session), 2026-12-18, in the agent machine `werkstatt-dev`.

**The run stopped after step 11's two fact checks, before the rework, because the estimated spend passed the agreed stop line ($38 of a $50 ceiling): about $44.** The README on this branch is the draft of step 10; the fact checkers' findings are not yet applied; step 12 (the first reader) and step 13 (the hand-over) were not done. What is left, and what it would cost, is under "State at the stop".

The skill: `plugins/kaizen/skills/benefits/SKILL.md`, text id `5bd82281`, with `references/benefits-full.md`, `benefits-briefs.md`, `load-indicators.md`, `words.md`, `ledger.md`; `scripts/version.py benefits 5bd82281` printed `kaizen 0.6.1-dev.5, commit 046e08d: benefits current`. The project: devvm at f9c3479 (`upstream/main`), branch `why-b`. Given with the task: the owner's yes to the full argumentation, a ceiling of $50 (stop and report at $38), everything on paper, no ranking, nothing pushed or posted.

Costs are estimates at list price from `scripts/usage.py` on each transcript (tokens per model), priced with Fable 5.2 at $8 in and $40 out per million tokens, Opus 5.5 at $4 and $20, cache reads at $0.20, cache writes assumed at 1.25 times the input price (the assumption carries about a third of the total). Minutes are from the machine's clock.

## Per step

| Step | What was done | By | Minutes | Cost |
|---|---|---|---|---|
| Reading the skill and its five reference files; the version check | | session (Fable 5.2) | 2 | session |
| 1 Frame | `frame.md`: the text, where it appears, what it does as a text, what moves to `docs/` | session | 2 | session |
| 2 Inventory | `inventory.md`: 171 rows in 19 areas, variants per axis, 10 differences between text and code, history per area; ran `tests/run.sh unit` (661 passed, 0 skipped) | sub-agent, Opus 5.5 | 10 | $5.10 |
| 3 The why | `why.md`: 23 derived lines under the eight headings; thin | session | 3 | session |
| 4 Readers | `readers.md`: 12 readers, the profile of the reader who lives in the before | session | 2 | session |
| 5 Product statement | `product-statement.md`: sentences with sources, six axes of variants, what devvm is not, seven differences to the current text; `variants.md` from the code alone (15 axes); two corrections from the comparison | session; variants: sub-agent, Opus 5.5 | 4; 2.5 | $1.13 |
| 6 The round | `to-person-1.md`: 12 items; `answer-1.md` by a stand-in for the owner; why, readers and statement updated | session | 4, then the wait | session |
| 7 What it spares | `spares.md`: the first task in three ways without devvm and with it (and with Podman), 12 rows of questions, 8 events devvm adds; on paper, the other tools from their own documentation pages | sub-agent, Fable 5.2 (interrupted once, resumed) | 6.5 after the resume | $5.28 |
| 8 Arguments | `arguments.md`: 31 arguments and 5 limits; two blind checks (`arguments-check-a.md` Opus 5.5, `arguments-check-b.md` Fable 5.2): each doubted 17 rows, 15 in common; 19 rows corrected, 2 limits added, 2 questions about the product | session; checkers: Opus 5.5 and Fable 5.2 | 6; 3.5 and 4.5 | $1.58 and $2.83 |
| 9 Outline | `outline.md`; the old README's reference sections moved to nine files under `docs/` by the session (by line ranges; two corrections, six links); `CLAUDE.md`'s two pointers | session | 6 | session |
| 10 Draft | `README.md` anew, 3856 words, 253 before the second heading; `draft-notes.md`; the session's check, `draft-check.md`, 7 findings | sub-agent, Fable 5.2; check: session | 4.5; 3 | $3.19 |
| 11 Fact checks | `fact-check-a.md` (Fable 5.2) and `fact-check-b.md` (Opus 5.5): 20 findings each, about 10 in common. **The rework was not done.** | sub-agents | 7 and 7.5 | $4.71 and $3.13 |
| 12 First reader | not done; the brief is written (`briefs/12-first-reader.md`) | | | |
| 13 Hand-over | not done; this record stands in for it | | | |
| The session itself, all steps | reading, writing the session's files, 12 briefs, waiting | Fable 5.2 | about 55 of work | $17.06 |
| **Total** | | | about 1 h 50 min of work on the clock, plus 4 h 13 min interrupted | **about $44.0** (sub-agents $26.95, session $17.06) |

## The interruption

At step 7 the run hit the account's usage limit (HTTP 429, "5-hour limit"): the walker stopped after about 7 500 output tokens without having written `spares.md`, and the session with it, at about 12:57 UTC. The limit reset at 17:10 UTC. On the coordinator's word the run went on: no finished step was repeated; the walker was resumed with its unchanged brief through a message to the same sub-agent, so that what it had read was not paid for twice. The skill says nothing about an interrupted run; because every step's output and brief were files, committed step by step, nothing was lost but the walker's unwritten work.

## What was put to the person and what came back

One message, `to-person-1.md`, 12 numbered items: five to confirm (product statement, frame, first reader, the alternatives to count against, other sources), six interview questions (the skill's, adapted), and the announcement of the ledger file. The person was away; a stand-in answered "from their recorded words" (`answer-1.md`). The answers are in `why.md` word for word as `[answered]` `[stand-in]` (A1 to A18). What they changed:

- **The first reader.** Derived from the requirements' table: a developer who runs services and Docker-based tests. Answered: "a colleague who works with agents … got uncomfortable after realizing what could happen, but is also not ready to become a containerization and virtualization expert. So the agent comes first, not services and Docker tests."
- **The main alternative.** The session offered three (libvirt by hand, a devcontainer, plain `docker run`). Answered: "One is missing, and it is the main one: nothing at all, i.e. the agent bare metal on the workstation"; plain `docker run` "not what I did".
- **The product statement.** "The facts are right … But it reads like a feature list and misses what it is for": an isolated environment for work on a repository with Claude, with the least fuss; missing were Claude (`setup-dev`), one command for three backends, the GPU, the life-cycle commands with readable names.
- **The ledger.** "No. The ledger in the repo started feeling out of place; the proper place is the issue tracker. Put the line there." No `design/kaizen.md` was made; the line is below, since this run posts nothing.
- **Left open by the answers:** when to share the checkout, when to push and fetch, when to take an agent machine ("ask me again if you need it"); the containers ("not complete yet"). The session sent no second message: the stand-in had no recorded words on these, and the README says of them only what each does.

## State at the stop

- `README.md` is the draft (commit 4b081ea), checked by the session (`draft-check.md`, D1 to D7) and by two fact checkers. **It still holds errors both checkers found**, among them: `devvm setup` asks all three questions before it stops at the folder, not after the first (and on the second run Enter again means yes to agent machines); `devvm reset` asks only when it found unpushed work or could not look; "If you skip this step, `devvm setup` stops and prints the same lines" holds for missing packages only; `create` asks a last "Make NAME with …?" that the steps omit; the first screen's `reset` is for virtual machines only; "the tools' own documentation does not name" claims more than `spares.md` (no source found in the pages read); "devvm not run as root" is imprecise (under `sudo` the folders are still served as the person); in a git worktree two folders are shared, not one.
- Found by one checker and not yet checked against the source by the session: the rest of `fact-check-a.md` (F6 to F10, F12, F14 to F17, F19, F20) and `fact-check-b.md` (F4, F6, F8 to F10, F14, F17 to F20).
- Not done: the rework by a sub-agent that wrote neither the draft nor its checks (the brief is the skill's "Rework of the draft"); the first reader (step 12); the hand-over file (step 13); the whole `tests/run.sh` before a hand-over (only `tests/run.sh unit` ran, in step 2, before any file changed; this run changed no code).
- To finish: the rework about $3 to $4, the first reader about $1.50, a correction after it about $1, the session's own part about $4: about $10, which would end near $54, above the ceiling.

### On top of a hand-over, when it is written

- The why: no longer thin, but through a stand-in; the owner confirms A1 to A18. Open: shared checkout or push and fetch or agent machine, when; the containers.
- The product statement after the round (`product-statement.md`), with seven differences to the old text; the repository's description on GitHub ("Manage VMs for development") and `CLAUDE.md`'s first line ("disposable libvirt/KVM development VMs") no longer fit.
- Questions about the product that the run raised: at a first `devvm setup`, Enter at "Make VMs agent machines by default? [Y/n]" answers yes and a plain `devvm create` then refuses (`devvm:472-475`, `4444-4448`), which the novice reader the owner names meets at the third question; setup checks the folder only after all questions; two users with the same repository and branch on one libvirt system connection get the same machine name, with no owner check before `stop` or `destroy` (`devvm:1070-1074`, `5237-5269`); the size limits are per user and the environment overrides them, while the requirements name a host owner who limits sizes; `destroy` leaves an ordinary machine's host key, and no command removes it; the help says `reset` asks, the code asks only when it lists work; the `--no-agent` hint lacks `--backend` on a computer set up for containers; devvm's messages name sections "in the README" that are now under `docs/`; no text says where to ask for help, and whether devvm is to be cited.
- The session judged none of these a vulnerability that stops the plan: each needs a person who already may use the same libvirt, or is a default that fails closed. The owner may judge the shared machine names differently.

## Where the skill was unclear or wrong, and what was decided

- **1 Cost and ceiling.** The skill asks for an estimate "from the size of the code and the number of variants" but gives no figures per step, and has the spend compared "after each step" from "the sub-agents' token counts". The session's own cost was 39% of the total and is not in that count; most of it is the context read again at each of about 20 wake-ups after a sub-agent, several after the cache had expired. `usage.py` prints tokens, not dollars, knows no prices, and found a sub-agent only by its transcript's path. The run passed the stop line during step 11 of 13. Decided: counted the session too, with prices from outside the plugin; stopped.
- **2 The fact checker's brief contradicts step 11 on the first screen.** The brief has the checker test that "a reader who stops there knows which variants exist"; step 11 says the variants are "named once, in the sentence that says what the product is" and that the screen stays short. Both checkers reported that the first screen does not name agent machines, unshared machines and the other systems, which the product statement leaves out of its sentence on purpose. The skill does not say which axes are "the variants" for that sentence.
- **3 Much is corrected late.** The argument checkers corrected 19 of 36 rows, nearly all in scope, and the fact checkers still found 20 points each in a draft written from checked arguments, half of them in the first steps (the order of `setup`'s questions, when `reset` asks). The first steps came from a walk on paper and from the inventory's one-line rows; nothing before the fact check compares their order with the code. A check of the first steps against the code, or a real run, before the draft would have been cheaper than finding them after.
- **4 "Reference moves to documents of its own" is not worked out.** The frame and the outline say that reference moves and is "corrected where the inventory found the old text wrong", not who moves it, how cross-references by section name are kept, or that the product's own messages may point to README sections (27 mentions in `devvm`). Decided: the session moved the sections by line ranges, kept every old title in a list in the README, corrected two sentences. The move is the largest change of the run (1259 lines) and no step checks it; the fact checkers were told to check only its links.
- **5 Texts of the plugin that disagree with the skill.** `words.md` still describes the benefits argumentation as keeping "the arguments independent raters find compelling, relevant and true", which the skill now forbids. `version.py` is said to be "silent when all is well" and printed a line. The skill's rule to write a friction line into the project's ledger met an owner who does not want the file and a run that may not post.
- **6** The skill names the model for the draft, the rework and the two pairs of checkers, not for the inventory, the variants, the walker and the first reader. Decided: inventory and variants Opus 5.5 (another model than the session, which writes the product statement), walker Fable 5.2, first reader Opus 5.5 (another than the drafter).
- **7** "Steps 1 to 4 … may run side by side; from step 5 on each needs the one before": step 5 does not need the inventory, and the round (step 6) can be written before the inventory is back, but then cannot carry the questions the inventory leaves. Decided: waited for the inventory; it added none.
- **8** The round: "keep a message to about fifteen lines" and step 6's one message with the statement, the frame, the readers, the open questions and six interview questions do not fit together; the skill lifts only "one question at a time". The message had 12 items in about 25 lines.
- **9** Whether a stand-in's answers end the thinness is not said. Decided: yes for this run, marked `[stand-in]` on every line and named on top of what a hand-over must confirm.
- **10** The inventory brief asks for no ids, while later steps must cite rows ("every row names an inventory row"). Decided: asked for `I1…`; likewise `S…` for the comparison and `P…` for the arguments.
- **11** Step 8 says an argument a checker doubts "is corrected against the code or left out", not where: the session kept the first table for the record and put the corrected list on top, telling the drafter to read only that. Two lists in one file are a risk; a second file would be cleaner.
- **12** The walker's brief produced what no other step did: the events devvm itself adds, above all the `setup` default that makes the next command fail. The skill sends them to the text and to the hand-over; a finding of that weight might also stop for the person before a README is written around it.
- **13** The session and two sub-agents each used `sed -i` or an inline script once for a small change (the pointer line of the moved documents; two wordings; line citations), against the standing instruction to edit with the Edit tool. Reported here; the results were read back or asserted.
- **14** What worked as written: the markers of the why; "thin unless first-hand words say …" as a test that could be applied; the variants listed a second time from the code alone (it corrected the guest row and the host row); the load indicators and their rule for a level; the argument checkers not rating how compelling a row is; the interview questions, which turned the reader and the purpose around.

## The friction line the skill asks for

The owner wants it in the issue tracker, not in a ledger file; this run posts nothing, so here it is, ready to be posted:

> 2026-12-18, benefits (full argumentation on the README, field test): stopped at step 11 of 13 at the cost stop line, since the skill's spend check leaves out the session's own cost; the fact checker's brief and step 11 disagree on which variants the first screen names; moving reference sections out of the README is not worked out (who moves, cross-references, the product's own pointers to README sections).

A debrief (`/kaizen:debrief`) is offered once, as the skill asks at the end of a full argumentation.
