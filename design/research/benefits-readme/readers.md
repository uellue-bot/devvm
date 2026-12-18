# Readers of devvm's README

Step 5 of the benefits argumentation, by the session (Claude Fable 5.2), 2026-12-18.
Not reviewed by a person; the person confirms the list in step 6.

A stakeholder record of its own does not exist. The nearest is the table "Users and
use scenarios" in `design/requirements.md`: reconstructed by an agent on 2026-11-04
(commit c9f72ab, `Co-Authored-By: Claude Opus 5.5`) and extended since, its sources the
README, commits and two entries "user, 2026-11-04". It is material, not the owner's
list. Markers as in `why.md`.

| Id | Reader | What they come for | Variant or area | Marker and source |
|---|---|---|---|---|
| R1 | **The first visitor.** Opened the repository from a link and has not decided to read on. | Whether this concerns them, in the first screen. | all | `[derived]` the README is the repository's front page |
| R2 | **The reader who lives in the before.** "A colleague who works with agents, in principle, got uncomfortable after realizing what could happen, but is not ready to become a containerization and virtualization expert." They run a coding agent on the workstation itself, in their editor, or in a devcontainer. | "A working VM where you can go ham with Claude in no time", from the link and the instructions alone. | libvirt VM (the default), shared checkout, `setup-dev` | `[answered] [stand-in]` answers 3, 4 and 7; replaces the session's derived reader |
| R2b | The same colleague without special groups or root rights on their host. | Whether they can use it at all: "that's what the containers are for". | container backends | `[answered] [stand-in]` answer 3 |
| R2c | A developer who runs their project's services and tests on the workstation or in a devcontainer and needs more than a container gives (Docker Compose, system settings). | A machine for one checkout that they can break and get back. | libvirt VM | `[record]` requirements, "Demand"; the session's first R2, kept as a reader, no longer the one who knows least |
| R3 | Developer with several branches, each in a worktree with a machine of its own; also one who keeps a machine for months. | Which machine belongs to which checkout; keeping one across branches. | names, `use`, `save` | `[record]` requirements, rows 1 and 5 ("user, 2026-11-04") |
| R4 | Developer with a coding agent in the machine (Claude Code with `sudo` and Docker), who reviews its commits on the host. | What the agent can reach; `setup-dev`. | ordinary machine, `setup-dev` | `[record]` requirements, row 2; `[answered]` commit 1b229a0, "where Claude can go ham" |
| R5 | Test runner: a person, a script or CI. | A known state, the exit status. | `test`, snapshots; libvirt only | `[record]` requirements, row 3 |
| R6 | Tester of a fixed commit, without a shared checkout. | `push`, `fetch`, `cp`. | unshared | `[record]` requirements, row 4 |
| R7 | The person who directs agents in machines of their own, and the tool that does it for them (Werkstatt). | A machine from a Git remote that holds nothing of the workstation's. | `create --from`, agent machines, `add-work` | `[record]` requirements, row 6 and F15 |
| R8 | The owner of a shared host. | Limits on what projects may take; what a machine can do to the host. | site settings, limits, privileges | `[record, quoting the owner]` requirements, F10 |
| R9 | Someone whose host has Podman or Docker but no libvirt, or who wants the host's GPU in the machine. | Whether a container is enough, and what it gives up. | container backends, `--gpu` | `[record]` requirements, F16 |
| R10 | Someone on Ubuntu or Rocky, as a host or wanting such a guest. | Whether their distribution works, and what differs. | hosts and guests | `[record]` requirements, "Operating conditions" |
| R11 | A first user who knows libvirt well and has habits of their own (own pools, SSH connection sharing). | What devvm touches and what it leaves alone. | all | `[record]` `modama-rdm/devvm#16`, `#17`, `#21`, `#23` |
| R12 | Someone who changes devvm. | Tests, the hooks, CI, where the design is. | developing | `[record]` requirements, row 8 |
| R13 | A coding agent sent into the README by one of devvm's messages ("README, \"Machines in containers\""). | The section a message names. | all | `[derived]` the help cites README sections |

## The profile of R2, the reader who lives in the before

Corrected in step 6. The session had proposed a developer who knows git, ssh and
Docker; the answer (3, `[stand-in]`): "No, that's not the one who knows least", and
"it should pass a hallway test without needing to read up on virtualization on Linux,
and without being an IT systems engineer". What they know in detail is still the
session's reading of that answer, marked where it is.

- **Knows:** git as a user (clone, branch, commit, push); a shell well enough to paste
  and run commands and read their output; a coding agent such as Claude Code, in an
  editor or a terminal; that a virtual machine is a computer inside the computer
  `[answered] [stand-in]` (3, 4). That they have an SSH key and have used `ssh`:
  `[assumed]`.
- **Has:** a Linux workstation, or a Linux host they reach through a shell; a project
  in a git checkout; an unease about what the agent can reach `[answered] [stand-in]`
  (3, 6). Whether they may use `sudo` there: not always (3: "people without special
  groups or root privileges").
- **Has never, and does not want to learn first:** libvirt, KVM, `virsh`,
  `virt-install` or virt-manager; a cloud image, cloud-init, a storage pool, virtiofs;
  how to reach into a VM and get files in and out; Docker beyond running a container;
  Podman; what "rootless", a "backend", a "guest" or a "snapshot" of a machine is
  `[answered] [stand-in]` for the first group (3, 6), `[assumed]` for the single
  terms.

## Variants and large areas without a reader on record

Filled in after the inventory and the product statement (step 3): see the end of
`product-statement.md`.
