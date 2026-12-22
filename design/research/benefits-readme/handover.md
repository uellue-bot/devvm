# Hand-over: the README rewritten by a benefits argumentation (2026-12-22)

Written by an agent (Claude Opus 5.5) in the agent machine `werkstatt-dev`; not reviewed by a person. The owner was away during the run: nothing below is confirmed by them.

## For the owner: to confirm first

- **1 The why** (`why.md`, your words from `owner-notes.md`, filed by heading): it is **not thin**. Your notes say what you did before (agents bare metal in VS Code, then dev containers, libvirt through virt-manager), what was wrong (too much in reach; dev containers too narrow for Compose work, a dense configuration file, no life-cycle commands, container hashes and the fear of hitting someone else's container; libvirt: getting in and getting files in and out), whom devvm is for (a colleague who works with agents, uneasy, "not ready to become a containerization and virtualization expert") and its point (let the agent work without watching it or keeping up barriers). Still open: what holds someone back from switching (nothing on record); for whom devvm is *not*; whether you want these answers in the requirements' demand section (`design/requirements.md`, "Demand") — offered, not written there.
- **2 The product statement** (`product-statement.md`): "devvm is a command-line tool that gives each git checkout its own Linux machine to work in — a libvirt/KVM virtual machine by default, or a Podman or Docker container — set up with the checkout, Docker and, on request, Claude Code, so that the work and a coding agent can do anything inside it while the workstation's other files and the user's keys stay out of its reach." Differences to the old text: the old opening named libvirt VMs only and said nothing of why; containers came with #30.
- **3 The readers** (`readers.md`): the main reader is the one of your notes (works with an agent on a Linux workstation, uneasy, no virtualization expert); others per area. The frame (`frame.md`): the README stays the first page of the public repository; reference moved to `docs/reference.md`.
- **4 The text**: `README.md` (rewritten, 4,254 words in place of 12,645; its first screen 314) and `docs/reference.md` (the old README from "Prerequisites" on, moved; two corrections). Please read the README; publishing is yours.

## For the owner: questions about the product

- **5** On a first `devvm setup`, Enter at "Make VMs agent machines by default?" means **yes** (`devvm` 474-475, `[Y/n]`); the first `devvm create` in a checkout then stops and names `--no-agent`. The README's main reader meets this at step 3. The README tells them to answer `n`. Intended?
- **6** devvm's messages and comments still cite sections as `README, "…"` (`devvm` 500, 607, 1491-1511, 2199, 2202, 2226, 2386, 2401, 2985, 3210, 4384, 5210, 6095, 6152, 6502, 6524; `defaults.env` 22, 27, 31, 48, 91; `install.sh` 47; `tests/run.sh` 15). The sections are now in `docs/reference.md`; the README says so. Change the messages (one test asserts "see README": `tests/unit/hints.sh` 63)?
- **7** devvm has no check for KVM or the host's architecture; an arm64 host or one without KVM fails late. The first reader stopped before step 1 at "how do I know I have KVM?".
- **8** On a shared Docker daemon, `devvm ls`, `-n` and `prune` reach other users' devvm containers and images. Intended?
- **9** Docker with user-id mapping (rootless, userns-remap) is accepted by the code; is it a supported variant?
- **10** `prune` keeps the image `DEVVM_IMAGE` names for good; `reset` asks only when it found unpushed work; an ordinary machine's host key stays after `destroy` and no command removes it. Each intended?
- **11** Ubuntu 22.04 hosts are tried only in unit tests; the old text called them supported. The README says VMs were not tested there.
- **12** "Upgrading from the version in the data management system repository": still needed? (Linked from the README, in the reference.)

- **13** The first steps add the user to the group `libvirt`; on most distributions that group can manage the system's VMs, which is commonly taken as close to root, as the README says of the group `docker`. A first reader raised it from its own knowledge; not checked here. Say so in the README?
- **14** `setup-dev` installs the kaizen plugin, Matt Pocock's skills, OpenSpec and screenshot tools by default; both first readers asked what they are and why they are the default "in a tool sold on caution".

## For the owner: what a first reader still stumbled on

Two first readers, each fresh, in the role of the main reader, read the first screen and the first steps (on paper). Their four answers matched the product statement and the why both times ("describes me almost word for word"; next step: "A first machine"). The first found 20 sentences it did not understand; the text was reworded for it; the second found 24 in a text that had grown by 400 words and read more of it as the first screen (its brief said "before the second `## ` line", which takes in the comparison table). Most of what is left sits in the comparison table's notes (forwarding, host key, user-id mapping, "agent machine") and in the first steps:
- Ubuntu 24.04 and 22.04: whether the reader must read "Prerequisites" first, and whether 22.04 is supported.
- "about 100 GB per VM" (setup) next to "an 80 GB disk by default" (create).
- `snapshot dev`: optional in devvm's output, a step in the README.
- What `setup-dev`, `snapshot dev` and `reset` print when they worked.
- `reset` discards files in the VM outside git repositories without asking.
- The git-hook sentence in step 6 undercuts "the barrier is the machine, not a rule" without saying what to do.

## For agents: what was done, what was not checked

- Steps and files: frame, inventory (Opus sub-agent), why and why-derived, readers, product statement with a variants list (Opus sub-agent, code only), the round with the owner replaced by their notes (filed as `[answered]`), what it spares (Opus walker, on paper), arguments checked by two blind checkers (Opus, Sonnet), outline, the move to `docs/reference.md`, draft (Fable), the session's check, two blind fact checks (Opus, Sonnet), rework (Fable), first reader (Opus), correction (Fable), a second first reader (Opus) to count what remained. Record of the run: `field-test.md`.
- Pressure points and where the README strikes them, the coverage, and each finding with its outcome: `arguments.md` ("Checked"), `outline.md`, and the run's scratch folder (below).
- Not checked: `docs/reference.md` (moved, not fact-checked; a later run takes it); anything that needs a running machine (everything was on paper; no machine or container was made); Claude Code's own behaviour (login storage, token revocation); network reach per backend beyond the code; the GitHub repository's description; whether the links to GitHub resolve.
- Left outside the repository: the briefs, the draft's notes, the checkers' reports and the session's log, in `/tmp/claude-20335/-opt-werkstatt-claude-home/eda6c222-d877-4050-b81e-884a4e04d069/scratchpad/run-v4/` (erased by a restart of the machine).
- Commits on branch `why-e` (not pushed): see `git log upstream/main..why-e`.
- The skill asks for one line under "Skill friction" in the project's ledger (`design/kaizen.md`); it does not exist, and starting it needs the owner's answer whether the repository is public. Not created; the line is in `field-test.md`.
