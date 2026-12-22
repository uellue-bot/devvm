# Readers (step 4)

By the session (Fable 5.2), 2026-12-18. devvm has no stakeholder record (`design/` holds
`requirements.md` and `spec.md` only). The readers below come from the requirements' table of users
(written by an agent, each row with its source), the why's "for whom" and the upstream issues.
Markers as in `why.md`. The person did not confirm them (no round in this run).

| # | Reader | What they come for | Variant or area | Marker and source |
|---|---|---|---|---|
| R1 | **The first visitor**, who has not decided to read on | Whether this concerns them: what it is, whether it runs on their system, what it costs to try | the whole | `[assumed]`: a public README always has one (the skill's rule); nothing on record |
| R2 | **The reader who lives in the before** (profile below) | Running a project's services, tests or a coding agent with full rights without risking the workstation | default: libvirt VM, shared checkout | `[record]` first README (e11fd57): work "better run inside a VM than on a workstation"; profile `[assumed]` |
| R3 | Developer on several branches | A machine per branch or worktree; edits on the host, runs in the machine | VM names, shared checkout | `[answered]` commit 1b229a0 "by default one per git branch"; `[record]` requirements, users table |
| R4 | Developer with a coding agent | Claude Code in the machine with `sudo` and Docker; reviews its commits on the host | `setup-dev`, Claude token | `[answered]` 1b229a0 "VM in VM where Claude can go ham"; pull request 1 |
| R5 | Test runner (person, script, CI) | The project's tests from a known state, with their exit status | `test`, snapshots; libvirt only | `[record]` requirements, users table (5baa2a1) |
| R6 | Tester of a fixed commit, or of untrusted code | A machine that shares nothing and gets commits by push | unshared mode, `push`/`fetch` | `[record]` requirements, users table; first README |
| R7 | Developer with a long-lived machine | One machine for weeks, across branches, under its own name | `use`, `save`, `snapshot -u` | `[relayed]` requirements F1 ("user, 2026-11-04") |
| R8 | Whoever sets up agent machines (Werkstatt's user) | A machine made from a Git remote that holds nothing of the workstation, for an agent that pushes by itself | `create --from`, `--agent`, `add-work`, enrolment | `[relayed]` requirements F15, F16; pull request 25's title |
| R9 | Host owner | That projects cannot exhaust the host | site limits, `setup` | `[relayed]` requirements F10 "an upper limit for storage, CPU and RAM" |
| R10 | User without libvirt, or with a GPU job | A machine as a container; the host's NVIDIA GPUs in it | backends podman, docker; `--gpu` | `[relayed]` requirements F16 |
| R11 | User on Ubuntu or Rocky, as host or guest | That it runs there and what differs | host and guest families | `[relayed]` requirements, Operating conditions |
| R12 | A first user with their own habits (own libvirt pool, ssh connection sharing, no need for Claude) | Clear next steps and messages; parts of `setup-dev` | `setup`, `setup-dev --parts` | `[record]` modama-rdm/devvm#16, #17, #21, #23 (the account sk1p) |
| R13 | devvm's developer, person or agent | Tests, CI, the design records | "Developing devvm" | `[answered]` pull request 1 "Make sure devvm is self-hosting" |

Every variant and large area of the inventory has a reader here; the mapping per inventory area is
in `outline.md` (coverage).

## The reader who lives in the before (R2): the profile the counting uses

Not on record: `[assumed]`, and where unsure, less knowledge was taken, as the skill asks.

- **Who:** a developer or research software engineer on a Linux workstation they may use `sudo`
  on. They work on a project in a git repository whose services or tests need Docker, system
  packages or root, and maybe let a coding agent work on it.
- **What they do today:** run it directly on the workstation (their user in the `docker` group,
  `sudo apt install` as needed), or in a container made for the project (a devcontainer), or not at
  all where it needs more than a container gives.
- **What they know:** the shell, git (branches; worktrees perhaps by name), `ssh` to a server with
  a key they already have, Docker at the level of `docker run` and `docker compose up`, `apt`.
- **What they have:** a Linux x86_64 workstation with `sudo`, an SSH key, the project's checkout.
- **What they have never done:** made a virtual machine from the command line; used libvirt,
  `virsh` or `virt-install`; written cloud-init data; picked and verified a cloud image; shared a
  folder into a VM; taken or reverted a snapshot from the command line.
- **Terms they do not know:** libvirt, KVM (perhaps by name), cloud image, cloud-init, virtiofs,
  storage pool, qcow2, NAT network of libvirt, snapshot "of a domain", enrolment, agent machine.

## What the readers do not include

Readers on macOS or Windows hosts: devvm does not run there (requirements, Operating conditions).
A reader who needs a graphical desktop in the machine: nothing in the code offers one.
