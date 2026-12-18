# Outline and coverage (step 9): devvm's README

By the session (Fable 5.2), 2026-12-18. The sections are in the order of a reader's questions; detail grows downward, and a reader can stop after each with something whole. `P…` and `L…` are rows of `arguments.md`, `S…` and `E…` of `spares.md`, `I…` of `inventory.md`, `T…` the inventory's differences between text and code.

## The README

| # | Section (heading as proposed) | The reader's question | What it must cover |
|---|---|---|---|
| 0 | `# devvm`, the first screen: everything before the second heading, at most about 250 words | What is it, is it for me, what would I do otherwise, how does it start? | The product statement after the round (`product-statement.md`), the variants named once in that sentence. Whom it is for (A12). What that reader does today and what devvm takes off them, each with its mechanism: P1 (what an agent on the workstation reaches, and what it reaches in the machine), P2 (one command, nothing to choose or verify), P3 (a second command puts Claude Code in), each within the scope the checked arguments give ("by default"); P4 (names one can read) in a clause if it fits. Then the smallest real example: `devvm create`, `devvm setup-dev`, `devvm ssh`. No term of another tool, none of devvm's own unexplained. |
| 1 | `## What you would do without it` | What problem does it solve, and what would I use otherwise? | The statement of need, as a table whose rows are the reader's questions from `spares.md` (S1, S2, S4, S5, S6, S7, S8, S10, S11, S12) and whose columns are: the agent directly on the workstation; a devcontainer; a virtual machine set up by hand; devvm. Worded as what the reader would have to do, not as the other tools' commands. Carries P17 to P22. Says that the comparison was counted on paper from the tools' own documentation, and where it is in the repository. Why devvm exists, in the owner's sense only (A8, A9, A11): the existing tools are general, and one has to know what one wants from them to work reasonably safely. |
| 2 | `## Getting started` | How do I get it running? | The basic case in a few lines, as steps the reader follows ("you"): what the computer needs (a Linux of the three families with hardware virtualisation; the install line for Debian and Ubuntu, a pointer for Rocky and the particulars; the group `libvirt` and logging in again; an SSH key and how to make one); `git clone` and `install.sh`; `devvm setup` with its questions said beforehand, including L3 (answer `n` to agent machines) and L4 (the folder, and running `setup` again); in the project's checkout `devvm create` (what it asks: the size; what it prints; how long: no figure without a source); `devvm setup-dev` (what it installs, L5, `--parts claude` for Claude Code alone if the inventory bears that out); `devvm ssh`, then `claude`. Then the two commands that end a session: `devvm reset` (back to "clean") and `devvm destroy`. P9, P2, P3, P5. The route without libvirt in one line with a link (P25). |
| 3 | `## Everyday use` | What does using it look like after the first day? | `devvm ls` with a sketch of its table marked as a sketch unless a test gives the output (P4); `stop`, `start`, `save` (P6, P11); `snapshot`, `snapshot -u`, `reset` and what `reset` lists first (P6, P12); `cp` (P5, P30); one machine per branch or worktree, `-n` and `use` (P10, P11); ports (`devvm ip`, `devvm ssh -L`). Scopes: `save`, `snapshot`, `reset` for VMs only. |
| 4 | `## Which kind of machine` | Which variant when? | A table per choice: VM or container (P24, P25, P7, P8, with A14's reasons as the owner's); the system inside (P26); how the work gets in: shared checkout, `push` and `fetch`, from a remote (P16, P29; when to take which is the record's, not the owner's: said plainly as what each does); ordinary or agent machine (P15, P13). Each with the one command that chooses it and a link to its document. |
| 5 | `## What devvm does not protect` | What does it not do? | L7 (the network is not limited); L6 (names carry no user: on a computer shared with colleagues, look at `devvm ls` before `-n`); L1 (the shared checkout is within the machine's reach, including files the workstation later runs); L2 (a container shares the kernel; Docker's service is root); P17's scope (where devvm cannot serve shared folders as the person, it warns); P14 (agent forwarding stays off, and why); a project's `.devvm/` runs on the workstation unasked (I107); what `reset` does not look at (I66); not a devcontainer implementation, Linux only, this computer only (`product-statement.md`, "What devvm is not"). |
| 6 | `## For a project and its tests` | What else is there for my team? | Short paragraphs with links: `.devvm/` (P28); `devvm test` (P27); the size limits in one's own settings (P23, as corrected: per user, not for a whole computer). |
| 7 | `## Where the rest is` | Where is the reference? | The list of documents below, **each named by the title the old README's section had** ("Machines in containers", "Agent machines", "The guest's image", "Shared folders", "Development with Claude Code", …): devvm's own messages point to those names "in the README" (27 mentions of the README in `devvm`), and this list is where such a pointer lands. `devvm --help` for the commands. |
| 8 | `## Help, development, licence` | Where do I get help; how is it developed; the licence? | Problems and questions: the repository's issues on GitHub. Developing devvm: one line and the link (R11). The licence: MIT, `LICENSE`. How to cite: left out (see coverage). |

## The documents that reference moves to

Each is the old README's section or sections, **moved, not written anew**: the text is the old one under a title line and a line saying where it came from, its links to other sections turned into links to the new files (a section named only in quotes is found through the README's list, section 7), and corrected only where the inventory found it wrong (T1, T2). A later run takes each of them. The session moves them (a move is not a draft); the drafter links them.

| Document | Old README sections (lines in the old README) | Corrections |
|---|---|---|
| `docs/install.md` | "Prerequisites" (21-61), "Installation" (62-87), "Upgrading from the version in the data management system repository" (1166-1184) | T8 noted in the hand-over, not changed (which hosts are supported is the owner's statement) |
| `docs/configuration.md` | "Configuration" with "The guest's image" (88-166), "Project configuration" (1120-1165) | none |
| `docs/usage.md` | "Usage" (167-213), "VM names: one per branch or worktree by default" with "Long-lived VMs" (376-434), "Copying files" (499-587), "Test runs" (1085-1119) | T1: the sentence that `--help` fails outside a repository ("a known defect") is removed; the inventory ran it, exit 0 (fixed in b2b96c8) |
| `docs/shared-folders.md` | "Shared folders" (214-375), "Without a shared checkout: push and fetch" (435-498) | none |
| `docs/remote.md` | "A VM from a remote" (588-661) | none |
| `docs/containers.md` | "Machines in containers" (662-815) | none |
| `docs/agent-machines.md` | "Agent machines" (816-978) | none |
| `docs/claude-code.md` | "Development with Claude Code" (979-1084) | none |
| `docs/developing.md` | "Developing devvm" (1185-1236) | T2: without `shellcheck` the lint suite fails (`tests/lint.sh`), it is not skipped |

`CLAUDE.md` points to the README's section "Developing devvm" twice; its pointer is changed to `docs/developing.md` in the same commit (T5, its word "disposable", is a question for the hand-over, not changed).

## Coverage: every inventory area and every variant

| Inventory area | Where |
|---|---|
| A install, update, version | README 2 (install); `docs/install.md` (update, version, fixed version) |
| B site settings | README 2 (`setup`), 6 (limits); `docs/configuration.md` |
| C naming and finding machines | README 0, 3; `docs/usage.md` |
| D creating a machine | README 0, 2; `docs/usage.md`, `docs/configuration.md` |
| E guest images | README 4; `docs/configuration.md` ("The guest's image") |
| F lifecycle | README 3; `docs/usage.md` |
| G snapshots and reset | README 2, 3; `docs/usage.md` |
| H shared folders and mounts | README 1, 5; `docs/shared-folders.md` |
| I SSH and protection of the host | README 0, 1, 5; `docs/shared-folders.md`, `docs/claude-code.md`, `docs/agent-machines.md` (where the old text had it) |
| J push, fetch, cp | README 3, 4; `docs/shared-folders.md`, `docs/usage.md` |
| K test runs | README 6; `docs/usage.md` |
| L project configuration | README 6; `docs/configuration.md` |
| M machines from a remote | README 4; `docs/remote.md` |
| N agent machines | README 4; `docs/agent-machines.md` |
| O `setup-dev` | README 0, 2; `docs/claude-code.md` |
| P containers | README 0, 4, 5; `docs/containers.md` |
| Q prerequisites and messages | README 2; `docs/install.md` |
| R devvm's own development | README 8 (one line); `docs/developing.md` |
| S specified, proposed, text only | left out of the README, because a proposal stays out and only what is built reads as available; I165 to I171 stay in the moved documents as the old text had them (documented, not verified); I158 (no GPU for VMs) is said as a limit in README 4 |

| Variant | Where |
|---|---|
| Backend libvirt / podman / docker | README 0 (named once), 4, 5; `docs/containers.md` |
| GPU | README 4; `docs/containers.md` |
| Guest | README 4; `docs/configuration.md` |
| Shared / pushed / from a remote | README 4; `docs/shared-folders.md`, `docs/remote.md` |
| Ordinary / agent machine | README 2 (L3), 4; `docs/agent-machines.md` |
| Host family | README 2 (the basic case: Debian and Ubuntu); `docs/install.md` |
| Parts of `setup-dev` | README 2; `docs/claude-code.md` |
| libvirt connection, how devvm is run (group, `sudo`, root), container tools asked, release or candidate | `docs/install.md`, `docs/shared-folders.md`, `docs/containers.md`: left out of the README, because they are settings a first reader does not choose between |

## Coverage the other way: nothing planned without an inventory row

| Planned | Inventory row |
|---|---|
| The comparison table (README 1) | rows of `spares.md`, each naming its inventory rows |
| Getting started | I1, I2, I8, I10 to I12, I29 to I31, I41, I128, I129, I86, I62, I56, I147 |
| Everyday use | I19 to I23, I52 to I54, I57, I60, I62, I63, I86, I96 |
| Which kind of machine | I134 to I141, I42, I43, I67, I93 to I95, I109, I117 |
| What devvm does not protect | I92, I107, I66, I136, I139, I75, I82, I83 |
| Project, tests, shared computer | I104 to I106, I99, I14 |
| Help: "the repository's issues on GitHub" | **no inventory row**: the repository is on GitHub and its history cites issues there, but no text of the project says where to ask. Planned as one line; a question for the hand-over |
| The licence | `LICENSE` (MIT); no inventory row, the file is the source |
| How to cite | not planned: no `CITATION` file and no record that devvm is meant to be cited; a question for the hand-over |

## Questions for the hand-over from this step

- devvm's messages and help point to sections "in the README" by name (for example `README, "Machines in containers"`). After the move those sections are in `docs/`; README 7 lists them under the same names. Should the messages name the new files?
- Code nobody would miss in the text: none found; every area has a reader.
