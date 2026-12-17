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
