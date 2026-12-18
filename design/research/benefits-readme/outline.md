# Outline of the new README, and its coverage

Step 9 of the benefits argumentation, by the session (Claude Fable 5.2), 2026-12-18.
Not reviewed by a person.

## Two documents

- **`README.md`**, written anew: the first screen, then the sections below. Each area
  keeps a section with what it is for, its commands and its limits in a few lines, and
  a link to its part of the reference.
- **`docs/reference.md`**: every option, refusal and measurement, per area. It is the
  old README from "Prerequisites" on, carried over as it was, with a new opening and
  three corrections where the inventory found it wrong against the code (D1: help
  outside a repository works; D2: Enter makes the VM at `create`'s question; D3:
  the lint fails without shellcheck). The person left the split to the session
  (answer 2, `[stand-in]`: "your call"). One file, not one per area: the old
  section names stay valid as anchors, and nothing had to be rewritten that no step
  of this run checks. It is **not** written anew and was **not** put to the fact
  checkers as a whole; the hand-over says so.

devvm's messages name README sections: "Machines in containers" (8 times), "Agent
machines" (4), "The guest's image" (2), "Development with Claude Code" (2), "Shared
folders" (2), and "see README" for `DEVVM_TEST_COMMAND`. The README keeps a heading of
exactly each of these names, so that a message still leads to a section, and that
section leads on to the reference.

## The first screen

In this order, in few words, for R2 (the colleague who works with agents and is not a
virtualisation expert); no term they lack without its explanation:

1. What devvm is, as the product statement says it: one command sets up a working
   machine for a git checkout, with the project's dependencies, Claude Code by a
   second command, and commands to manage the machine by name. The variants in one
   sentence: a virtual machine by default, or a container with Podman or Docker.
2. Whom it is for: someone who lets a coding agent work on their code and does not
   want to become an expert in virtual machines or containers first (W17).
3. What that reader does today and what devvm takes off them (W1, W2, W3, W9, W21;
   the first rows of `spares.md`), each with its mechanism: A1 (what is out of the
   agent's reach, and by which defaults), A2 (one command to a machine that works),
   A6 (names instead of ids).
4. How to try it: the three commands of the installation and `devvm create`, or the
   link to "Getting started" directly below.

Why devvm exists is said once, from W5, W9 and W13, as its author's reason, and marked
in the draft's notes as resting on `[stand-in]` answers.

## The sections, in the order of a reader's questions

| # | Section (heading) | The reader's question | Must cover | Pressure points | Inventory areas |
|---|---|---|---|---|---|
| 1 | (opening, no heading) | What is it, and is it for me? | as above | A1, A2, A6 | — |
| 2 | Without devvm, and with it | What would I do otherwise, and what does it take off me? | The four ways before (agent on the workstation, devcontainer, a VM by hand, a container by hand) and, per question the task poses, how devvm settles it: a short table from `spares.md`, its counts labelled "on paper" | spared events (section 2 of `arguments.md`), A5, A11 | CRE, SSH, SHR, NAME |
| 3 | Getting started | Can I try it now? | Prerequisites for Debian and Ubuntu in one line each, with the link for Rocky and the special cases; installation (three commands); `devvm setup`; `devvm create` and what it asks and prints; `devvm ssh`; `devvm setup-dev` and starting `claude`; `devvm reset`, `devvm destroy`. "You" is used here. | A2, A3, A4, A11 | HOST, INST, SET (setup), CRE, DEV, CLI |
| 4 | Which machine when | Which variant, when? | A table: VM or container (V1, V2, A7, A8, A9, A10); ordinary or agent machine (V3); from a checkout or from a remote (V4); shared or unshared (V5); the guest (V6); parts of `setup-dev` (V7). Per row what it is for, what it gives up, the option. | A7 to A10, V1 to V7 | CTR, AGT, FROM, GIT, IMG |
| 5 | What devvm does not protect, and does not do | What does it not do? | The shared checkout is in the machine's reach (I-SHR-14); a container shares the host's kernel and Docker's daemon runs as root (I-CTR-9); a project's `.devvm/` is code that runs on the workstation (I-PROJ-4); the Claude token and `ssh -A` on opt-in; where shared folders are not served as the user (I-SHR-5); only Linux x86_64 hosts; mounts fixed at `create`; what is not built (GPU for VMs). | (fear only here, paired with what devvm does) L5 | SHR, CTR, PROJ, SSH, OPEN |
| 6 | Everyday commands (heading "Usage") | How do I do each thing? | `ls`, `status`, `start`, `stop`, `save`, `snapshot`, `reset` (lists unpushed work and asks), `destroy`, `prune`, `ip`, ports | A5 | LIFE, SNAP |
| 7 | Machine names | | one per branch or worktree, `-n`, `use`, long-lived machines | A6 | NAME |
| 8 | Shared folders | | the shared checkout, worktrees, `DEVVM_MOUNTS`, served as the user and where not | L5, A3 | SHR |
| 9 | Without a shared checkout: push and fetch | | `DEVVM_SHARE_WORKSPACE=0`, `push`, `fetch` | V5 | GIT |
| 10 | Copying files | | `devvm cp`, as `docker cp` | L4 | CP |
| 11 | A VM from a remote | | `create --from`, the trust question | L3, V4 | FROM |
| 12 | Machines in containers | | `--backend`, what is refused, `--gpu`, what a container widens | A7, A8, A9, L1 | CTR |
| 13 | Agent machines | | `create --agent --from`, what never goes in, the enrolment, `add-work` | L2, V3 | AGT |
| 14 | Development with Claude Code | | `setup-dev`, its parts, the token on opt-in and what a machine can do with it | A4, V7 | DEV |
| 15 | Test runs | | `devvm test`, `DEVVM_TEST_COMMAND` | ranked rest | TEST |
| 16 | Configuration (with "The guest's image") | | the four layers, the site's limits, `devvm setup`, `--image` and the six short names | V6, ranked rest | SET, IMG |
| 17 | Project configuration | | `.devvm/config.env`, `provision.sh`, `commands.sh`, `devvm init` | A3 | PROJ |
| 18 | Installing a fixed version, updating | | `update`, `version`, `--version`; `werkstatt-update` named as another tool's (D9) | | INST |
| 19 | Developing devvm | How is it developed? | the tests in one block, the hook, CI on pull requests, `design/`; link to the reference | | QA |
| 20 | Licence | | MIT, `LICENSE` | | — |

Sections 6 to 17 are short: what it is for in a sentence or two, the commands, the
limit that matters, the link to the reference.

## Coverage: from the inventory to the text

| Inventory area (rows) | Section |
|---|---|
| INST (6) | 3, 18 |
| SET (11) | 3 (setup), 16 |
| NAME (8) | 7; first screen (A6) |
| HOST (7) | 3 (prerequisites); the per-distribution detail in the reference. I-HOST-6: Ubuntu 22.04 is named as tried in unit tests only (D4) |
| CRE (16) | 2, 3; I-CRE-6, I-CRE-14 (parallel creates, the restart of Rocky guests): left out of the README, because a reader does not meet them as a choice; in the reference |
| IMG (8) | 4, 16 |
| LIFE (9) | 6 |
| SNAP (6) | 6 |
| SHR (14) | 5, 8; the mechanics of virtiofsd, AppArmor and the pool's checks in the reference |
| SSH (7) | first screen (A1), 3, 5; I-SSH-5, I-SSH-6: left out of the README, in the reference |
| GIT (3) | 4, 9 |
| CP (4) | 10 |
| TEST (4) | 15 |
| DEV (5) | 3, 14 |
| PROJ (4) | 5, 17 |
| FROM (7) | 4, 11 |
| AGT (10) | 4, 13 |
| CTR (9) | 4, 5, 12 |
| CLI (5) | 3 (each command names the next); otherwise left out, because the conventions show in use; in the reference |
| QA (5) | 19 |
| OPEN (9, not built) | 5 names GPU for VMs as not built; the others stay out: proposals |

| Variant | Section |
|---|---|
| Backend: libvirt, Podman, Docker | first screen (one sentence), 4, 12 |
| Kind: ordinary, agent | 4, 13 |
| From a checkout, from a remote | 4, 11 |
| Shared, unshared | 4, 8, 9 |
| Guest: six names, URL, OCI reference | 4, 16 |
| GPU | 4, 12 |
| Parts of `setup-dev` | 4, 14 |
| Host: Debian, Ubuntu, Rocky | 3, with the reference |

Jobs of the old text (the frame's table): what it is (1), prerequisites (3),
installing and updating (3, 18), first steps (3), settings (16), reference per area
(6 to 17 and `docs/reference.md`), upgrading from the version in the data management
system repository (left out of the README, because it concerns VMs made before
2026-11-03; kept in the reference), developing (19). New: the licence (20). Where to
report a problem: left out, the person has not decided (answer 2).

## Coverage: from the text to the inventory

Nothing is planned without a row: every section names its areas above. Three planned
passages rest on something other than an inventory row:

- Section 2, the ways before: `spares.md`, each step with its source in the other
  tool's own documentation.
- The sentence on why devvm exists: `why.md`, W5, W9, W13 (`[answered] [stand-in]`).
- Section 20: the file `LICENSE`.

## Questions for the hand-over: code nobody would miss in the text

- "Upgrading from the version in the data management system repository": a question
  about the text, not the code (the code no longer reads the old settings file): is
  the section still needed by anyone?
- `devvm ls -a`: "still taken and changes nothing" (requirements F16). Still needed?
