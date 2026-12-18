# Outline and coverage of the new README

Step 9 of the benefits argumentation, by the session, 2026-12-18. Ids: arguments
(`arguments.md`), inventory areas and rows (`inventory.md`), TC the inventory's
differences between text and code.

## What moves, and where

The current README (12 645 words) is mostly reference. It moves, section by section and
unchanged except for the corrections named, to documents under `docs/`; these are **moved
and corrected, not written anew**; a later run takes them. The session moves them; the
drafter writes only `README.md`.

| New document | Sections of the current README it takes | Corrections |
|---|---|---|
| `docs/prerequisites.md` | Prerequisites | TC3: `curl` and `python3` on the host named |
| `docs/configuration.md` | Configuration; The guest's image; Project configuration; Upgrading from the version in the data management system repository | TC2: QEMU's user per host family |
| `docs/usage.md` | Usage (the commands in detail); VM names; Long-lived VMs; Without a shared checkout: push and fetch; Copying files; Test runs | TC1: the passage on `--help` outside a repository |
| `docs/shared-folders.md` | Shared folders | none |
| `docs/remote-and-agent-machines.md` | A VM from a remote; Agent machines | none |
| `docs/containers.md` | Machines in containers | TC7: `add-work` only on agent machines; TC6: the Containerfile's packages |
| `docs/claude-code.md` | Development with Claude Code | none |
| `docs/developing.md` | Developing devvm | none |

`devvm --help`, messages in `devvm` and `defaults.env`, `CLAUDE.md` and `tests/run.sh`
cite sections of the README by name: "Machines in containers", "Agent machines", "A VM
from a remote", "The guest's image", "Shared folders" (and "Shared folders are served as
you"), "Development with Claude Code", "Developing devvm", the "prerequisites". The code is
not changed in this run, so the new README keeps a heading of each of these names, with a
short whole paragraph and the link to the document. That messages point to sections of a
README is a question about the product for the hand-over.

## The sections of the new README, in the order of a reader's questions

1. **`# devvm`: the first screen** (before the second heading, at most about 250 words).
   What it is and what it is for, as the product statement's P1 and P2 say, the backends
   named once in that sentence; whom it is for (R1; W33, W24); what that reader does today
   and what devvm takes off them (F2, F3, F4/F5, F7, C1: each with its mechanism, "by
   default" where it holds for the default); then the smallest real example: `devvm
   create`, `devvm ssh`. No term of another tool's commands; "libvirt", "Podman" and
   "Docker" appear as names only.
2. **`## What it takes off you`** (the statement of need): what the reader would use
   otherwise and what each question of the first task costs there, worded as the reader's
   questions (S1 to S14 of `spares.md`, without the other tools' commands): which system
   and how big (C6), logging in (C5), the repository in the machine (C4), what the machine
   can reach (C2, F3), which one is mine (F4, F5), back to a clean state (C3, VMs only),
   removing (C7), when something stops (C9, F9). Says that the comparison was made on paper
   from the tools' own documentation. Why devvm exists, only from the owner's words (W7,
   W13, W17, W18, W33): at most three sentences, in their sense.
3. **`## A first machine`**: the smallest real path (F8, F9, F10, C8): the prerequisites
   in one line per host family with the link to `docs/prerequisites.md` (this is the
   "prerequisites" the code cites); install (three lines); `devvm setup`, with E1 (the
   question about agent machines: answer `n` for a machine that shares the checkout) and E2
   (the pool folder) where the reader meets them; `devvm create` (what it does, what it
   shows and asks: the size); `devvm ssh`; `devvm setup-dev` (E5: what it installs,
   `--parts`); then `stop`, `start`, `reset`, `destroy` in one block (F6, E4).
4. **`## What the machine can reach, and what it cannot`**: F3 with its limits, plainly:
   no forwarded ssh agent, X11 or local command (X3, X4); no credentials of the host except
   an opted-in Claude token (D3); the shared checkout is writable, git directory included
   (E3, with what follows: hooks and settings); shares served as the user (A1, with its
   scope); the machine reaches the network; a project's `.devvm/` is code that runs on the
   workstation (P6 of the inventory). What devvm is not (product statement).
5. **`## Which machine when`**: the variants. A VM (default) or a container (V1, V2, V3,
   F11, F12: a table of what each offers and what it does not); sharing the checkout or
   not (V4); a guest other than Debian 13 (V6; heading `### The guest's image` kept); from
   a remote, and agent machines (V5, F13; headings `## A VM from a remote` and `## Agent
   machines` kept as short sections); `## Machines in containers` kept as a short section.
6. **`## Shared folders`**, **`## Development with Claude Code`**: a short whole
   paragraph each, with the link (names cited by the code).
7. **`## The commands`**: the list as `devvm --help` gives it, one line each, grouped
   (F6, A2 `test`, A3 `cp`, A6 `use`), and that `devvm` without arguments prints it.
8. **`## A project's own settings`**: `.devvm/` in three lines (A4), site limits (A5),
   link to `docs/configuration.md`.
9. **`## Where the rest is`**: the list of `docs/` documents with one line each;
   `design/requirements.md` and `design/spec.md` for why it is built as it is.
10. **`## Updating`**: `devvm update`, `devvm --version`.
11. **`## Help, and how devvm is developed`**: the tracker of the repository for
    questions and bugs; `## Developing devvm` kept as a heading with two lines (tests,
    `docs/developing.md`); how it is built (with coding agents, reviewed by its owner;
    from the commit trailers: say only what the history shows).
12. **`## Licence`**: MIT, the file `LICENSE`. No section on citing: no citation file
    exists (a question for the hand-over).

## Coverage: every inventory area and variant has a place

| Area or variant | Where |
|---|---|
| I install, update, version | README 3, 10 |
| S site setup and settings | README 3 (setup), 8; `docs/configuration.md` |
| N names and selection | README 1, 2, 7; `docs/usage.md` |
| C create, wait | README 3; `docs/usage.md` |
| G guest images | README 5; `docs/configuration.md` |
| L lifecycle | README 3, 7; `docs/usage.md` |
| R snapshots and reset | README 2, 3, 7; `docs/usage.md` |
| X ssh safeguards | README 4; `docs/usage.md`, `docs/claude-code.md` |
| M shared folders | README 4, 6; `docs/shared-folders.md` |
| W push, fetch, cp | README 5, 7; `docs/usage.md` |
| T test runs | README 7; `docs/usage.md` |
| P project configuration | README 8; `docs/configuration.md` |
| F from a remote | README 5; `docs/remote-and-agent-machines.md` |
| A agent machines | README 5; `docs/remote-and-agent-machines.md` |
| K containers | README 5; `docs/containers.md` |
| D setup-dev | README 3, 6; `docs/claude-code.md` |
| U conventions and hints | README 2, 3 (as what the reader sees); not a section |
| Q developing devvm | README 11; `docs/developing.md` |
| O documents | README 9 |
| Z not built | left out of the README, because only built items read as available; Z1 (no GPU for VMs) is said as a limit in 5; the notes "not tried" stay in the moved documents |
| Backend: libvirt, Podman, Docker | README 1, 5 |
| Kind: ordinary, agent | README 3 (E1), 5 |
| Source: checkout, remote | README 5 |
| Files: shared, unshared, mounts | README 4, 5, 6 |
| Guest system | README 5 |
| Host family | README 3; `docs/prerequisites.md` |
| Size | README 3; `docs/configuration.md` |
| Parts of setup-dev | README 3 |

## Coverage: nothing planned without an inventory row

Section 1: C1, N1, L1, X3 and the product statement. 2: `spares.md` rows, each with its
inventory rows in `arguments.md`. 3: I1, I4, S1, S5, S7, A2, C1, C3, C5, X1, D1, D2, L5,
L4, R2, L9. 4: X3, X4, D3, M1, M6, M10, P6. 5: K1, K3, K9, K10, C16, W1 to W3, G1, G2,
F1, F3, A1, A7. 6: M1, M4, D1, D3. 7: the usage text (O2). 8: P1 to P4, S10. 9: O1, O4.
10: I5, I7. 11: Q1, Q3, Q6. 12: the file `LICENSE` (no inventory row: a finding against
the inventory, which lists no licence). Contact (section 11): the repository's tracker; no
inventory row and no line in the current text.

## Code nobody would miss in the text (questions for the hand-over, not padding)

- The upgrade path from the data management system repository
  (`~/.config/modama-devvm/site.env`): still needed?
- `DEVVM_NEXT_HINTS`, `tools/image-entry`, the end-of-support guard of the image table:
  for maintainers; in `docs/` only.
