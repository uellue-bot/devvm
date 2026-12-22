# Outline and coverage (step 9)

By the session (Fable 5.2), 2026-12-18. The sections follow a reader's questions; detail grows
downward, and a reader can stop after each with something whole. Argument ids are those of
`arguments.md`, inventory ids those of `inventory.md`, S-rows and E-events those of `spares.md`.

## The README's sections

| # | Heading | The reader's question | Must cover | Arguments |
|---|---|---|---|---|
| 0 | `# devvm` (the first screen, about 250 words, up to the second heading) | What is it called, what is it, is it for me? | The product statement in one sentence with the variants named once (a libvirt/KVM virtual machine by default, or a Podman or Docker container); whom it is for (the reader of `readers.md`, R2, in plain words); what that reader does today (on the workstation, or in a container made for the project) and what devvm takes off them, each with its mechanism, claims of the default marked "by default"; then the smallest real example (`devvm create`, `devvm ssh`, `devvm reset`, `devvm destroy`) or a pointer to the first steps. No motive of the author's beyond what `why.md` carries as `[answered]`, `[relayed]` or `[record]`. No term of another tool, none of devvm's own unexplained | A2+A4, A18+A12, A1, A5 |
| 1 | `## What devvm settles` | What problem does it solve, and what would I use otherwise? | The statement of need as a table of the reader's questions from `spares.md` (S1 to S8, S10, S12 to S15): what they would have to do without devvm (worded as what to find out, decide and do, not as other tools' commands), and how devvm settles it, with the scope (VM, by default). Below it, plainly, what devvm does not settle (S9, S11) with a link to section 3. Says that the comparison was made on paper against Docker's, the devcontainer command's and libvirt's own documentation, and links `design/research/benefits-readme/spares.md` | A19 to A28, A13 |
| 2 | `## A first machine` | How do I get it running? | Hosts it runs on (Linux x86_64: Debian, Ubuntu, Rocky; inventory difference 3 for Ubuntu 22.04); the install lines for Debian and Ubuntu and the link for the rest; clone and `install.sh`; `devvm setup` with what it asks, and the three places a first user stops, each where they meet it: the prerequisites named when missing (E1), the pool folder (E2), the question about agent machines whose Enter means yes on a first run (E3: answer `n` for a machine with the checkout shared); with Docker or Podman and no libvirt, `setup` offers containers (E1b); `devvm create` in a checkout: what it shows (the size, what it shares) and that it returns when the machine is ready; `devvm ssh`; `devvm reset`; `devvm destroy`. "You" is allowed here. Real commands; output only as a marked sketch or from the code's messages | A17, A24, A25, A26, A23, A27 |
| 3 | `## What the machine can reach, and what it cannot` | What does it protect, and what not? | No credentials and no forwarded agent (A18, A12; the exceptions: the opt-in Claude token, the git name and e-mail); the shared checkout is writable from the machine, `.git` and its hooks included (E5), and `reset` does not revert it (S12); root in the machine and files in shared folders, with the scope of A13; what the machine reaches on the network is libvirt's default network and is not restricted by devvm (S11); a project's `.devvm/` is code that runs on the workstation (N4); the host key of an ordinary machine stays after `destroy` (E6); the AppArmor rule (E4) by link | A18, A12, A13, A30 |
| 4 | `## Which machine when` | Which variant do I take? | One table or short list per axis of the product statement: a virtual machine or a container (A29, A9); the checkout shared, unshared with `push` and `fetch`, or a machine from a Git remote (A30, A31); an ordinary or an agent machine (A16); the guest system (A10); one machine per branch, or one kept under its own name (A1, A14). Under it, a short `###` section for each name that devvm's messages point to, each three to six lines with a link to its document: `### Shared folders`, `### The guest's image`, `### A VM from a remote`, `### Machines in containers`, `### Agent machines`, `### Development with Claude Code` (A3, A34). When to take a container or a VM is said from what each offers; no preference of the owner's is on record | A29, A9, A30, A31, A16, A10, A1, A14, A3, A34 |
| 5 | `## Day to day` | What else will I use? | In a few lines each, with the link: stopping, saving and starting (A14); snapshots and `snapshot -u` (A7); `devvm test` (A32); the project's `.devvm/` (A33); `devvm cp` (A15); the site's limits (A6); keys with a passphrase (A8); `devvm ls`, `-n` and `use` (A28). `devvm --help` as the list of all commands | A6, A7, A8, A14, A15, A28, A32, A33 |
| 6 | `## Where the rest is` | Where is the reference? | A table of the documents under `docs/` with one line each | |
| 7 | `## Help, development, licence` | Where do I get help, how is it developed, how do I cite it, what is the licence? | Help: the repository's issues (`https://github.com/modama-rdm/devvm/issues`; source: users filed there and the owner answered, modama-rdm/devvm#16). `### Developing devvm`: `tests/run.sh`, the hooks, the design records, link to `docs/developing.md` (the heading stays because `tests/run.sh:15` names it) (A35). Upgrading from the version in the data management system repository: link. Citing: left out, the repository has no citation file (a question for the hand-over). Licence: MIT, `LICENSE` | A35 |

## Documents split off

Each is the current README's section, **moved and corrected, not written anew** (a later run takes
them): the copies under `docs/` were made unchanged in commit dab9e9f. To correct in them: the first
heading becomes the document's title; links between sections point to the right file; and the
inventory's differences between text and code (its section "Differences between the texts and the
code", items 1, 2, 5, 7, 9 as far as they lie in a moved section).

| Document | From the current README | 
|---|---|
| `docs/installation.md` | Prerequisites, Installation |
| `docs/configuration.md` | Configuration, The guest's image |
| `docs/commands.md` | Usage |
| `docs/shared-folders.md` | Shared folders |
| `docs/names.md` | VM names, Long-lived VMs |
| `docs/push-fetch.md` | Without a shared checkout: push and fetch |
| `docs/copying.md` | Copying files |
| `docs/from-remote.md` | A VM from a remote |
| `docs/containers.md` | Machines in containers |
| `docs/agent-machines.md` | Agent machines |
| `docs/claude-code.md` | Development with Claude Code |
| `docs/project.md` | Test runs, Project configuration |
| `docs/upgrading.md` | Upgrading from the version in the data management system repository |
| `docs/developing.md` | Developing devvm |

## Coverage: every inventory area and variant has a place

| Inventory area | In the README | Document |
|---|---|---|
| A Installation and updates | section 2 (install); `update`, `--version` by link | `docs/installation.md` |
| B Site setup and settings | section 2 (`setup`, E1 to E3); section 5 (limits) | `docs/configuration.md` |
| C Creating a machine and its guest | sections 1, 2; 4 (`### The guest's image`) | `docs/configuration.md`, `docs/commands.md` |
| D Names and addressing | first screen (A1); sections 4, 5 | `docs/names.md` |
| E Lifecycle, snapshots and reset | sections 1, 2, 5 | `docs/commands.md`, `docs/names.md` |
| F Shared folders and mounts | sections 1, 3; 4 (`### Shared folders`) | `docs/shared-folders.md` |
| G Moving commits and files | sections 4, 5 | `docs/push-fetch.md`, `docs/copying.md` |
| H SSH and protection of the host | first screen, sections 1, 3 | `docs/commands.md`, `docs/claude-code.md` |
| I Test runs | section 5 | `docs/project.md` |
| J Development setup (`setup-dev`) | section 4 (`### Development with Claude Code`) | `docs/claude-code.md` |
| K A machine from a Git remote | section 4 (`### A VM from a remote`) | `docs/from-remote.md` |
| L Agent machines | section 4 (`### Agent machines`); section 2 (E3) | `docs/agent-machines.md` |
| M Machines in containers | first sentence; section 4 (`### Machines in containers`) | `docs/containers.md` |
| N Project configuration | sections 3 (trust), 5 | `docs/project.md` |
| O Messages and conventions | section 2 (next steps, A17) | left out as a topic: a reader meets it by using devvm |
| P Habits of the project | section 7 | `docs/developing.md` |

| Variant (product statement) | Place |
|---|---|
| Backend: libvirt, podman, docker | first sentence; sections 1 (scope), 4 |
| Guest system | section 4, `### The guest's image` |
| Host system | section 2; `docs/installation.md` |
| Checkout shared, unshared, from a remote | first screen (default); sections 3, 4 |
| Ordinary or agent machine | sections 2 (E3), 4 |
| Which machine a command acts on | first screen; sections 4, 5 |
| Size | sections 1, 2, 5 |
| Settings layers | section 5 by link; `docs/configuration.md` |
| `setup-dev` parts | section 4, `### Development with Claude Code` |
| What a project adds | section 5 |

Left out of the README on purpose, each in its document: every setting's name and default
(`docs/configuration.md`), each host's particulars (SELinux, AppArmor, Docker's firewall, Ubuntu
24.04's snapshots: `docs/installation.md`, `docs/shared-folders.md`), the rules of `cp`, the
enrolment interface, the container image's contents.

## Coverage: nothing is planned without an inventory row

| Planned | Inventory rows, or other source |
|---|---|
| First screen | C1, C9, C18, D1, F1, H2, H9, M1; product statement |
| Section 1 | the S-rows of `spares.md` with B13, C3, C4, C6, C9, C18, E4, E6, E8, E9, E11, F1, F6, H1, H6 |
| Section 2 | A1, A3, B1, B3, B4, B5, B6, B13, C1, C3, F4, E4, E8, E11, L2, H6 |
| Section 3 | H2, H3, H9, F1, F6, F7, F8, M7, N4, E11, F11, J3; S9 and S11 are "not settled by the product" |
| Section 4 | M1, M5, M8, M9, M10, M12, G1, G2, G4, K1, K2, L1, L4, L10, C4, C5, D1, D3, J1, J2, J3 |
| Section 5 | E1, E2, E3, E6, I1, N1, N2, N3, G6, B9, H8, D4, D2, O1 |
| Section 7: help | no inventory row: the tracker's use is the source (modama-rdm/devvm#16); a question for the hand-over |
| Section 7: developing, licence | P1 to P6, N5; `LICENSE` (no inventory row: the file itself) |

## Code nobody would miss in the text

Questions for the hand-over, not reasons to pad: `devvm ls -a` (still taken, changes nothing,
inventory D4); the old setting names that stop `create` (B15); `docs/upgrading.md` (the version in
the data management system repository: is anyone still upgrading from it?).
