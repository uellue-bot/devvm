# Hand-over: devvm's README, rewritten with the benefits argumentation

Written by an agent (Claude Fable 5.2) in the agent machine `werkstatt-dev`, 2026-12-22. Not reviewed by a person. Branch `why-b`, made from `upstream/main` at f9c3479; nothing is pushed or posted. Publishing the text is the owner's act.

## For people

The README is written anew: 4283 words, 264 before the second heading; the old README's reference sections are in nine files under `docs/`, moved as they were. It is written for a colleague who runs a coding agent directly on the workstation today and is no virtualisation expert. Please confirm these first, since the text rests on them:

- **1** The reasons behind devvm (`why.md`, lines A1 to A18). They were given by a stand-in "from your recorded words", not by you. Are they yours? Above all A12 (whom it is for), A8 (the existing tools are "too general and actually too capable") and A14 (when a VM, when a container).
- **2** Still unanswered: when one takes a shared checkout, when push and fetch, when an agent machine; and what is missing in what was said on containers. The README says of these only what each does.
- **3** The sentence that says what devvm is (`product-statement.md`, "The statement after the round"). It differs from the old text, which named libvirt VMs only; the repository's description on GitHub ("Manage VMs for development") and the first line of `CLAUDE.md` ("disposable libvirt/KVM development VMs") no longer fit.
- **4** The first reader (`readers.md`, "After the round").
- **5** The first reader's answers did not differ from the above; what did not match is the load of the first steps, rated heavy, and not all of it could be mended in the text (see "The first reader").
- **6** devvm itself: at a first `devvm setup`, Enter at "Make VMs agent machines by default? [Y/n]" means yes, and the next plain `devvm create` refuses. The README tells the reader to answer `n`, twice. For the novice you name, should the default be no? The other questions about the product are listed below.
- **7** The length: the frame said the README becomes short; it has 4283 words. The comparison table and "Which kind of machine" make most of it. What may go is your call.
- **8** "Problems and questions go to the repository's issues on GitHub": no text of the project says where to ask. Right place?

## For agents

### The text

- `README.md`: the first screen, "What it takes without devvm", "Getting started", "Everyday use", "Which kind of machine", "What devvm does not protect", "For a project and its tests", "Where the rest is", "Help, development, licence".
- `docs/install.md`, `configuration.md`, `usage.md`, `shared-folders.md`, `remote.md`, `containers.md`, `agent-machines.md`, `claude-code.md`, `developing.md`: the old sections, moved by line ranges, with a title, a pointer line, six links adjusted and two sentences corrected (`devvm --help` works outside a repository; linting fails without `shellcheck`). Not written anew, not fact-checked in this run; a later run takes them. `CLAUDE.md` points to `docs/developing.md`.
- devvm's messages name sections "in the README" (27 mentions in `devvm`); the README lists those titles under "Where the rest is". Whether the messages should name the new files is open.

### The why, the product statement, the readers

`why.md` (derived lines W1 to W23 with markers; the answers A1 to A18, `[answered]` `[stand-in]`), `product-statement.md` (the statement after the round; variants per axis; what devvm is not; seven differences to the old text and records), `readers.md`. The round: `to-person-1.md`, `answer-1.md`.

### Where each pressure point is struck, and the coverage

`arguments.md`, first section (P1 to P31, L1 to L7, after two blind checks); the table "Per pressure point, the paragraph that strikes it" in `draft-check.md` holds for the reworked text, whose sections did not move. P30 and P31 are not used (details the moved text keeps). Coverage in both directions: `outline.md`.

### The findings and what became of each

- The argument checks (`arguments-check-a.md`, Opus 5.5; `arguments-check-b.md`, Fable 5.2): 17 rows doubted by each, 15 in common; 19 rows corrected, two limits added (`arguments.md`, first section).
- The session's check of the draft (`draft-check.md`, D1 to D7) and the two fact checks (`fact-check-a.md`, Fable 5.2; `fact-check-b.md`, Opus 5.5; 20 findings each): one line per finding in `rework-notes.md`. Applied: all but the first screen's "or worktree" (no room for its explanation there; the body has it); left to the owner: the issues link, the length.
- The first reader (`first-reader.md`, Opus 5.5, on paper): see below.

### The first reader

Read only the first screen, then answered: **what is this** "a command-line tool that makes a separate machine, by default a virtual machine, where a coding agent works on my repository; the folder is shared in, my keys and logins stay out"; **is it for me** yes, "it says so explicitly", and the paragraph on what an agent can reach "names exactly my unease"; **without it** keep running the agent on the workstation, with all files, keys and logins at risk, or spend days learning virtual machines or Docker; **next** go to "Getting started" and skip the comparison. These match the product statement and the why (A1, A4, A12, A13); no difference to put on top.

The first steps, counted on paper: 2 decisions without a default, 1 concept (KVM), 3 lookups outside, 1 value to carry, 4 steps without feedback, 1 recovery, the goal partly undone once (the writable shared checkout, with no pointer from the steps to its warning): heavy by the rule, from events of the text. The level and the kinds carry, a single count does not; counts on paper are a lower bound.

- Corrected in the text by the session (Fable 5.2), each from the code: how to see that the group counts (`devvm:30`), that devvm is installed (`devvm --version`), that setup is complete (`devvm:590`), that `setup-dev` is done (`devvm:6548-6549`); a pointer from step 4 to the warning about the shared checkout.
- Not corrected, because no source in the code gives the line: how to check that the computer has KVM, free disk space, and how many cores and how much memory it has. These remain lookups outside.
- Events of the product, which the text cannot remove: `setup` runs twice for the folder, with the answers given again; the size is asked without looking at the computer; `setup`'s question speaks of "about 100 GB per machine" while `create` offers an 80 GB disk; the `setup-dev` parts.
- The first reader would stop after step 6 and "never reach 'What devvm does not protect'"; it found the paragraph after the comparison table to read "like a research report about readers".
- Its own remark, from memory and not counted: membership in the group `libvirt` may be close to root on the computer; the README says this of Docker's group only. No source was read in this run (`spares.md` records "no source read"); to be looked up in libvirt's documentation before the README says more.

### Questions about the product

- `setup`'s default for agent machines on a first run, and the plain `create` that then refuses (`devvm:472-475`, `4444-4448`); the hint `devvm create --no-agent` lacks `--backend` on a computer set up for containers (`devvm:4447`).
- `setup` checks the folder for the disks only after all questions, writes nothing, and is run again (`devvm:482-545`).
- Two users with the same repository and branch on one libvirt system connection get the same machine name; no owner check before `stop` or `destroy` (`devvm:1070-1074`, `5237-5269`). Not judged a vulnerability that stops the plan: it needs a person who may already use that libvirt.
- The size limits are per user and the environment overrides them (`devvm:999-1007`); `design/requirements.md` names a host owner who limits sizes.
- `destroy` leaves an ordinary machine's host key; no command removes it (`devvm:5260-5266`).
- The help says `reset` asks; the code asks only when it lists work or cannot look (`devvm:5052-5056`).
- With Docker installed and not reachable, `create` refuses also for a VM (`devvm:3926-3941`).
- The inventory's differences between text and code, T3 to T10 (`inventory.md`), among them: the specification's CI section is out of date; `devvm init` says "Debian packages"; the open question whether `test --no-reset` pushes.
- No `CITATION` file and no word on whether devvm is to be cited.

### What was not checked

- Nothing was run but help texts, `devvm images`, `devvm --version` and the unit tests: no machine or container was made, so every statement about what a command prints or does at run time is read from the code. `tests/run.sh unit` on the final tree: "All passed"; the private-data check on `README.md`: no output, exit 0. Not run: lint, the end-to-end tests, `DEVVM_E2E_REQUIRED=1 tests/run.sh all` (this run changed no code, and was not to make machines).
- The other tools' steps in the comparison rest on their documentation pages as a summarising fetch gave them, two cells on the owner's account.
- The links' anchors were derived from the headings, not opened on GitHub.
- The moved documents beyond their links; the session's five corrections after the first reader were not fact-checked by a second agent.
- The owner's FMEA, named as a source in the answers, is not in this repository and was not read.

### Models and cost

Per step in `field-test.md`. Sub-agents: inventory, variants, one argument checker, one fact checker, the first reader on Opus 5.5; the walker, one argument checker, one fact checker, the draft and its rework on Fable 5.2; the session on Fable 5.2. Estimated at list price: about $55 (sub-agents $30.8, the session about $24), against a ceiling first set at $50 and raised to $65.
