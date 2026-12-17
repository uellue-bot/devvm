# Field test of the kaizen skill `benefits` on devvm's README

Written by an agent (Claude Opus 5.5, the session) in the agent machine `werkstatt-dev`; not reviewed by a person.

## For people

What was tested: the skill `benefits` (text id `40fbe4cc`, kaizen 0.6.1-dev.5, worktree `benefits-scope` of uellue/skills) in its full argumentation on devvm's `README.md`, steps 1 to 6 (and 7 where called for), without a draft and without fact checks. The person was replaced by a stand-in, a fresh sub-agent marked `[stand-in]`. Results and findings: see "Summary" at the end.

## For agents

Setup: devvm worktree `/home/dev/devvm/.worktrees/readme-benefits-2`, branch `readme-benefits-2` from upstream main `4d217cf`. Not read: uellue-bot/devvm#56, modama-rdm/devvm#39, the branch `readme-benefits`, and the skill's worked example and research folder (the brief forbids them). Costs are estimates from the sub-agents' token counts at assumed list prices per million tokens: Opus $5 input / $25 output, Sonnet $3 / $15, Fable priced as Opus (its price was not looked up); token counts are totals, taken as 90 % input (much of it cached, which the estimate ignores) and 10 % output, so the estimate is on the high side. The session's own tokens are not counted by any tool; estimated separately.

Version check: `python3 scripts/version.py benefits 40fbe4cc` printed `kaizen 0.6.1-dev.5, commit a14ee3e: benefits current`, although the skill says it is silent when all is well (finding F1).

### Step 1, frame (15:03 to 15:04, about 2 minutes)

- Done by the session: `frame.md` with the text, where it appears, its readers, the length limit, what the current text does as a text, the form and the ceiling.
- Put to the person (`[stand-in]`, Sonnet, 45k tokens, about $0.15), in one message: **1** is the frame right; **2** ceiling $12, stop at $9; **3** other sources about who uses devvm and why.
- `[stand-in]` answered: **1** it could not read `frame.md` (its brief forbade `design/research/`, a mistake of the session's brief: the frame should be given in the message or in a file outside that folder); from the description: the limit "at most the old length" is weak, it wants it clearly shorter, with cut detail moved to "Developing devvm" or `design/`; add as readers the agents in agent machines and the Werkstatt setup; keep install, prerequisites, commands, and test and hook instructions. **2** agreed. **3** none known; ask about mails, chat or slides; else mark desires and fears as inferred.
- Unclear in the skill: step 1 lists no readers question, but step 4 derives them; the frame's "readers" are therefore a guess here and step 4 must revise them (F2). The skill asks "a length limit" but gives no default for a text that is far too long (its default, "at most the old text's length", is the case the stand-in rejected) (F3).

### Step 2, inventory (15:04 to 15:08, about 4 minutes)

- Done by one sub-agent (Opus) with `brief-inventory.md`; output `inventory.md`: 113 rows in 19 areas, 108 built, 3 specified, 1 proposal, 1 open question; the variants (backend libvirt default, Podman, Docker; six guests by short name or a URL; shared default or unshared; ordinary default or agent machine); six differences between text and code. 156k tokens, 34 tool calls, about $1.10.
- Deviations from the brief by the sub-agent: it read the tests by their function names only, not their bodies (the brief says "the tests (their bodies)"), and it left out README-only claims instead of listing them as "documented, not verified" (0 rows in that state; the `DOCKER-USER` rules for Rocky 10 hosts are among the left-out ones). Both weaken the fact base; the skill's brief does not say what to do when a 5,700-line script cannot be read in full within a reasonable budget (F4).
- The skill was clear here; the area table with weights came out as asked.

### Step 3, product statement (15:08 to 15:09, a few minutes)

- Done by the session: `product-statement.md`, one paragraph, each sentence with its source; a table of eight differences to the current text, the repository description, `devvm`'s header comment and the users table, each with the commit that explains it.
- Main difference: the current opening says "libvirt/KVM virtual machines"; since 05370d4 a machine can be a Podman or Docker container and devvm works without libvirt.
- Unclear in the skill: "one paragraph" for a product with four independent axes of variants (backend, guest, sharing, ordinary or agent machine) came out at about 340 words; the skill sets no length and says nothing about variants that combine (F5). It also asks "which is the default" per variant: here each axis has its own.
- Provenance: nearly every commit to the README, the code and the design files carries a `Co-Authored-By: Claude` trailer; the requirements were reconstructed by an agent. The skill's instruction to note this worked and changed step 4 (the users table counts as derived, not as the owner's list).

### Step 4, stakeholders and open questions (15:09 to 15:10)

- Done by the session: `stakeholders.md`, 16 readers, each with source and kind (owner, derived, stand-in); every variant and large area has a reader.
- Put to the person (`[stand-in]`, same sub-agent continued, +7k tokens), one round, with what was read:
  - **4** who reads the README today and who should. `[stand-in]`: mainly the owner and Werkstatt's agents; also colleagues at the institute; GitHub visitors third. "Your reader list is too fine-grained": group as developer (with or without an agent), the person directing agents, agents in agent machines, contributors.
  - **5** Ubuntu 22.04 host: README or requirements? `[stand-in]`: the requirements hold; the README's "supported" is a bug.
  - **6** containers and `--gpu` for other readers? `[stand-in]`: none known; GPU as "also works", not a main benefit.
  - **7** old users of the devvm in the data management system repository? `[stand-in]`: unknown; shorten the section, do not delete; the person's call.
  - **8** a desire cared about most? `[stand-in]`: safety of the host and other work ("I don't hesitate to try things"), then control, then time saving; wary of "simplicity".
- Unclear in the skill: it asks for a reader per variant and area, which gives a fine list (16 here); the stand-in found it too fine and grouped it into four. The skill does not say whether the writers and raters get the fine list or the groups (F6; decided: both, the groups as an "Answers" section of `stakeholders.md`). Question 8 (a desire the person cares about) is not one of step 4's questions in the skill; step 7 relies on it ("a desire the person cares about that scored low") but no step asks it (F7; decided: asked in step 4).

### Step 5, statements (15:10 to 15:16, about 6 minutes)

- Done by two blind writers with `brief-writer.md`, one Fable and one Opus (which wrote `statements-a.md` and which `statements-b.md` is in `key-writers.md`): 153 and 154 statements. Fable about 100k tokens, Opus about 96k tokens; together about $1.65.
- Merged by the session with `merge.py` (seed 20261217) into `statements.md`, S001 to S307, shuffled; the key was kept in the session's scratch folder until the ratings were in.
- Both writers wrote statements for items only specified or proposed (three each), marked; both skipped the limitations. Neither wrote for UP (users of the old devvm). One writer trimmed its own 170 to 153 by its own judgment of weakness, a pre-rating the skill does not ask for.
- Unclear in the skill: "Merge them into one wording" can mean one table or rewriting every statement into a common style so the raters cannot tell writers apart; rewriting 307 statements was judged too costly, so the merge is one table with the writers' own words (F8). The two writers' styles differ visibly ("A first visitor achieves …" against "The first visitor achieves …"), which lets a rater tell them apart.
- The writer brief names no product statement: writers get the inventory and stakeholders only, so the variants come in through each row's scope; that worked (every statement on a narrower scope names it).

### Step 6, ratings and pressure points (15:16 to 15:19, about 3 minutes; then the stand-in)

- Done by two blind raters with `brief-rater.md`, Opus (`ratings-a.md`, 117k tokens, about $0.80) and Fable (`ratings-b.md`, 120k tokens, about $0.85); ranked by the session with `rank.py` into `ranking.md`; `pressure-points.md` with the coverage of areas and variants.
- Result: 7 not built, 12 doubted, 110 duplicates, 45 disputed, 151 candidates; **3 pressure points** (S054, S125, S197: all 9 from both raters), then 14 tied at 6, which the skill's tie rule sends to the body (3 + 14 > 15).
- Findings on the method:
  - The score compelling × relevance takes only the values 0, 1, 2, 3, 4, 6, 9, so ties at the cut are the rule, not the exception; with two raters and "the lower of the two", 17 of 151 candidates sat at 6 or 9. The tie rule then leaves 3 pressure points where the skill wants 10 to 12 (F9).
  - "Disputed" (one rater at 6 or more, the other at 4 or less) is any 6 or 9 against any 4 or less, because 5 does not exist; 45 statements were disputed, among them the only statements for `devvm test` and for `--image`, each 9 from one rater and 4 from the other (F10).
  - Both raters doubted S090 (rated 9 and 9: "a machine of its own for Docker Compose"), because Docker inside holds only for VMs while the writer gave it the scope "all": the scope check by the raters worked as the skill intends.
  - "Of a duplicate group, the earliest id stays" is silent on whether exclusions come first; the session applied exclusions first (`rank.py`, docstring) (F11). About a third of all statements (110) were duplicates: two writers on the same inventory overlap heavily.
  - One rater appended part of its table with a shell heredoc and left a list of ids in the session's scratch folder, outside the worktree its brief allowed; harmless, but a breach of the brief.
- Put to the person (`[stand-in]`, continued, +3k tokens), one round with the product statement, the three pressure points, the tie, the disputed and the uncovered areas:
  - **9** is the product statement right? `[stand-in]`: mostly right, "too long and too dense for the first screen. It reads like a spec": keep the first two sentences, one on containers, one on agent machines; the guest list, the "is not" list and GPU in VMs further down. Check the "any devvm connection" claim in the code.
  - **10** three pressure points or the 17 with the tie? `[stand-in]`: the 17; "Three points are too few to shape a whole README"; S054 and S197 "are really one safety argument"; group them by desire in the text.
  - **11** a second round, for containers? `[stand-in]`: yes, containers ("the benefit is about reach: a host without libvirt and a GPU"); skip cp and guest images; snapshots optional.
- Checked by the session after answer 9: `devvm` line 1417 sets `-o ForwardAgent=no -o ForwardX11=no -o PermitLocalCommand=no` on every connection, but a site that sets `DEVVM_SSH_FORWARD_AGENT=1` lets `devvm ssh -A` forward the agent into an ordinary machine (inventory 8). S054's scope "all" therefore holds for agent machines and for sites without the opt-in; neither rater doubted it. A point for the fact checks of a draft.
- Findings: the skill says the product statement "is not rated; no later step contradicts it" and that the first screen says what the product is "consistent with" it, but not how long the statement may be; the stand-in read it as the first screen's text and found it too dense (F5, again). The person's "widen the cut" has no place in the skill's rules: the skill gives the cut as a rule, not as a choice the person makes; the session followed the person (17 pressure points: S054, S125, S197 and the 14 tied at 6) (F9).

### Step 7, second round for machines in containers (15:19 to 15:22)

- Target chosen by the person (`[stand-in]`, answer 11). One writer (Fable, `brief-writer-2.md`, 75k tokens, about $0.55): 11 statements, `statements-round-2.md`. Mixed by the session with `mix.py` (seed 1712) with 8 anchors (S054, S197, S144, S007, S049, S001, S016, S184) into `statements-mixed.md`; stakeholder labels normalised by the session, since the writer had written "Dev (developer …)" and the anchors "Dev", a tell. Two raters, Opus (75k tokens) and Fable (72k tokens), about $1.05 together. Result in `round-2.md`.
- Result: no new statement reaches the cut (best 4 from both; cut 6). Containers stay out of the pressure points and the record says so.
- Findings: the skill does not say how many writers a second round has (decided: one, Fable) (F12). Anchors moved by a whole step between rounds (S049 6 → 9, S144 6 → 2): the comparison "with the anchors' scores in the same round" is needed, as the skill says, and the first-round cut cannot be carried over unchanged; the skill does not say which threshold a new statement must reach in the second round (decided: the score of the anchors that were pressure points or tied at the cut, here 6) (F13). The writer brief asks "each for one stakeholder"; the second-round writer named two in four statements.

### Spend

| Step | Who | Tokens | Estimate |
|---|---|---|---|
| 1, 4, 6 | `[stand-in]`, Sonnet, three rounds | 54k | $0.25 |
| 2 | inventory, Opus | 156k | $1.10 |
| 5 | writers, Fable and Opus | 100k + 96k | $1.35 |
| 6 | raters, Opus and Fable | 117k + 120k | $1.65 |
| 7 | writer Fable; raters Opus and Fable | 75k + 75k + 72k | $1.60 |
| all | the session (Opus), not counted by any tool | about 120k context at the end, about 90 turns | $3 to $4 |
| **total** | | | **about $9 to $10** |

The sub-agents' share (about $5.9) was tracked after each step; the session's own share was not, and it is the largest single item. With it, the run reached the stop at $9 at about the end of step 7; no further step was started (F14).

### Not done

Steps 8 to 10 (draft, fact checks, hand-over), by the frame. The skill's rule "one line into the project's ledger under `## Skill friction`" was not followed: devvm has no ledger (`design/kaizen.md` does not exist), and a new file must be announced to the person first; the findings stand here instead.

## Summary

- **Product statement:** `product-statement.md`, unchanged by the stand-in's remarks (they concern the first screen of a draft, not the statement).
- **Pressure points:** under the skill's rules three (S054, S125, S197); with the person's wider cut 17 (the three and the 14 tied at 6), `pressure-points.md`. Containers: second round, nothing reached the cut, `round-2.md`.
- **Questions for the person** (put to the stand-in; a real person should answer them before a draft): **1** to **3** frame, ceiling, other sources; **4** who reads the README; **5** Ubuntu 22.04 host; **6** other users of containers and GPU; **7** the section "Upgrading …"; **8** which desire matters most; **9** the product statement; **10** the cut; **11** the second round.
- **Findings about the skill** (F1 to F14 above). The most important:
  - **F9/F10, the scoring:** compelling × relevance takes only seven values, so ties at the cut are the rule; with "the lower of two raters" and the tie rule, 3 pressure points came out where 10 to 12 are wanted, and "disputed" (≥ 6 against ≤ 4) caught 45 of 151 candidates, including the only statements on `devvm test` and `--image`. The person then overrode the cut, a choice the skill does not offer.
  - **F14, the ceiling:** the skill asks to compare the spend with the ceiling after each step, but the session's own tokens, the largest item, are not visible to it; tracking the sub-agents alone would have shown $5.9 against a real $9 to $10.
  - **F5, the product statement:** "one paragraph" with no length came out at 340 words for four independent axes of variants; the stand-in read it as first-screen text and found it "reads like a spec". The skill should say whether the statement is the first screen's text or its source, and give a length.
  - Also: F1 the version check prints a line when current; F4 the inventory brief does not scale to a 5,700-line script (test bodies and README-only claims were skipped); F6 fine readers against the person's groups; F7 no step asks the person's desire, though step 7 relies on it; F8 "merge into one wording" is ambiguous; F11 duplicates versus exclusions; F12 writers in a second round; F13 the threshold of the second round.
