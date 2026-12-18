# Field test of the kaizen skill `benefits` on devvm's README: the record

Not reviewed by a person. Written by the session that ran the skill (Claude Fable 5.2, a sub-agent of the coordinating session), 2026-12-18, in the agent machine `werkstatt-dev`.

The skill: `plugins/kaizen/skills/benefits/SKILL.md`, text id `5bd82281`, with `references/benefits-full.md`, `benefits-briefs.md`, `load-indicators.md`, `words.md`, `ledger.md`; `scripts/version.py benefits 5bd82281` printed `kaizen 0.6.1-dev.5, commit 046e08d: benefits current`. The project: devvm at f9c3479 (`upstream/main`), branch `why-b`. Given with the task: the owner's yes to the full argumentation, a ceiling of $50 (stop and report at $38), everything on paper, no ranking, nothing pushed or posted.

Costs are estimates at list price from `scripts/usage.py` on each transcript (tokens per model), priced with Fable 5.2 at $8 in and $40 out per million tokens, Opus 5.5 at $4 and $20, cache reads at $0.20, cache writes assumed at 1.25 times the input price. Minutes are from the machine's clock.

## Per step

| Step | What was done | By | Minutes | Cost |
|---|---|---|---|---|
| Reading the skill and its five reference files; the version check | | session (Fable 5.2) | 2 | in the session's |
| 1 Frame | `frame.md`: the text, where it appears, what it does as a text, what moves to `docs/` | session | 2 | in the session's |
| 2 Inventory | `inventory.md`: 171 rows in 19 areas, variants per axis, 10 differences between text and code, history per area; ran `tests/run.sh unit` (661 passed, 0 skipped) | sub-agent, Opus 5.5 | 10 | $5.10 |
| 3 The why | `why.md`: 23 derived lines under the eight headings; thin (first-hand words for two details only) | session | 3 | in the session's |
| 4 Readers | `readers.md`: 12 readers, the profile of the one who lives in the before, readers per variant and area | session | 2 | in the session's |
| 5 Product statement | `product-statement.md`: six sentences with sources, six axes of variants, what devvm is not, seven differences to the current text and records; `variants.md` by a sub-agent from the code alone (15 axes) | session; variants: sub-agent, Opus 5.5 | 4; 2.5 | $1.13 (variants) |
| 6 The round | `to-person-1.md`: 12 numbered items (5 to confirm, 6 interview questions, the ledger); answered in `answer-1.md` by a stand-in for the owner; `why.md`, `readers.md` and `product-statement.md` updated | session | 4, then the wait | in the session's ($5.18 up to the hand-back) |

(Steps 7 to 13 are added below as they are done.)

## The interruption

At step 7 the run hit the account's usage limit (HTTP 429, "5-hour limit"): the walker sub-agent (Fable 5.2) stopped after about 7 500 output tokens ($1.73) without having written `spares.md`, and the session stopped with it, at about 12:57 UTC. The limit reset at 17:10 UTC. On the coordinator's word the run went on from there: no finished step was repeated; the walker was resumed with its unchanged brief (through a message to the same sub-agent, so that what it had read was not paid for twice). The skill says nothing about an interrupted run; because every step's output and brief were files in the research folder and were committed step by step, nothing was lost but the walker's unwritten work.
