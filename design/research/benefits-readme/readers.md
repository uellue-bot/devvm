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
| R2 | **The reader who lives in the before.** A developer on a Linux workstation who runs their project's services and tests on the workstation itself or in a devcontainer, or lets a coding agent work there. | A machine for one checkout that they can break and get back. | libvirt VM (the default), shared checkout | `[derived]` from the requirements' "Demand"; profile below, not on record |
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

Not on record: the session's reading, to be corrected by the person in step 6.

- **Knows:** git, branches and worktrees; a shell and `ssh` with a key; Docker and
  Docker Compose as a user; what a virtual machine is; perhaps a devcontainer in an
  editor.
- **Has:** a Linux x86_64 workstation where they may use `sudo`; a project in a git
  checkout.
- **Has never:** made a libvirt VM from a cloud image; written cloud-init user data;
  used `virsh` or `virt-install`; heard of virtiofs, a storage pool or a backing file;
  set up SSH host key checking for a machine they made themselves; thought about what
  root in a guest can leave in a shared folder.

## Variants and large areas without a reader on record

Filled in after the inventory and the product statement (step 3): see the end of
`product-statement.md`.
