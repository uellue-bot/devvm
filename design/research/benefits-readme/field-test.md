# Field test of the kaizen skill `benefits` on devvm's README

The record of one run of the skill's full argumentation, from the frame to the hand-over,
on 2026-12-18 in the agent machine `werkstatt-dev`, worktree
`/home/dev/devvm/.worktrees/why-c` (branch `why-c`, from `upstream/main` at f9c3479). Not
reviewed by a person.

## In short

- The skill: text id `5bd82281`; `version.py benefits 5bd82281` printed "kaizen
  0.6.1-dev.5, commit 046e08d: benefits current".
- The person (devvm's owner) could not be reached. Their notes of 2026-12-18
  (`owner-notes.md`) were the only first-hand source; nothing was asked, nobody answered
  for them. Their yes to the full argumentation and the ceiling (50 dollars, stop and
  report at 38) were given in the task; everything on paper; no ranking wished.
- The session ran on Claude Fable 5.2. Sub-agents: Claude Opus 5.5 and Claude Fable 5.2
  where the skill asks for two, Fable for the draft and its rework, Claude Sonnet 5.5 for
  the variants list and the first reader (the skill names no model for those).
- Result: `README.md` written anew, 2 770 words (`wc -w`; the old one 12 645), first
  screen 292 words by `wc -w` (about 270 without markup and the code block's comments);
  the reference moved to eight documents under `docs/`. `tests/run.sh private lint unit`
  on the result: "All passed" (unit files: 661 passed, 0 failed, 0 skipped; here the user
  is in the libvirt group, CI's lint-unit runner is not).
- The run was **interrupted once** by a usage limit, from about 12:58 to 17:10 UTC, while
  the drafter worked: that sub-agent had written nothing and was started again with the
  same brief; no other sub-agent was cut off and no step was repeated. The session's cache
  was lost with the wait, which shows in its cost.
- Cost: about **38 dollars** at list price, an estimate (table below). The run ends at the
  point where it was to stop and report; all thirteen steps are done.

## Per step

Minutes are the sub-agent's own run time, or the session's rough share. Cost: tokens from
`scripts/usage.py` on each transcript, at list price per million tokens (input, output,
cache read) of 8, 40, 0.20 for Fable 5.2, 4, 20, 0.20 for Opus 5.5 and 2, 10, 0.10 for
Sonnet 5.5 (the table cached 2026-11-03 in Claude Code's `claude-api` skill); cache writes
taken as 1.25 times the input price, which that table does not give: an assumption. The
session's cost is split over its steps by rough share.

| Step | What was done | By | Minutes | Cost |
|---|---|---|---|---|
| 0 | Skill, its four reference files and the version script read; the project looked over | session, Fable 5.2 | 2 | 0.8 |
| 1 Frame | `frame.md`, with the rules for all sub-agents (`briefs/00-rules.md`) | session | 1 | 0.4 |
| 2 Inventory | `inventory.md`: 201 rows in 20 areas, 10 differences between text and code | sub-agent, Opus 5.5 | 7 | 4.5 |
| 3 The why | `why.md`: 50 lines, 36 of them the owner's own words; **not thin**; 7 open questions. Read: the notes, the history's 121 messages, 8 issues and pull requests of upstream | session | 3 | 1.5 |
| 4 Readers | `readers.md`: 9 readers; the reader who lives in the before from the notes, what they know assumed | session | 1 | 0.4 |
| 5 Product statement | `product-statement.md`; the variants a second time, blind (`variants.md`); 8 differences to the current text listed; corrected once after step 11 | session; sub-agent, Sonnet 5.5 | 2; 2 | 0.9; 0.4 |
| 6 The round | Not held. `round.md`: the message the owner would have got, 10 numbered items; no interview (the why is not thin) | session | 1 | 0.3 |
| 7 What it spares | `spares.md`: the first task in five ways without devvm and two with it, on paper, 14 questions, 6 events devvm adds | sub-agent, Opus 5.5 | 8 | 2.5 |
| 8 Arguments | `arguments.md`: 39 rows; checked blind by two (`arguments-check-a.md`, `-b.md`), each doubting 12, 10 the same; `arguments-checked.md`: 14 corrected for scope, none dropped | session; Opus 5.5; Fable 5.2 | 3; 2; 3 | 1.5; 1.0; 2.1 |
| 9 Outline | `outline.md`, coverage both ways; the reference moved to `docs/` by the session, with 9 corrections | session | 4 | 1.8 |
| 10 Draft | `README.md` (2 472 words) and `draft-notes.md`; the first drafter was cut off by the usage limit; the session's check `draft-check.md` (6 findings) | sub-agent, Fable 5.2 (twice); session | 7; 2 | 3.9 + 1.1 lost; 1.5 |
| 11 Fact checks | `fact-check-a.md`, `-b.md`; `findings.md`: 28 merged, 25 applied by the rework, 3 answered by the session | Opus 5.5; Fable 5.2; rework Fable 5.2; session | 6; 7; 3; 3 | 3.0; 4.4; 1.6; 2.0 |
| 12 First reader | `first-reader.md`: the four answers match; 2 findings against the text corrected by the session, the rest for the hand-over | sub-agent, Sonnet 5.5; session | 1; 1 | 0.2; 0.7 |
| 13 Hand-over | `handover.md`, this record | session | 4 | 1.5 |
| | **Total** | 11 sub-agent runs (one lost) and the session | about 75 | **about 38** (sub-agents 24.8, session about 13.3) |

The session's 13 dollars are a third of the whole: it holds every report, the inventory
and the README in its context through thirteen steps, and paid for its context twice
because of the interruption.

## What was put to the person and what came back

Nothing was put to the person. The round (step 6) is `round.md`; the same questions, with
those the later steps added, are items 1 to 22 on top of `handover.md`. What "came back"
are the owner's notes alone, used as `[answered]` lines of `why.md`.

## The first reader's four answers (step 12)

- **What is this:** "a command that makes a separate VM (or container) for one git
  repository. A coding agent works inside it, and the machine shares my checkout and
  nothing else of my workstation."
- **For someone like you:** yes; the third paragraph "describes me almost exactly". Unsure
  whether their hardware can run VMs.
- **Without it:** run the agent as themselves and watch its steps, keys and files in
  reach; "I would not build the machine by hand."
- **Next:** go to "A first machine", because the line under the example says `devvm setup`
  comes first.

These agree with the product statement (P1, P2) and the why (W13, W33, W6). Findings
against the text, corrected by the session: "agent machine" was not explained on the first
screen (now: "one for an agent that works under an account of its own"); the first steps
did not say where the checkout is in the machine (now: `/workspaces/<folder>`). Unknown
terms left on the first screen: libvirt and Podman (names of the variants), "pinned
build". Findings about the product, in the hand-over: the agent-machine question whose
default contradicts the first screen's default (12), the pool folder (13), what
`setup-dev` installs by default, what membership in the group `libvirt` grants (22), no
word on how long `create` waits. The first reader counted about 13 extraneous events from
5 causes for the first steps, "heavy" by the soft scale: with the product's own events
(the agent-machine default) as the main cause.

## Where the skill was unclear or wrong, and what was decided

**The five that matter most**

- **K1 The thirteen steps do not fit a ceiling of 50 dollars on a product of this size.**
  A 6 600-line script and a 12 600-word README took about 38 dollars with every step run
  once, no ranking, no second draft and nothing run for real. The skill has the session
  estimate "from the size of the code and the number of variants" but gives no figure to
  start from, and nothing says which step may be thinned first. Most of the cost is
  context read again: the session's own (a third) and the two fact checkers'. Decided:
  Sonnet for the variants list and the first reader; one rework; the first reader's two
  text findings corrected by the session instead of a further sub-agent.
- **K2 "The why is thin" has no branch for notes left in advance.** The owner's notes
  were first-hand, written before the run, answering almost the short interview's own
  questions. The markers offer "an answer in this run, or a text they wrote themselves":
  the notes are neither exactly. Decided: `[answered]`, source named. The interview was
  skipped, as the test for "thin" allows; but the round's other parts (confirm the
  product statement, the frame, the readers) have no substitute without the person, so
  the three things "no later step overrules" stayed unconfirmed through all later steps.
  The skill should say that this is the expected state of a run without the person, and
  that the profile of the reader who lives in the before is then `[assumed]` where it
  says what they know: both fact checkers flagged the draft's "know git, a shell and ssh"
  as a for-whom sentence without a source, rightly.
- **K3 The walker's brief and step 7's done-criterion do not meet.** Step 7 is done "when
  every row names an inventory row"; the walker brief gives the walker no inventory and
  forbids the current text. The walker cited `file:line`; the session mapped the rows to
  the inventory in `arguments.md`. Also: the walker cannot know what the README already
  warns of, so it reported the writable git directory of a shared checkout as an
  undisclosed "goal undone", which the old README states at length. And the brief's "from
  that tool's own documentation, never from memory" was kept only mostly: two by-hand
  facts came from comments in devvm's code, which both fact checkers caught in the
  sentence "from the tools' own documentation".
- **K4 "The reference moves to documents of its own" has no step that does it, and the
  code may cite the README.** The frame says reference moves; the outline says where; the
  drafter brief says "do as the outline says"; nothing says who moves 12 000 words, how a
  moved text is corrected, or what to do when the program's messages and help cite README
  sections by name (devvm does, 20 times). Decided: the session moved the sections
  unchanged by line ranges, applied nine corrections, and the new README keeps a short
  section under each cited name. The move broke one relative link, which a fact checker
  found by chance: the fact-checker brief covers the README, not the moved documents.
- **K5 The first screen's rules pull against its length.** About 250 words must carry:
  what it is with the variants, for whom, what the reader does today, what the product
  takes off them with each mechanism, "by default" on each claim, and the example. Both
  fact checkers then asked for the other axes of variants there (agent machines, from a
  remote, unshared), since the product's own setup proposes one of them by default; the
  skill says the variants are "named once, in the sentence that says what the product
  is", which fits one axis. After the rework the screen is 292 words by `wc -w` and lost
  the pressure point "in and out" (F7) to the body. The skill should say how to count
  (markup, the example) and which axis the first screen names when there are several.

**Others**

- K6 `version.py` "is silent when all is well", says SKILL.md; it printed a line though
  all was well (the plugin is 0.6.1-dev.5, the machine's standing instructions 0.6.1-dev.3).
  Passed on here.
- K7 Steps 1 to 4 "may run side by side", step 7 comes "after the round". Without the
  person the round yields nothing, so the walker was started while steps 3 to 5 ran, to
  save time. The skill could allow this for a run without the person.
- K8 Step 8 names four sources of arguments, and the checkers found 8 or 9 of the 9
  counted rows to be duplicates of the fixed ones: with a why that is not thin, the
  spared events are the examples of the owner's reasons, not further arguments. The
  argument-checker brief's "duplicate-of" then reads as a fault; it is not one.
- K9 The argument checkers' and fact checkers' main yield was scope ("only by default",
  "for a VM only"): 14 of 39 arguments and about half of 28 findings. Two models did see
  different things: of the fact checks' findings 11 were made by both and 9 by one.
- K10 The drafter brief lists nine inputs; the drafter also needed the frame ("it does
  what the frame lists") and read it unasked. The brief has no slot for a corrections file
  after the argument check; the session added `arguments-checked.md`.
- K11 The outline's own heading broke the tone ("What it takes off you"): the session
  wrote it, the drafter kept it, the session's check found it. The tone's "you only in
  steps" should be said for headings too, or the outline step should carry the tone.
- K12 Step 13 asks for "the cost per step"; `usage.py` prints tokens, not dollars, and no
  price is in the plugin. The session's own transcript had to be found among those of
  other runs by hand. Step 11's "a sub-agent that did not write the draft's checks" is
  hard to read; taken as: the rework is a sub-agent's, since the session wrote the checks.
- K13 The ledger: the skill wants one line under "Skill friction" in the project's
  ledger and, if the file is new, an announcement first. devvm has no ledger and the
  person could not be told. Decided: no ledger file made; the line is here: "benefits,
  full argumentation, 2026-12-18: worked end to end without the person; did not fit: the
  cost against a 50 dollar ceiling, moving the reference, the first screen's length (see
  `design/research/benefits-readme/field-test.md`)."
- K14 `words.md` still describes the benefits argumentation as keeping "the arguments
  independent raters find compelling, relevant and true"; the skill now forbids rating
  what a person said mattered.
- K15 The session's own slip: the nine corrections of the moved documents were applied
  with an inline script (exact strings, each asserted to occur once), not with the Edit
  tool as the standing instructions ask.

## Leans and remarks

No leans were put to the person, so none was accepted. The person's remarks are the
notes: each became `[answered]` lines of `why.md` (W1 to W21, W24, W25, W30, W31, W33 to
W36, W39 to W42, W46 to W49), the fixed arguments F1 to F13, and two sentences of the
README's "What devvm takes off its user".

Written until 17:31 UTC.
