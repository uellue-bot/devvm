# Field test of the kaizen skill `benefits` on devvm's README

The record of the run: per step what was done, by whom, how long, what it cost, where
the skill was unclear or wrong, what was put to the person and what came back. Written
by the session that ran the skill (Claude Fable 5.2) in the agent machine
`werkstatt-dev`, 2026-12-18. Not reviewed by a person.

The skill: `plugins/kaizen/skills/benefits/SKILL.md`, text id `56f5cec0`, with
`benefits-full.md`, `benefits-briefs.md`, `load-indicators.md` and `desires.md`.
The form: the full argumentation; the person's yes and the ceiling ($60, stop and
report at $45) were given with the task.

**Costs are estimates.** A sub-agent reports one token count at its end, without the
split into input, cached input and output, and after a compaction the count is that of
the shortened context, not of the whole run. The figures below take $15 per million
reported tokens, and more where a compaction is known; the session's own share is
guessed from the length of its context. The list prices of the models were not looked
up. Read every figure as "about", within a factor of two.

## Steps

| Step | What was done | By | Minutes | Cost (estimate) |
|---|---|---|---|---|
| 0 | Skill and four references read; the project surveyed (help, requirements, README's headings and first sections, history) | session (Fable 5.2) | 4 | $1.5 |
| 1 Frame | `frame.md` | session | 2 | $0.3 |
| 2 Inventory | `inventory.md`: 148 rows in 20 areas, 9 not built, 10 differences between text and code; `tests/run.sh unit`: 661 passed, 0 failed, 0 skipped | sub-agent, Opus 5.5 | 6.5 | $6 (82 190 tokens reported after a compaction) |
| 3 Product statement | `product-statement.md`; the second list of variants, `variants.md` (12 axes, 28 commands) | session; sub-agent, Fable 5.2, 2.5 minutes | 5 | $0.6 + $2.6 (175 596 tokens) |
| 4 The why | `why.md`: derived, thin; upstream issues and pull requests 8, 16, 17, 21, 23, 28, 30, 38 read with `werkstatt-read` | session | 4 | $0.6 |
| 5 Readers | `readers.md`: 13 readers, the profile of the reader who lives in the before | session | 2 | $0.3 |
| 6 One round | `to-person-1.md`: three things to confirm, five interview questions, one question on further sources | session | 2 | $0.3 |

Running total after step 6, before the answer: about $12 of $60.

## Where the skill was unclear or wrong

Numbered in the order met.

- **F1 The version check cannot be run under a brief that lists what may be run.**
  SKILL.md starts with `python3 ${CLAUDE_PLUGIN_ROOT}/scripts/version.py benefits
  56f5cec0`. This run's brief allows no such command and no reading under the plugin
  beyond five files. Decision: not run. The skill says "if it fails, carry on" but not
  what to do when it may not be run.
- **F2 `words.md` is named but was outside what could be read.** "Explain a term of
  this plugin the first time you use it with them, as `references/words.md` does."
  Decision: terms explained in the session's own words ("product statement", "the why
  is thin").
- **F3 "About fifteen lines, one step or question at a time" against "one round with
  the person, in one message".** Step 6 asks for the product statement, the frame, the
  readers, the open questions and up to five interview questions in one message. That
  does not fit fifteen lines, and it is nine items, not one. Decision: one message, as
  step 6 says, 20 lines of content, each item numbered; details left in the files it
  names.
- **F4 Who writes the product statement.** SKILL.md, "Blind": "the statement writers …
  are two sub-agents each, never the session". Step 3: "Product statement, by the
  session". Read as: "statement writers" are the writers of benefit statements of
  step 8, and the product statement is the session's. The same word for two things.
- **F5 "Unseen by the first" in step 3 has no first.** "A second sub-agent lists the
  variants … unseen by the first (the variants brief)": the first could be the session
  or the inventory's sub-agent. Decision: the variants sub-agent saw neither the
  inventory nor the session's list, and ran beside the inventory; the session wrote
  its own list from the help before reading either.
- **F6 The variants brief has nowhere to say "do not read the inventory".** Its angle
  brackets name "the current text, the documentation, the research folder"; the rule
  that keeps a sub-agent out of the research folder is in the introduction only.
  Decision: a rules file for all sub-agents, named first in every brief.
- **F7 The sentence "Another agent does the same task independently" was given to the
  variants sub-agent, though only one sub-agent has that brief.** The introduction
  asks for it where two do the same step; whether the session's own list counts is
  not said. It was given; it is not quite true.
- **F8 `[answered]` is defined twice.** Step 4: "the person's own words, quoted, with
  where they said it". The name, and step 6 ("write the answers … as `[answered]`"),
  suggest an answer to this run's questions. In devvm most of the owner's words reach
  the repository as quotes inside texts an agent wrote (`design/requirements.md`,
  "reconstructed", with `[owner, DATE]` and `[S]` for a session nobody else can read).
  Decision: `[answered]` only for first-hand words (an answer in this run, a text the
  reading helper marks as the principal's, a commit message of the owner's without an
  agent's trailer); `[record, quoting the owner]` for a quote relayed by an agent's
  text. This made the why thin where a looser reading would not have: Push would have
  had a line.
- **F9 The thin test is easy to meet by one line and says nothing of its weight.** The
  only `[answered]` lines found are one commit message of 2026-11-02 ("More to be done
  with VM in VM where Claude can go ham!"). It is a Pull, so by the rule the why is
  thin (Push and For whom have none); had it been filed under Push, it would not be.
  The filing decides the outcome, and the headings overlap.
- **F10 Step 4 names `design/requirements.md`, section 1, as the demand section.**
  devvm's has "Demand" as its first heading, unnumbered, and it was written by an
  agent from the README. The skill covers this in SKILL.md ("a record without the
  person's marked decisions … is material to verify") but step 4 lists the file first,
  without that caveat.
- **F11 The order of steps 2 to 5 is not the order of dependence.** The why (4) and
  the readers (5) need only the records, not the inventory; they were written while
  the inventory ran, which saved about six minutes. The product statement (3) needs
  the inventory only for sources. The skill numbers them as a sequence and does not
  say what may run side by side.
- **F12 The ledger.** "One line into the project's ledger under `## Skill friction` …
  If the file is new, announce it first (playbook, Rules)." devvm has no ledger; the
  playbook and `ledger.md` were outside what could be read, so neither its place nor
  its form is known. Decision: announced in the message to the person; no file made;
  the line is proposed in the hand-over.
- **F13 Nothing says how to estimate the cost per step.** "After each step, compare
  the spend with the ceiling": a sub-agent's token count is one number, and falls
  after a compaction (the inventory read 6 595 lines of code and reported 82 190
  tokens). The figures above rest on a guess.
- **F14 Most of the record's reasons point to a tracker this run may not read.** 14 of
  20 areas in the inventory cite `uellue-bot/devvm` issues. This is the brief's limit,
  not the skill's; the skill's order of sources ("for each large change its issue,
  pull request and specification") assumes they can be read, and does not say what a
  derived why is worth without them.

## Observations that are not about the skill

- The inventory sub-agent reported at its end that a compaction hook asked it for
  `werkstatt-loaded`, and that "the auto memory now also has
  `christmas-benefits-mission.md`". It says it wrote only `inventory.md`. Not followed
  up here; for the principal to look at.

## What was put to the person, and what came back

### Round 1 (step 6)

Put: `to-person-1.md` (items 1 to 9).

Came back: (to be filled in)
