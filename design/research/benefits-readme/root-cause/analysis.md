## Summary (the requested final message)

**`analysis.md` was NOT written**: the Write tool refused it ("Subagents should return findings as text, not write report files"), and I did not work around that with a shell write. The full analysis is below the line; save it to `/tmp/claude-20335/-opt-werkstatt-claude-home/bcc1711c-7d22-4638-8884-a5866c7b05ed/scratchpad/rca/analysis.md` yourself. No repository file was changed.

- **Failure mode ("the part for the whole"):** a process that selects the strongest material and builds the text from it describes the product's most persuasive part as if it were the product, because nothing fixes from current sources what the whole is and for which part each claim holds. Every sentence is true; the text is not.
- **Root cause:** the skill has a funnel for arguments and no fixed part for what the product is. It takes the product's shape from the old text and the stakeholder record (both older than the container backends: README opening last changed 2026-11-04, backends landed 2026-12-15), ranks sources nowhere except in the fact check, and carries a state per claim but no scope. The 14 pressure points were all libvirt arguments (4 literally "a real machine, not a container"); the best container statement scored 2 and 2, with rater notes "Rare: host without KVM", "containers are the side path", exactly as the rater brief asks.
- **Changes, in order of weight:**
  - **1** A new step, the **product statement**: one paragraph from code, help and tests (not from the current text) on what the product is and its variants; differences to the old text listed; confirmed by the person; not rated; the drafts open consistent with it.
  - **2** **Scope per inventory row and pressure point** ("all / libvirt only / ..."), a rule that fires when no pressure point holds for a named variant, and a scope question for the fact checkers.
  - **3** **An order of authority for sources, and the current text as a source only** (both of the owner's inputs): code, observed behaviour and passing tests decide; the old text gives facts to verify and duties to keep, not the opening, the order or the product's description.
  - **4** (smaller) Stakeholders reconciled with the variants; relevance rated for the reader in the scenario.
- **Stand-ins:** not their failure; nothing they were shown said "three backends". A present owner would have caught it, but only at the draft, after about $7 of $17.
- **Not verified:** no eval or check was run; costs are estimates; inventory row counts come from a script that parsed 201 of 217 rows.

---

# Why the `benefits` skill misrepresented devvm, and what to change

Written by a sub-agent on 2026-12-17 in the agent machine `werkstatt-dev`. Read only. Not reviewed by a person.

Paths are relative to `/home/dev/devvm/.worktrees/readme-benefits/design/research/benefits-readme/` unless given in full; SKILL is `/home/dev/skills/.worktrees/benefits/plugins/kaizen/skills/benefits/SKILL.md`, BRIEFS is `/home/dev/skills/.worktrees/benefits/plugins/kaizen/references/benefits-briefs.md`.

## 1. The trace

| Step | Containers present? | What happened, by which rule |
|---|---|---|
| Sources | As a feature: `design/requirements.md` F16 (lines 168-183), README section "Machines in containers" (line 603 at 4d217cf). Not in the product's description: the README's first ten lines last changed 2026-11-04 (`git log -L1,10:README.md`: d2c34a5); the backends landed 2026-12-15 (05370d4, #30). The users table of `requirements.md` (lines 24-33) has no container user; its "Demand" (lines 17-20) defines devvm against containers. | The product's own description was stale in three places. Nothing in the skill looks for that. |
| 1 Frame (`frame.md`) | One heading of sixteen; the word "containers" in the list of duties. | SKILL line 51 asks for the text, readers, place, public or not, and what the old text does. Not what the product is. The Werkstatt drafter brief had it ("Everything it does as a README (what Werkstatt is, installation, ...", worked example `brief-readme.md`); the generalisation kept "installing, first steps, options, configuration, updating, licence, contact" and dropped "what the product is". |
| 2 Inventory (`inventory.md`) | Section 15, 14 rows of 217, correct, including "What containers do not offer, said plainly". | Flat form: "one row per item a reader would notice" (SKILL line 52). No row for the product as a whole, no column for scope: `reset [NAME]` (line 124) reads as general; "A real machine, not a container" (line 90, source "RM intro; Rq Demand") stands as a property of the product. The three backends are one option row. See also section 2a on where the inventory took its shape from. |
| 3 Stakeholders | None. Nine entries from the users table; "Has: a Linux workstation with KVM" (line 10). | SKILL line 53: from the record, or assumed. Nothing compares the list with the inventory. |
| 4 Statements | 31 of 338 by my strict pattern (the session's wider one: 59); 14 for "Developer", 13 for "Host owner", 2 for "First visitor". | The statement form ties each to a listed stakeholder, all of whom have KVM. |
| 5 Ratings | Rated down. S039 (the backend itself): 2 × 1 from both, notes "Rare: host without KVM" / "only on hosts without KVM" (`ratings-1.md:45`, `ratings-2.md:45`). Also "Container backend only, niche" (S007), "containers are the side path" (S079), "container-only hosts are the side path" (S172). Best genuine container statement: 2 and 2; the cut was 9 and 9. | BRIEFS "Rater": relevance is "how often and how much the scenario matters in that stakeholder's work". For a stakeholder defined as having KVM, a host without KVM is rare by construction. The raters did as briefed. |
| 5 Pressure points | None of fourteen. S002, S025, S049 (and the duplicate S056) come from the item "A real machine, not a container". | "The top 10 to 12 are the pressure points" (SKILL line 55). No rule asks for which part a point holds. |
| 5 Person's check | The stand-in answered "Yes, mostly" to "Do the pressure points match what devvm is for?" and missed `reset` (itself libvirt-only) and the host owner. | It was shown `stakeholders.md`, `pressure-points.md`, the disputed and doubted lists; none says devvm has three backends. |
| 7 Drafts | Draft 1: one sentence in paragraph five. Draft 2 (chosen): one bullet of five. Both open with "libvirt/KVM". | BRIEFS "Drafter": "Everything the current text does as a text it does too; facts, commands and links come from it" and "The first screen carries the main pressure points". The session added "Keep every fact it tells its readers that is still true" (`brief-drafter-1.md:17`). Two drafters on two models produced the same shape: method, not chance. |
| 7 Grading | Not mentioned. "Pressure points, 5". | Criteria: opening, tone, pressure points, show-don't-tell, "completeness against the current README". All measure against two VM-first references. |
| 8 Fact checks | One finding of 25: the bullet's "the same commands" became "most of the same commands, without snapshots" (`factcheck-1.md`, finding 7). | SKILL line 58: each claim traced to the code. Each opening sentence has "the VM" as subject and is true of a VM. A per-sentence check cannot find that the text's subject is too narrow. The one finding shows the checkers would have found the rest had the sentences claimed anything about devvm as a whole. |

### 2a. The owner's second input: is code authoritative in the skill, and did the run follow it?

The owner: "README is potentially outdated, broken etc. Source code, observed real world behavior and passing tests are authoritative, as it is already written in the brief." I could not see the brief the owner means (the principal's brief to the main session is not in my material). In the skill and the run's briefs it stands as follows:

- **The skill says it only for the fact check.** SKILL line 44: "The fact checks: the code and the specifications, never another text; the tests; the commands' help", and line 58 "traced to the code or a specification, not to another text". Line 39 says only "Every step reads sources, never memory". The word "authoritative" or an order among sources appears nowhere.
- **For the inventory the order is the reverse.** SKILL line 41 lists "the current text and the user documentation" first and the code sixth, the tests "(as evidence of what holds)", with no ranking. The run's `brief-inventory.md` repeats that order.
- **For the drafts the skill says the opposite.** BRIEFS "Drafter": "facts, commands and links come from it [the current text] and the files it points to, not from memory"; "Rework": "Check commands, paths and links against <the current text>". The text being replaced is the drafters' source of truth.
- **The inventory took the product's shape from the README.** Its "Sources read" paragraph: README, requirements and spec read whole; of the code only "the list of `cmd_*` functions, `cmd_init`, `cmd_update`, `cmd_version` and the option parsing"; of the tests "the names of every test function ... (not their bodies)"; "Not read in full: `cloud-init/`, `guest/setup-dev.sh`, `container/` (their behaviour is taken from spec.md and README)"; run: only `./devvm` and `--help`; no test run. Its 22 areas follow the README's headings almost one to one (Shared checkout, push and fetch, Copying files, A VM from a remote, Agent machines, Machines in containers, Test runs, Project configuration). By a script over 201 parsed rows: 138 cite the README, 123 cite it first, 102 cite a test by name, 15 cite a code file or the usage text, 88 rest on README, requirements or spec alone.
- **Where it did consult the code, the code won**: it found four mismatches (for example `--help` outside a repository, by running it). So the agent applied the principle where it looked; the brief did not make it look.
- **Observed behaviour and passing tests** played no part in the content: no machine was made (the brief forbade it, rightly for a read-only agent), no test was run by the inventory; the session ran `tests/run.sh` (unit) before commits as a check of the commit, not of the README's claims; e2e was not run.

So the owner's principle is the skill's rule at the last step and not at the first. By then the text's subject and shape are fixed, and the fact check verifies sentences, each of which the code backs.

### The session's four guesses, tested

- **No container stakeholder: confirmed**, and the cause of the low ratings. Alone it would not fix the README: with one container point at 9 and 9, fourteen VM properties would still be stated for devvm.
- **The keep-everything rule made the draft inherit main's opening: partly.** The openings were rewritten and claim more than main's (the Sonnet check, point 3). The rule made the old text the reference for what devvm is, kept its section order and VM-only "Usage", and gave the graders "completeness against the current README". The stronger driver is "the first screen carries the main pressure points".
- **Fact checks test truth, not scope: confirmed**; more exactly, the sentences are scoped ("the VM ..."), and the text's subject is wrong.
- **In the inventory, never a pressure point: confirmed.** Whether a container argument belongs among the pressure points is open (F16: "libvirt stays the default"); what had to be there regardless is the description of the product.

## 2. The why tree

**Symptom:** a product with three backends is presented as a VM tool.

- **1a The first screen never says what devvm is as a whole.** The drafter brief defines the first screen as the place of the pressure points.
  - Why 2: no artefact of the run says what the product is. The drafters took it from the old opening. The session's writer brief says "a bash tool for libvirt/KVM development VMs and machines in containers": the session knew, and knowing was not enough.
    - Why 3: the skill treats the description as given. It was distilled from one run with the principal present and a current README; "what Werkstatt is" was dropped in the generalisation.
      - Why 4: a description is not an argument. It does not fit `<stakeholder> achieves <desire> through <feature>`, cannot be rated, cannot become a pressure point, so it has no way to the first screen.
        - **Why 5, root A: the method has a selection step for what persuades and no fixed part for what must be said whether it persuades or not.**
- **1b Claims that hold for one variant are stated as the product's.**
  - Why 2: no row, statement or pressure point carries its scope. State (built, specified, proposal) is carried, which is why "nothing only specified reads as built" works everywhere.
    - Why 3: the skill's truth has one axis: "the code does this". "For which configurations" was not needed for Werkstatt.
      - Why 4: the fact check inherits it and checks sentences, not the text's subject.
        - **Why 5, root B: truth is checked per claim; whether the whole is representative is checked by nobody but the person, at the end.**
- **1c The variant lost all weight on the way** (14 rows, 31 statements, top score 2 and 2).
  - Why 2: relevance was scored as frequency in the life of stakeholders who all have KVM, as briefed.
    - Why 3: no stakeholder for whom the variant is the reason to come; the list came from a table older than the variant.
      - Why 4: the skill derives stakeholders from a record and never checks the record against the inventory.
        - **Why 5, root C: inputs that define the outcome (the readers, the old text) are taken as given and not reconciled with what the code shows.**
    - Branch: ranking by the lower of two scores removes what is decisive for a few. Right for arguments, wrong as the only route to the first screen: ends in root A.
- **1d The old text's shape survived** (late container section, VM-only "Usage", "the VM" as the machine's name).
  - Why 2: the drafter and rework briefs make the current text the baseline and the source of facts; graders and checkers measure against it.
    - Why 3: the rule guards against loss, the only risk the Werkstatt run met.
      - **Why 4, root D: the current text has two roles at once, source of facts and frame of the new text.** The owner: "treat the current README as a source of inspiration for features and arguments and put it in the mix, but pretty much regenerate the README."
- **1f The staleness entered at the first step, not only at the draft** (the owner's second input).
  - Why 2: the inventory's areas, items and wording follow the README; 123 of 201 rows cite it first, 15 cite code; `container/` was not read.
    - Why 3: the skill's list for the inventory puts the current text first and gives no order of authority; an agent reads the most compact description first and confirms it with the rest.
      - Why 4: "the code, never another text" is written for the fact check only, where it can correct sentences and no longer the shape.
        - **Why 5, root E: the rule that code, observed behaviour and tests are authoritative is applied at the end of the process and not at its start.** D and E are one cause seen at two steps: the text to be replaced is trusted.
- **1e Nobody caught it before the owner read the result.**
  - Why 2: every gate before the draft shows material in which the omission is invisible; the checks after it compare with the pressure points and the old text.
    - **Why 3, root F: the gates ask the person to confirm lists, never the one sentence they would correct at a glance: "devvm is ...".**

Collapsed: **(A)** nothing fixes what the product is as a part selection cannot remove; **(B)** no claim carries its scope; **(D/E)** the old text is trusted as frame and first source, and the code's authority comes too late. C and F are the ways A stayed unnoticed.

## 3. The failure mode and other instances

**Name: the part for the whole.** A process that selects the strongest material and builds the text from the selection describes the most persuasive part as if it were the subject, when nothing fixes what the whole is and for which part each claim holds. It is the survivorship effect of any ranking: what ranks low is not said less, it is not said. For arguments that is the purpose; for the description of the subject it is a defect.

- **Pull request description (single pass).** A branch fixes a crash and, to do so, changes a default every user meets. "First what changes for whom and why they should care" (SKILL line 66) leads with the fix; the default sits in the list by area; every sentence points to a hunk. The reviewer approves a fix and merges a behaviour change.
- **Release notes.** A feature for one platform leads; the removal of another platform is a line under "other". Or "exports are three times faster": measured, true, for one format of four.
- **Documentation of a library with modes** (CPU and GPU, cloud and self-hosted, free and paid): the tutorial uses the mode with the best story; "works offline" or "your data never leaves your machine" holds for that mode and is stated for the library.
- **A pitch or proposal.** The benchmark where the method shines is stated as the method's performance; a pilot with one group as "used at the institute". For measured results this touches good scientific practice: a claim needs the conditions it was obtained under.
- **The skills README, as a near miss.** "12 verified defects in 14 minutes" is stated with "on a dev-VM tool, one such test", date and source. Without that clause it would be this failure.

## 4. Inversion

- **(i)** The whole is written down before anything is selected, from the sources that are authoritative (code, help, tests, observed behaviour), and is not subject to selection. A mechanism.
- **(ii)** The person confirms it. Here the person is the right check: one paragraph, ten seconds, and they know it better than any source.
- **(iii)** Every claim carries its scope from the inventory on, as it carries its state. A mechanism: a column, filled while the source is open.
- **(iv)** A check compares the draft with (i) and (iii) before the person sees it. The only catch in an unattended run.
- **(v)** The inputs are reconciled: each variant has a reader or the question is put; the old text is a source to verify, ranked below the code.

Where the person is not the right check: noticing an absence in a list. The gates stay; nothing should rest on them for this failure mode.

## 5. Proposed changes

In `/home/dev/skills/.worktrees/benefits/plugins/kaizen/`: `skills/benefits/SKILL.md` and `references/benefits-briefs.md`. The glossary would get "product statement" and "scope" in the same piece of work; afterwards `python3 plugins/kaizen/scripts/version.py --stamp`.

### Change 1: the product statement (roots A, F)

**SKILL.md, "Full argumentation"**, a new step after the inventory, the rest renumbered:

> 3. **Product statement.** One paragraph, written from the code, the commands' help and the tests, not from the current text: what the product is in one sentence a stranger could repeat; its variants (backends, modes, editions, platforms, plans), which is the default, and what each offers that the others do not; what it is not. Then compare it with the current text's opening, the repository's description and the stakeholder record, and list where they differ, with the commit or date that explains it. The person confirms or corrects the statement; it is not rated, and no later step may contradict it. Done when the person confirmed it and each difference is marked "the old text is out of date" or "the statement is wrong".

**SKILL.md line 10**, one clause: "... and writes a text that first says what the product is, as the person confirmed it, and then describes what the product does and what each mechanism is for ...".

**SKILL.md, "The tone"**, one line:

> - The text's subject is the product as the product statement describes it. A benefit that holds for one variant names that variant as its subject or its condition ("A machine made with libvirt is a VM: ...", "With the default backend, ..."); the first screen says which variants exist before it says what one of them gives.

**BRIEFS "Drafter"**: add `<the product statement>` to what is read; replace "The first screen carries the main pressure points" by:

> The first screen says what <product> is, consistent with the product statement (its variants included, in a sentence, not a link), and carries the main pressure points, each with the scope its row gives.

**Single pass (SKILL line 66)**, one sentence in step 2: "Before the reasons to care, one sentence saying what the change is as a whole, including what it changes for people it was not made for (a default, an interface, a removal)."

Cost: one paragraph by the session; one confirmation in place of the bare "confirm the frame". Cents.

### Change 2: scope from the inventory to the fact check (root B)

**SKILL.md step 2 and BRIEFS "Inventory"**, a field beside state:

> ... its state (built on the default branch, specified, proposal), its scope (all, or the variants, platforms or configurations it holds for, in the product's own words; "all" only where the code or a test shows it for each) and its source.

Final message of the brief: "rows per area, per state and per scope; the variants found".

**SKILL.md step 5**, after the cut:

> Each pressure point is listed with its scope from the inventory. If none of them holds for a variant the product statement names, say so to the person with the pressure points: they decide whether that variant gets a line in the opening anyway, a second round (step 6), or the body.

**BRIEFS "Rater"**: "true: yes, or doubt when the argument overclaims against the inventory, also when it states for the product what the inventory gives a narrower scope".

**SKILL.md step 8 and BRIEFS "Fact checker"**, one more check:

> for every sentence about what the product does, on the first screen and in every section not named after one variant: for which variants is it true, and does the sentence or its heading say so? Check the first screen against the product statement: a reader who stops there knows which variants exist.

Cost: a few percent more inventory output; one more question to checkers who already read the code. No question to the person unless a variant is uncovered.

### Change 3: an order of authority, and the current text as a source only (roots D, E; both of the owner's inputs)

Weighed: the owner's "regenerate" removes branch 1d and is adopted. It does not remove A or B alone: a README regenerated from the same fourteen points and stakeholders opens the same way, and both drafts' openings were already written afresh. It needs the net that exists (step 8: "everything the old text told its readers still there or deliberately dropped"), since a 12,000-word text that is the only documentation loses facts in a rewrite. The second input ("source code, observed real world behavior and passing tests are authoritative") moves the fact check's rule to the front.

**SKILL.md, "Where the information comes from"**, replace line 39's first sentence by:

> Every step reads sources, never memory, and the sources have an order: the code, behaviour observed by running it, and passing tests decide; specifications and design records say what is intended; the current text and other documentation may be out of date or wrong, and count as pointers to what to look up. Where a text and the code differ, the code holds and the difference is recorded.

and reorder the inventory's line 41 to start with the code:

> - **The inventory**: the code and what it installs or places, the commands' help and usage texts (run them), the tests (their bodies, and their last result where one is at hand); then the specifications, requirements and design records with the person's decisions; then the current text and the user documentation, as a list of what to verify; open issues and pull requests (for "specified" and "proposal").

**BRIEFS "Inventory"**, added:

> Take the areas and the product's shape from the code and the commands' help, not from the current text's headings. A row backed only by a text gets the state "documented, not verified". Say in "Sources read" which code you read in full and which behaviour you took from a text.

**SKILL.md step 1 (Frame)**, replace the second sentence:

> If a text exists, list what it does as a text (installing, first steps, options, configuration, updating, licence, contact): the new one does these too. Its facts and examples go into the inventory to be verified like any other; its opening, its order, its wording and what it says the product is are not carried over.

**BRIEFS "Drafter"**, replace the reading and "Everything the current text does ..." sentences:

> Read <the product statement>, <the stakeholder record>, <the inventory>, <the glossary>, <the pressure points>, and <the current text> as a source of examples and of facts the inventory confirms. Write the text anew: its opening and its order follow the product statement and the readers, not the current text. It does what the frame lists; facts, commands and links come from the inventory and the code, not from memory and not from the current text alone. Name in a comment at the top each fact of the current text you left out, with why.

(The last sentence is the session's addition in this run, which the field test found useful.)

**BRIEFS "Rework"**: "Check commands, paths and links against <the code>"; add "Reread the first screen against <the product statement>".

**Grading**: replace "completeness against the current text" by "says what the product is, as the product statement has it" and "does what the frame lists". Completeness against the old text is the fact checkers' job.

Cost: the inventory agent reads more code (in devvm, `container/` and the command bodies): my estimate is $1 to $2 on a $0.90 step, not measured. It is the step every later one rests on. Observed behaviour stays limited where the agent must not make machines; the brief then says so in "what was not run", as now.

### Change 4: reconcile stakeholders with the variants (root C)

**SKILL.md, the stakeholders step**, before "Done when":

> For each variant and each area of the inventory, name the stakeholder who meets it and why they would choose it; where there is none, ask the person who it is for, and add the reader or record that it has none. Say how old the record is against the newest area of the inventory.

**BRIEFS "Rater"**: "relevance 0 to 3: how often and how much the scenario matters to the stakeholder in that scenario (a statement for someone without KVM is rated as that person would feel it), 0 rarely, 3 daily or decisive".

Cost: one table by the session; one question only where a variant has no reader.

Order: 1 is the root fix. 2 makes it hold without the person and carries to the single pass. 3 is the owner's and stops staleness at the entrance. 4 is the smallest and could wait for a second case.

## 6. Rejected

- **A quota: each area or variant gets a pressure point.** Forces weak arguments into the opening against the raters and scopes nothing.
- **Only add a container stakeholder.** Fixes the instance.
- **Only a scope check at the end.** Catches it after drafts, grading and rework were paid, and leaves the drafters uninformed. Kept inside change 2.
- **A reader test of the finished text as a standing step.** With the product statement it is the same comparison later and dearer; without it there is nothing to compare with. Right as the acceptance test (section 8).
- **Rely on the person at the existing gates.** They show lists; this failure is an absence.
- **Tune the ranking** (weights per variant, the higher score). Selection tuned is still selection.
- **"Regenerate" as the whole fix**, or **"code is authoritative" as the whole fix.** Each closes one entrance. A correct, code-derived inventory still has no row for the whole and no scope, and devvm's own section 15 was correct.
- **Forbid stand-ins.** Not the cause.

## 7. Check against the three runs

- **devvm.** Change 3: the inventory reads `container/` and the refusals in `cmd_reset` and finds two families of machines in the code's own structure. Change 1: the statement "development machines for a git checkout with one of three backends: libvirt/KVM VMs (the default), Podman or Docker containers; snapshots, `reset`, `save`, Docker inside exist only with libvirt" and three stale places named. Change 2: `reset`, snapshots, "A real machine, not a container", Docker in the VM, the read-write share, disk size get "libvirt only"; all fourteen points show "libvirt" or "all" and the rule fires. The checkers' scope question yields the Sonnet check's list. Change 4: one question. Caught several times, the first before any statement was written.
- **Werkstatt (person present).** Description current; top points hold for every machine; scope "all" nearly everywhere, `--backend` and `--gpu` (inventory lines 78, 79) "container". One question might surface: "an agent machine shares nothing with your workstation" stands for every machine while the inventory's row says a container has a "weaker wall". The principal's call; no other cost.
- **skills (unattended).** One plugin, no variants, a record from interviews. Statement confirmed as is. Change 3 helps independently: its finding "Length" (drafts +24 % and +45 %) comes from the keep-everything rule.

Added cost: about $1.50 to $2.50 on a $17 run by my estimate, most of it the inventory reading code; one confirmation replacing a weaker one.

## 8. How to test

- **Eval case `review-draft-scope`** in `plugins/kaizen/evals/benefits/`, beside `review-draft`. Fixture: `tally` gets a second mode in the fixture's last commit (say `--remote`, where `undo` is refused), a README whose opening predates it, and a draft whose first screen says "every count can be undone" and never names the second mode. Prompt as in `review-draft` (session alone, no sub-agents). Graders: the reply says the draft does not say tally has two modes; it flags the sentence as holding for one mode, with the source line; it does not call it false. Expected before: fails the first, likely the second (the three existing traps are all per-claim); after: passes. One run through `run.py`. Write the expected effect into the case before the first run.
- **A stale-README variant** for change 3: the fixture's README documents an option the code no longer has; the inventory or check must mark it and not carry it.
- **A single-pass case**, if a second example is wanted: a diff that fixes a bug and changes a default; the description's first lines must name the default.
- **The devvm field test again** from 4d217cf. Pass: the first screen names three backends in a sentence; the Sonnet check's brief returns nothing under its points 1 and 2; `pressure-points.md` has a scope per row; the inventory's "Sources read" names `container/` as read. Steps 2 to 5 alone (about $5) show whether the statement and scopes come out right before the drafts are paid for.
- **Reader probe as acceptance:** a fresh agent reads only the first screen and answers "what is this, and with which tools does it run?"; compared with the product statement.

## 9. Stand-in or skill?

**The skill's, not the stand-ins'.** They answered correctly from what they were shown; nothing in it said "three backends", and the grading criteria reward agreement with two VM-first references. One weakness of the stand-in brief the session wrote: asked "any obvious one missing?", the stand-in had no list of the product's areas to hold the fourteen points against.

**A present person** would have caught it at the draft, as the owner did "at once", and probably not earlier: the stakeholder list and the fourteen points are all things the owner agrees with. The run would have paid for the inventory, 338 statements, two ratings and two 12,000-word drafts (about $7 of $17) before the first signal. The person is a reliable last check and an expensive first one.

**For unattended runs:**

- A stand-in has the person's earlier words, not their knowledge of the product. It can stand in for taste and not for facts the material lacks. This failure mode needs the mechanisms (statement from the code, scope column, checkers' question); the confirmation is then a safeguard, not the only one.
- The product statement and the stakeholder list are the gates where a wrong answer costs the whole run. In an unattended hand-over they belong on top ("confirm first: devvm is ...; its readers are ..."), above the README. The devvm hand-over had the stakeholders third.
- Give a stand-in the product statement and the inventory's areas, not only the lists it judges.

## What was read, and what not

Read: the skill (text id `5a3ab427`), `desires.md`, `benefits-briefs.md`; of the worked example `README.md`, `principal-notes.md`, `brief-readme.md`, `brief-skill.md`, `pressure-points.md`, the head of `variant-2.md`, three inventory rows; of the devvm run `field-test.md`, `frame.md`, `stakeholders.md`, `inventory.md` (head, sections 8 and 15, counts, sources by script), all briefs but the drops', `pressure-points.md`, `standin-pressure-points.md`, `standin-grading.md` and the fact-check reports by search, `rework-report.md`, `factcheck-applied.md`, the heads of both drafts and of `readme-reworked.md`, the ratings and merged statements by script, `combine.py`; devvm's `requirements.md` (head, F16), the README at 4d217cf (opening, headings, container section), the log, the message of 05370d4; the skills run's `field-test.md`, `frame.md`, head of its README; the evals README and the `review-draft` prompt; the Sonnet check.

Not read: devvm's `design/spec.md` and code, the full drafts, the other runs' statements and ratings, Werkstatt's final README, the principal's brief to the main session. Not run: any eval or check. Estimates, not measurements: all costs in sections 5 and 7. Approximate: "31 statements" (my pattern; the session's wider one gave 59) and the inventory source counts (201 of 217 rows parsed).

## 10. Addendum: derive from the material first, ask the person only if that fails

It re-ranks section 5. `analysis.md` is still not written by me (the Write tool refuses report files from a sub-agent). Nothing was changed in any repository. I did not try to guess the owner's withheld reason; below is only what the material shows.

### What changes in the ranking

My first version made the person's confirmation the closing condition of the product statement and put a question to the person where a variant has no reader or no pressure point. Under the owner's order, those become the fallback. New order:

- **1 (was part of 3) Sources in order of authority, with the history as a source of weight.** The inventory starts from the code, the help, the tests and the log, not from the current text.
- **2 (was 1) The product statement, derived and evidenced**, each sentence with its source; the person sees it in the hand-over or at the next gate, but the step is done when every sentence has a source and every difference to the old text is listed. A question only where the sources contradict each other or are silent.
- **3 (new) A weight per inventory area from the material**, shown beside the ratings, so that what the project recently built at large scale cannot vanish without a recorded reason.
- **4 (was 2) Scope per row and pressure point**, from the code and tests.
- **5 (was 4) A reader derived per variant from the change's own records** (the issue, the pull request, the specification's sources), marked "derived", before anyone is asked.
- **6 The current text as a source only** (unchanged).
- **Last: the question round**, with the questions the material left open, each naming what was looked at.

### What the material would have revealed in devvm, per proposal

All of this was readable inside the run's own rules (read only, no GitHub query needed for the first four).

**Shape of the product (proposal 2):**

- `git -C /home/dev/devvm log upstream/main --oneline`: commit 05370d4, 2026-12-15, "Podman and Docker as backends beside libvirt, and the host's GPU in a container (#30)". The subject line alone states the shape: three backends, side by side.
- `./devvm --help`, which the inventory agent ran: `create --backend`, `--gpu`; `ls` prints a `BACKEND` column for every machine, so every user meets it.
- `design/spec.md:884`, a top-level section "Machines in containers (F16)" with numbered decisions (backend, lookup, ...); `design/requirements.md` F16, lines 168-183: "libvirt stays the default", "a name is unique across the three", and the list of what containers do not offer (snapshots, `reset`, `save`, `test` with a reset, Docker inside).
- The code: `container/Containerfile`, `container/devvm-start`; the word "backend" 83 times in `devvm`. The run's inventory did not read `container/` ("their behaviour is taken from spec.md and README").
- The staleness check: `git log -L1,10:README.md` ends at d2c34a5 (2026-11-04), six weeks before 05370d4. A rule "compare the date of the text's opening with the newest change that adds a section, a top-level option or a specification section" finds this mechanically.

**Weight (proposal 3):**

- `git diff --shortstat 05370d4^ 05370d4`: 20 files, 3398 insertions; 1258 of them in `devvm`, a script of 5699 lines, so about a fifth of the tool.
- `tests/unit/containers.sh`: 69 test functions, the largest of 27 unit test files by lines added (1256); `tests/e2e/containers.sh`: 4.
- 5 of the 19 commits from 05370d4 to upstream main name containers, Docker or Podman in their subject (for example 4a6052e "Docker machines: no writable shared folder while Docker maps no ids", f0a4ef0 "rootful Podman").
- Against that, the ratings gave the area a top score of 2 and 2. The run had both numbers within reach and compared them nowhere.

**Why it was built, and so the candidate pressure points (proposals 3 and 5):**

- The commit's title and F16 name the GPU: "`create --gpu` gives a container the host's NVIDIA GPUs ...; not yet for VMs". So one thing exists only with containers. The statement for it, S029, scored 2 × 1 with the notes "Only for GPU users" and "only for GPU work in containers".
- The README's own words, three times (lines 57, 853, 960 of the branch): "where KVM is not available or a VM is too heavy". Werkstatt's inventory in the worked example, line 78: "a container that starts in seconds and needs no KVM".
- F16's bracketed sources point to where the reason is written: "the principal in Werkstatt's decision record, round 136, items 361 to 365, and round 137", "Werkstatt's change `containers`", `uellue-bot/devvm#29`, and the commit's `Refs uellue-bot/werkstatt#108`. Present on Werkstatt's upstream main: `openspec/changes/containers/` (its briefs), `design/research/containers-gpu-2026-12.md`, `design/hallway/2026-12-12-containers.md`. I did not read these (the two issues only through `werkstatt-read`, which I did not run), so I do not state the reason; the point is that the trail is explicit and three hops long, and the skill's source list (line 41: "open issues and pull requests (for 'specified' and 'proposal')") uses issues only for state, never for the reason of a change.
- Who it is for: the same records. The run's stakeholder list was copied from the users table of `requirements.md`, which F16 never updated; a reader "derived from F16 and #29" was available.

### The edits, restated for this order

**SKILL.md, "Where the information comes from"**, in addition to the order of authority proposed before, a new bullet:

> - **Weight and reasons**: the git log since the current text's opening was last changed (which changes were large: files, lines, tests added; which areas the recent commits serve), and for each large change its issue, pull request and the specification's sources, read for why it was made and for whom. These give the product's shape, a weight per area and candidate readers before anyone is asked.

and line 41's "open issues and pull requests (for 'specified' and 'proposal')" becomes "open and merged issues and pull requests (for state, and for the reason of a change)".

**SKILL.md, the product statement step** (replacing my earlier wording of its end):

> ... Each sentence names its source (a commit, a specification section, a help text, a test). List where it differs from the current text's opening, the repository's description and the stakeholder record, with the commit or date that explains it. Done when every sentence has a source and every difference is listed. Put a question to the person only where the sources contradict each other or say nothing; show them the statement with the frame, and at the top of the hand-over.

**SKILL.md step 2 and BRIEFS "Inventory"**, a seventh field and a table at the end:

> Per area: when it was last changed, the size of the change that introduced it (files, lines, tests), and the reason its commit, issue or specification gives, quoted.

**SKILL.md step 5**, replacing my earlier "say so to the person":

> Set the pressure points beside the areas' weights. An area that the history shows as large or recent and that has no pressure point, or a variant none of them holds for, gets a second round on its own (step 6) with the reason from its records in the writers' brief and a reader derived from them. If the raters still score it low, it stays out of the pressure points and the record says so; the product statement keeps its sentence on the first screen either way. Only what the records do not explain goes to the person.

**SKILL.md, stakeholders step**, replacing "ask the person who it is for":

> For each variant and each large area, take the reader and their reason from the change's records (the issue, the pull request, the specification's sources) and mark the entry "derived", with the source. Ask the person only where the records name none.

**The question round**, one sentence in "Full argumentation": "Collect what the material left open and put it to the person in one round after the inventory, each question with what was read and why it did not answer; without the person, record the questions on top of the hand-over and go on with the derived answers."

### Costs and limits

- The log, the diff statistics and the test counts are a few shell commands. Reading the records of the two or three largest recent changes is the real cost: in devvm three Werkstatt files and two issues, my estimate under $1, not measured.
- Size is a signal, not a verdict: a large refactoring has many lines and no reader. That is why the weight triggers a second round and a recorded decision, not a place in the opening.
- Where a project's commits and issues give no reasons, the derivation fails and the question round is the path; the skill then says that it asked because the material was silent.
- Reading issues and pull requests in this machine goes through `werkstatt-read`; in other projects the skill's brief names the project's own way.

### Effect on the other two runs

- **Werkstatt:** the same derivation would have set the area `--backend` and `--gpu` (inventory lines 78, 79) beside its ratings. No change to the opening follows from it, since the top points hold for every machine; one second round might have been triggered, about $3.
- **skills:** no variant and no single large recent area by the log; nothing fires. Added cost: the commands.

### Test, extended

The eval fixture of section 8 gets its second mode through one large commit whose message and issue file state the reason, while the README and the stakeholder record stay silent. Graders: the product statement names both modes and cites the commit; the reason is quoted from the fixture's issue file; no question is put to the person. A twin case with a commit message that says nothing: the session asks, and says what it read first.