# Readers (step 4): devvm's README

By the session (Fable 5.2), 2026-12-18. A proposal until the owner confirms it in the round of step 6; changes from their answers are at the end.

devvm has no stakeholder record (`design/stakeholders.md` does not exist). The readers below come from the table "Users and use scenarios" in `design/requirements.md` (an agent's reconstruction of 2026-11-04, extended by later agent commits), from the why's "for whom" (`why.md`, W16, W17) and from the code's variants. Markers as in `why.md`.

| Id | Reader | What they come for | Marker and source |
|---|---|---|---|
| R1 | **The first visitor**: someone who followed a link to the repository and has not decided to read on | whether this concerns them, in the first screen | `[derived]` the text is public (`frame.md`) |
| R2 | **The reader who lives in the before**: a developer on a Linux workstation who runs a project's services, Docker-based tests or a coding agent directly on that workstation or in a devcontainer | a place where that work cannot damage the workstation, without learning a virtualisation stack | `[assumed]` the profile below; the before is W2 to W4 of `why.md` |
| R3 | Developer on several branches in parallel, each in a git worktree with a machine of its own | one machine per branch, the checkout edited on the host | `[record]` requirements, users table; `[answered]` W9 ("by default one per git branch") |
| R4 | Developer with a coding agent in the machine, with `sudo` and Docker there, who reviews its commits on the host | the agent free in the machine, the host out of its reach | `[record]` requirements, users table; `[answered]` W9 ("where Claude can go ham") |
| R5 | Test runner (a person, a script, CI) | the project's tests from a known state, with their exit status | `[record]` requirements, users table (5baa2a1) |
| R6 | Tester of a fixed commit, with a machine that shares nothing and gets commits by push | `push`, `fetch` | `[record]` requirements, users table |
| R7 | Developer with a long-lived machine, kept across branches under a name of its own | `use`, `save`, `snapshot -u` | `[relayed]` requirements, F1 ("[user, 2026-11-04]") |
| R8 | The person who runs agent machines: machines made from a Git remote, with nothing of the workstation, in which an agent works and pushes by itself | `create --agent --from`, `setup-dev` with an enrolment, `add-work` | `[record]` requirements, users table and F15; `[relayed]` W17 (the owner's own use) |
| R9 | Owner of a shared host, who limits the size of machines | the site's limits | `[record]` requirements, users table (00393ca) |
| R10 | Someone whose host has no KVM or libvirt, or who needs the host's GPU in the machine | the container backends, `--gpu` | `[derived]` commit 05370d4 ("Without libvirt's prerequisites, devvm still works with Podman or Docker"); no record names this reader |
| R11 | Someone who develops devvm itself | the tests, CI, the self-hosting set-up | `[record]` requirements, users table; `[answered]` W10 |
| R12 | A user of the predecessor inside the data management system repository | what changed | `[record]` README, "Upgrading from the version …" |

## The profile of the reader who lives in the before (R2)

Marked "not on record": no text describes this reader; when unsure, less knowledge was taken.

- **Knows:** git (branches, clone, push; perhaps worktrees), a shell, `ssh` with a key of their own, Docker and Docker Compose as a user, installing packages with `sudo apt` or `dnf`. May have used a devcontainer through an editor.
- **Has:** a Linux workstation (Debian, Ubuntu or Rocky) with administrator rights and hardware virtualisation; a project in a git repository.
- **Has never:** used libvirt, `virsh`, `virt-install` or QEMU directly; written cloud-init user data; chosen or verified a cloud image; set up virtiofs or any folder shared between a host and a virtual machine; managed snapshots of a virtual machine; made a storage pool or thought about which user must be able to read it.
- **Does not know the words:** libvirt, KVM (beyond the name), cloud-init, qcow2, virtiofs, storage pool, NAT network of a hypervisor, rootless Podman.

## Readers per variant and large area

| Variant or area | Reader |
|---|---|
| Backend libvirt (the default) | R2, R3, R4, R5 |
| Backends Podman and Docker; `--gpu` | R10; R8 (an agent machine may be a container) |
| Shared checkout (the default) | R2, R3, R4 |
| Unshared, with `push` and `fetch` | R6 |
| A machine from a remote (`create --from`) | R8 |
| Agent machines | R8 |
| Guests Debian, Ubuntu, Rocky; hosts of each family | R5 (tests on several distributions), R9; no record names a reader for a guest of its own choice |
| Snapshots, `reset`, `save` | R5, R7 |
| `test` | R5 |
| `cp` | R6, R8 (machines that share nothing) |
| `setup-dev` (Claude Code and plugins in the machine) | R4 |
| Project configuration (`.devvm/`) | R3, R5, R11 |
| The site's settings and limits | R9 |
| Developing devvm | R11 |
| Upgrading from the predecessor | R12 |

## After the round

The answers (`answer-1.md`, by a stand-in for the owner; `why.md`, A12 and A13) correct the first reader. **This section holds over the table and the profile above**; the walker, the drafter and the first reader get the profile below.

**R2, the reader who lives in the before**, `[answered]` `[stand-in]`: "a colleague who works with agents, in principle, got uncomfortable after realizing what could happen, but is also not ready to become a containerization and virtualization expert. So the agent comes first, not services and Docker tests. I'd not assume much Docker knowledge either: novice users." They run a coding agent directly on their workstation today ("bare metal"). Others the first screen must reach: "pretty much everyone at the institute who would otherwise run bare metal agents."

The profile, counted against in steps 7 and 12 (`[answered]` `[stand-in]` where quoted, otherwise `[assumed]`, taking less):

- **Knows:** git as a user (clone, branch, commit, push); a shell well enough to follow commands from a text; a coding agent such as Claude Code in an editor or a terminal; installing packages with `sudo apt install` when told the line. Has an SSH key or can make one when told how.
- **Has:** a Linux workstation, possibly shared with colleagues, or a remote Linux computer reached through a shell; administrator rights are not certain (A14: "people without special groups or root privileges"); a project in a git repository.
- **Has never:** set up a virtual machine with libvirt (at most clicked through a graphical manager once); used `virsh`, `virt-install` or cloud-init; written a devcontainer configuration; shared a folder into a virtual machine; taken a snapshot; cleaned up containers by their ids.
- **Knows little of:** Docker (may have run `docker compose up` from a project's instructions).
- **Does not know the words:** libvirt, KVM, cloud-init, cloud image, qcow2, virtiofs, storage pool, NAT network, rootless container, backend (in this sense), snapshot (of a machine) is guessable.
- **What they want after ten minutes** (A13): "a working VM where they can go ham with Claude."

**R4** (developer with a coding agent in the machine) is the same person as R2 once they use devvm. **R3, R5, R6** (branches in parallel, test runs, a fixed commit) remain readers of the body and of the reference documents, not of the first screen: "the agent comes first, not services and Docker tests." **R10** now has first-hand words (A14): someone who wants "to go easy on RAM", to use the host's GPU and keep sharing it, or has no "special groups or root privileges".

Not answered: who reads about the unshared machine and the agent machine, and when one takes them (`why.md`, "The variants"). The `[record]` readers R6 and R8 stand.
