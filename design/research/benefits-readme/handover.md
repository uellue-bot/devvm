# Hand-over: devvm's README, written anew

Step 13 of the benefits argumentation (kaizen skill `benefits`), 2026-12-18, written
in the agent machine `werkstatt-dev` by the session that ran it (Claude Fable 5.2).
Branch `why-pilot`, from `upstream/main` at `f9c3479`; nothing is pushed or posted.
Publishing the text is the person's act.

## For people

**Not reviewed by a person.** The new `README.md` (3 778 words; the old one had
12 645) is ready to be read. The old text from "Prerequisites" on is now
`docs/reference.md`, unchanged but for three corrections.

To confirm first, in this order:

- **1 The answers this text rests on came from a stand-in for you**, built from your
  recorded words (`why.md`, "The person's answers"). Three passages of the README say
  why devvm exists or whom it is for, and rest on them: the second paragraph of the
  opening ("It is for people who let a coding agent work on their code, have become
  uneasy about what it can reach, and do not want to become experts in virtual
  machines or containers first"); the first paragraph of "Without devvm, and with it"
  ("devvm's author wanted \"some VM that works\" …"); and the three bullets of the
  opening. Are they yours?
- **2 What devvm is**, as the README now opens: a command-line tool that sets up a
  working machine for a git checkout with one command and manages it by name: a
  virtual machine by default, or a Podman or Docker container, with the project's
  dependencies, the shared checkout, Claude Code by a second command, and by default
  none of the workstation's credentials. The old opening said "libvirt/KVM virtual
  machines" and named neither containers, machines from a remote nor agent machines.
- **3 The reader**: the colleague who works with agents, got uncomfortable, and is not
  ready to become a virtualisation expert. Every term they lack is explained or kept
  off the first screen.
- **4 Open questions you left open or were not asked**: where a problem is reported
  (the README has no line); for whom devvm is not; whether the three add-ons that
  `setup-dev` installs by default should stay the default for this reader (the first
  reader stumbled over them); what the group `libvirt` grants (the README says it for
  `docker` only; no source was found).

What the count found against devvm, for you to decide (none is changed in the code):

- **5** At the first `devvm setup`, Enter at "Make VMs agent machines by default?
  [Y/n]" means yes, and `devvm create` in a checkout, the command `setup` names next,
  then refuses. For the colleague of item 3 this is the first thing that goes wrong.
  The README works around it ("Answer `n`").
- **6** The pool folder that `setup` offers cannot be made by the user where
  `/var/lib/libvirt/images` is root's (seen on this Debian 13 machine); `setup` stops
  and prints the `sudo` line.
- **7** If the README is taken, five of devvm's messages point to README sections
  whose detail now lives in `docs/reference.md` (the AppArmor rule under "Shared
  folders are served as you", Docker's forward policy, `ssh -A`, `cp` and links). The
  README sections still exist and link on; the messages could name the reference.
- **8** Nothing says how to remove devvm itself; and with Podman, devvm neither checks
  nor names the entries in `/etc/subuid` and `/etc/subgid`.

A debrief of this run: `/kaizen:debrief`. The skill asks for one line in a ledger
under `## Skill friction`; devvm has no ledger, so no file was made. The line would
be: "benefits, full argumentation on the README, 2026-12-18: the interview and the
count carried the text; the ranking added little; 24 points of friction in
`design/research/benefits-readme/field-test.md`."

## For agents

Not reviewed by a person. Files in `design/research/benefits-readme/` unless a path
says otherwise.

### The product statement, the why, the readers

- `product-statement.md`: the statement, eight axes of variants, what devvm is not,
  and the differences to the old text and the records, each with its commit.
- `why.md`: derived lines with markers, then the answers of step 6 word for word and
  filed as W1 to W23, all `[answered] [stand-in]`. Thin before the answers (Push and
  For whom without a first-hand line; one alternative named); not thin after, on the
  stand-in's word. Still open: for whom not; nothing written from the colleague who
  uses an older devvm; Werkstatt's FMEA was not read.
- `readers.md`: R1 to R13, R2 replaced after answer 3, R2b added.

### The text

- `README.md`: 3 778 words, first screen 295 (the draft's was 233; the fact checks
  added the pointer to the other variants and the limits).
- `docs/reference.md`: the old README from "Prerequisites" on, with a new opening and
  three corrections (help outside a repository works; Enter confirms at `create`'s
  question; the lint fails without shellcheck). **Not written anew, and not
  fact-checked as a whole**: only the inventory read it against the code (its
  differences D1 to D10; D4, D5, D7, D8, D9 are not corrected in the reference).
- Proposed, not done: the answers of step 6 belong in `design/requirements.md`,
  "Demand", once confirmed; `CLAUDE.md`, line 3, still says "disposable libvirt/KVM
  development VMs".

### Where each pressure point is struck

`session-check.md`, "Per pressure point". The first screen carries A1, A2 and A6.
Not used: E10 (the host key), because the reader of the first steps never meets the
question.

### Coverage

`outline.md`: every inventory area and every variant has a section or "left out,
because"; nothing planned without a row. Left out of the README and kept in the
reference: the upgrade from the version in the data management system repository;
`devvm ssh -L`; the mechanics of virtiofsd, AppArmor and the pool; parallel creates;
the CLI conventions.

### The findings and what became of each

| Source | Findings | Applied | Not applied, and why |
|---|---|---|---|
| The session's check (`session-check.md`) | 6 | S1, S2, S3 | S4 to S6 need no change |
| Fact check a (`factcheck-a.md`, Opus 5.5) | 16, and 5 questions about the code | F1 to F15, in the corrected wording or shorter | F16 (a motive without a line): the row was reworded to say what the choice is, not what it is for |
| Fact check b (`factcheck-b.md`, Fable 5.2) | 24, and 9 questions about the code | B-01 to B-18, B-21 to B-24; B-19 (messages that point into the README) in part: two of five now lead on from their section | B-19's rest is item 7 above, a change to the code's messages. B-20 ("without first learning the tools underneath" is a reading of W8): kept, and named in item 1 above |
| First reader (`first-reader.md`, Opus 5.5) | 5 main findings, 10 unknown terms | the Docker line of step 1 now says why; "agent machine" explained where `setup` asks; the add-ons named as such; step 3 says which distribution, what goes in the script, that the folder is committed; "snapshot" and "devcontainer" explained | sizes (100 GB against 80 GB, where the cores come from) and what the group `libvirt` grants: no source; item 4 above |
| Raters (`ratings-a.md`, `ratings-b.md`) | A1, A11, L3 doubted | all three reworded in `arguments.md` before the draft | |

Each finding of the fact checks was read against the corrected wording; six were
checked by the session in the code before applying (`reset`'s question, `setup` with
a container tool, the AppArmor stop, `create` without "clean", the git identity at
`create`, the reference's paragraph "Shared folders are served as you"); the others
were applied on the two checkers' agreement or the cited line, not re-read.

The first reader's four answers matched the product statement and the why: a tool
that makes an isolated machine for a checkout with one command; for them, since the
second paragraph describes them; without it the agent stays on the workstation with
keys and logins in reach, or tools to learn; next, "Getting started". It read the
draft, not the reworked text.

Questions about the code, as issue texts to write (none was posted): items 5 to 8
above; `devvm init` writes "# Debian packages" for three families of guests
(inventory D5); the README of a host with Ubuntu 22.04 (D4); the questions Q1 to Q5 of
`factcheck-a.md` and the nine of `factcheck-b.md`, section 3.

### What was not checked

- No machine was made: no output of `setup`, `create` or `setup-dev` was seen running.
  Every count in `spares.md` is on paper, for devvm's ways too.
- The reworked README was not put to a second fact check or a second first reader.
- `docs/reference.md` as a whole (above).
- The issues of `uellue-bot/devvm`, which most records cite, and Werkstatt's records.
- The whole check before a hand-over, `DEVVM_E2E_REQUIRED=1 tests/run.sh all`, was not
  run: it makes machines, which this run may not. Run: `tests/run.sh unit` after the
  rework, "All passed" (661 passed, 0 failed, 0 skipped in the sub-agents' runs of the
  same suite, as a user in the groups `libvirt` and `docker`; CI's runner is in
  neither); `python3 -I tools/check_private_data.py --files` on every new file,
  exit 0. The lint suite was not run.

### The models

Session, product statement, why, readers, arguments, outline, rework: Claude Fable
5.2. Inventory, walker, first reader: Opus 5.5. Variants, draft: Fable 5.2. Blind
pairs: statements a Opus 5.5, b Fable 5.2; ratings a Fable 5.2, b Opus 5.5; fact
check a Opus 5.5, b Fable 5.2.

### The cost per step

`field-test.md`, "Steps": about $46 in all, an estimate from token counts, within a
factor of two.
