# Outline and coverage of devvm's README (third version of the skill)

Step 9 of the benefits argumentation, by the session (Claude Opus 5.5), 2026-12-22. Not
reviewed by a person. Sources: `product-statement.md` (P numbers), `why.md` (W),
`readers-v3.md` (R), `spares.md` (S questions, P events of devvm), `arguments-checked.md`
over `arguments.md` (F, C, E, V, A ids; where the checked file corrects a row, its wording
holds), `inventory.md` (area letters), `frame.md`. The reference documents under `docs/`
were moved by the earlier run and stay as they are: the README links them.

Written for R1: someone who runs a coding agent on their own Linux workstation today, knows
a shell, `sudo`, git and Claude Code as a user, and nothing of virtual machines,
containers or the tools that make them.

Reader ids in `arguments.md` follow the earlier readers file; here R1 to R4 are those of
`readers-v3.md`, and the earlier R5 (test runner), R6 (project) and R7 (host owner) are the
rows of its table.

## The sections, in the order of a reader's questions

### 0. Opening (the first screen, before the second heading; at most about 250 words)

- **What it is, in one sentence**, with the variants named once: devvm is one command that
  makes a separate machine for working on a git repository, a virtual machine by default or
  a container (Podman or Docker), and manages it (P1, F1). The purpose in its owner's
  sense (P2): a coding agent can work freely in there, with what could do real damage kept
  out of its reach, without the user becoming an expert in virtual machines first (W13,
  W19, W24, `[answered]`).
- **For whom**: people who let a coding agent work on their code (R1, W33).
- **What they do today, and what devvm takes off them**, in R1's words, each with its
  mechanism: the agent runs on the workstation as its user, with their keys and files in
  reach (W1, W6; spares way E). devvm settles the questions a machine of one's own poses:
  which system and how big (choices made, F2; S1, S2), how to log in and get the
  repository in (F7; S3, S4), what of the workstation stays out of reach (by default, F3
  corrected; S6), which machine is mine and how to remove it without touching others' (F4,
  F5; S8, S12). Pressure points carried: F1, F2, F3, F4/F5, F7, in that order of weight
  (`arguments-checked.md`, "The pressure points").
- **The smallest real example**: the commands from a checkout to Claude Code in the machine
  (`devvm setup`, `devvm create`, `devvm setup-dev`, `devvm ssh`, then `claude`), or a link
  to section 3. A claim that holds for the default says "by default".
- Not on the first screen: libvirt, KVM, snapshot, image, backend, virtiofs, forwarding,
  devcontainer, Docker Compose (terms R1 lacks), and the owner's colleagues (Q6).

### 1. Why devvm: what it settles, and what one would do otherwise

The statement of need. Covers:
- what one would use otherwise, by name and plainly, without mocking it: the agent directly
  on the workstation (W1, W6); a development container (W2); a virtual machine made by
  hand or with a graphical manager (W4, W5); a container by hand (W3). The reader has used
  none but the first: each named in one line, by what it asks of the reader (spares,
  indicator table: heavy for each way, for lookups outside the tool's documentation and
  concepts the reader lacks; C1), not by its commands.
- the questions the task poses, as R1 would ask them, and how devvm settles each (spares
  "The questions the task poses", S1 to S4, S6, S8 to S10, S12, S13), with the mechanism:
  a short table or list. Pressure points: F2, F3, F7, F4, F5, F6, F8, F9, C2 to C9 as
  their examples.
- why it exists, only from `[answered]` lines, quoted or close: the tools were "too general
  and actually too capable" (W7); "some VM that works, my repo and its dependencies,
  Claude, and tools to manage the VM life cycle" (W17); "mere instructions are a weak
  safeguard" (W15); the path for people who are not IT systems engineers (W6, W21).
- the barrier, plainly: no ssh agent, X11 or local command reaches the machine by default
  (F3 corrected), the machine gets the checkout and nothing else of the home folder;
  shared folders are served as the user, so root in a VM cannot leave root-owned files on
  the workstation (A1, its scope). Fear only paired with its mechanism.

### 2. What using it looks like

The smallest real use, end to end, from a checkout: create, log in, Claude Code, see what
runs (`devvm ls` with `*`), stop, go back to the clean state (VM), remove. Commands from
`./devvm --help`; output only as a marked sketch or from a source (`docs/usage.md`,
`docs/shared-folders.md` have real lines). Pressure points: F6, C3, C7, C8, A6 (a machine
lives as long as wished: W26, the "disposable" misreading).

### 3. Getting it running

- Prerequisites, short: Linux on x86-64, `sudo`; devvm prints the install line for the
  host's family and the next step (F9, U1, C9); link `docs/prerequisites.md`
  ("Prerequisites", "Installation"; `install.sh:47` points to the prerequisites in the
  README, so the word stays here with the link).
- Install: the clone and `install.sh` (`install.sh:6-7`).
- `devvm setup`: what it asks (pool, ssh key, whether machines are agent machines by
  default, an agent account), that Enter takes the proposal, and that **for an ordinary
  machine the answer to the agent question is n** (event P1 / E1: Enter means yes, and
  `create` then refuses; the text meets it where the reader meets it). The pool folder may
  need the `sudo install` line setup prints (P2 / E2). No ssh key: setup names
  `ssh-keygen` (`devvm:488-498`).
- `devvm create` in the checkout: shows the size and takes Enter (F8 corrected); waits until
  ready (C8).
- `devvm setup-dev`: Claude Code and the git identity, and by default more (E5, `--parts`);
  link `docs/claude-code.md` ("Development with Claude Code").
- `devvm ssh`, then `claude`, log in.
- Updating: `devvm update`; upgrading from the old location: link `docs/configuration.md`
  ("Upgrading from the version in the data management system repository").

### 4. Which kind of machine when

Detail for R2 to R4; each in a few lines with its link:
- a VM (default) or a container: own kernel, full root, Docker inside, a clean state to go
  back to (F11, V1, W39) against less memory as the owner's reason, the GPU shared, no root
  rights with Podman (F12 corrected, V2, W40); a container is the weaker separation (V3
  corrected); GPU for VMs is specified, not built (Z1), named as not available. Link
  `docs/containers.md` ("Machines in containers").
- the checkout shared (default) or not: `push` and `fetch` (V4 corrected); link
  `docs/usage.md`.
- an agent machine, from a remote (F13, V5, W42): link `docs/remote-and-agent-machines.md`
  ("A VM from a remote", "Agent machines").
- guests other than Debian 13 (V6 corrected): link `docs/configuration.md` ("The guest's
  image").
- a project's own settings in `.devvm/` (A4), test runs (A2), size caps (A5 corrected): one
  line each, with links.

### 5. What it does not do or protect

- the machine reaches the network (product statement, "What it is not");
- a shared checkout is writable from the machine, its git directory included: hooks and
  git settings changed there run on the workstation at the next git command (E3, spares
  P3); the unshared way avoids it;
- a container shares the host's kernel (V3);
- the Claude login lives in the machine, within the agent's reach (spares, "Intrinsic to
  every way");
- the way in is ssh, not an editor integration (product statement);
- hosts other than Linux on x86-64 (W38).

### 6. Where the rest is

One list of the documents under `docs/`, each named by the section names that devvm's
messages and `defaults.env` cite, so that a search of the README for them finds the link:
"Prerequisites", "Installation" (`prerequisites.md`); "Configuration", "The guest's image",
"Project configuration", "Upgrading ..." (`configuration.md`); "Usage", "Copying files",
"Test runs" (`usage.md`); "Shared folders", "Shared folders are served as you"
(`shared-folders.md`); "Machines in containers" (`containers.md`); "A VM from a remote",
"Agent machines" (`remote-and-agent-machines.md`); "Development with Claude Code"
(`claude-code.md`); "Developing devvm" (`developing.md`). Also `devvm --help`.

### 7. Help, development, licence

Questions and problems: the repository's issue tracker (modama-rdm/devvm). Development and
tests: `docs/developing.md`, `tests/run.sh`. Licence: MIT, `LICENSE`. How to cite: left out,
because the repository has no citation file and no record asks for one.

## Coverage, inventory to text

| Area | Where |
|---|---|
| I Install, update, version | 3; `docs/prerequisites.md`, `docs/configuration.md` (upgrading) |
| S Site setup and settings | 3 (setup's questions); `docs/configuration.md` |
| N Names and selection | 0 (which one is mine), 2 (`ls`); `docs/usage.md` |
| C Creating a machine | 3, 2; `docs/usage.md` |
| G Guest images | 1 (S1), 4; `docs/configuration.md` |
| L Lifecycle | 2; `docs/usage.md` |
| R Snapshots and reset | 2 (VM only), 4; `docs/usage.md` |
| X Access and ssh safeguards | 0, 1 (the barrier) |
| M Shared folders | 1 (served as the user), 5 (writable `.git`); `docs/shared-folders.md` |
| W push, fetch, cp | 2 (cp), 4 (unshared); `docs/usage.md` |
| T Test runs | 4, one line; `docs/usage.md` |
| P Project configuration | 4, one line; `docs/configuration.md` |
| F From a remote | 4; `docs/remote-and-agent-machines.md` |
| A Agent machines | 3 (setup's question), 4; same document |
| K Machines in containers | 0 (named), 4, 5; `docs/containers.md` |
| D setup-dev | 3; `docs/claude-code.md` |
| U First-use guidance | 3 (devvm names what is missing and the next command) |
| Q Developing devvm | 7; `docs/developing.md` |
| O Documents a user gets | 6 |
| Z Specified or proposed | Z1 named as not available for VMs (4); Z2 to Z13 left out: proposals, or details the moved documents keep |

## Coverage, text to inventory

Every section above names its inventory rows or arguments; nothing is planned without
one. The opening's purpose rests on `[answered]` lines (W13, W19, W24, W33); the "why it
exists" lines of section 1 on W6, W7, W15, W17, W21, all `[answered]`.

## Moved documents

None moved in this run: the eight files under `docs/` were moved by the earlier run and
are neither written anew nor fact-checked here. devvm's messages and `defaults.env` still
cite them as README sections (`devvm:500`, `1491`, `1497`, `1500`, `2199`, `2226`, `4384`,
`6502`; `defaults.env:27`, `31`, `48`, `91`): section 6 keeps those names findable; changing
the messages is a question for the hand-over.
