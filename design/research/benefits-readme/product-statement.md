# Product statement of devvm

Step 5 of the benefits argumentation, by the session (Claude Fable 5.2), 2026-12-18, at
f9c3479. Not reviewed by a person; the owner confirms or corrects it at the hand-over.
Sources: the code (`devvm`, `defaults.env`, `images`; `file:line`), `./devvm --help` (run),
`variants.md` (a sub-agent's list from the code alone, Claude Sonnet 5.5), and `why.md`
for the purpose (W numbers, all `[answered]`).

## The statement

- **P1** devvm is one command that makes and manages a separate machine for working on a
  git repository: by default a virtual machine (libvirt/KVM), or a container run by Podman
  or Docker. (`devvm:1462` the help; `defaults.env:33` `DEVVM_BACKEND=libvirt`;
  `devvm:3894` `create_backend`; W20 "drive libvirt, podman and docker with just one
  command")
- **P2** It is for letting a coding agent, or one's own tests and services, work freely in
  there, with what could do more damage than one is willing to absorb kept out of reach,
  and without having to become an expert in virtualisation or containers first. (W13, W19,
  W24, W33; the mechanisms: no agent forwarding, X11 or local command on any connection,
  `devvm:1420`; an ordinary machine shares the checkout and what `DEVVM_MOUNTS` names and
  nothing else, `defaults.env:64-67`; an agent machine shares nothing, `devvm:1482` help)
- **P3** `devvm create`, run in a checkout, downloads a system image (for a VM a pinned build
  checked against its sha256; for a container the distribution's image by its tag), makes the
  machine, shares the checkout into it at `/workspaces/<folder>`, sets up a user and the
  ssh login, waits until it is ready and, for a VM, takes the snapshot "clean";
  `devvm ssh` logs in, in the workspace. (`devvm:1482-1510` help; `images:18-23` with
  sha256; `defaults.env:49,67`)
- **P4** The machine of a checkout has a readable name, after the project and the branch;
  every command acts on it unless another is named, and `devvm ls` lists every machine
  with its backend and marks this checkout's. (help, first lines and `ls`; `devvm:5453`)
- **P5** It manages the machine's whole life with the same commands for every backend:
  `status`, `start`, `stop`, `cp`, `destroy`, `prune`; for a VM also `save`, `snapshot`,
  `reset` to a snapshot (after listing unpushed work in the VM); `test` runs the project's
  tests, for a VM from a known state, for a container with `--no-reset`. (Corrected after
  the fact checks of step 11, as were P3 and the table's first row. help; `devvm:5035` `cmd_reset`, `devvm:6064`)
- **P6** `devvm setup-dev` installs Claude Code in the machine with the git identity and,
  unless parts are left out, a set of skills and tools. (help; `devvm:6471`)

## The variants

| Axis | Values, default first | What each offers that the others do not | Source |
|---|---|---|---|
| Backend | libvirt VM; Podman container; Docker container | VM: a kernel of its own, full root, Docker inside, snapshots, `reset`, `save`, `test` with a reset. Container: `--gpu` (the host's NVIDIA GPUs, shared), no libvirt needed; Podman runs as the user without root or a special group, and only there (or with Docker's ids mapped) may a container share a folder writable; "less RAM" is the owner's reason (W40), the code sets the same memory limit. Not for containers: snapshots, `reset`, `save`; `--gpu` is refused for libvirt | `defaults.env:30-33`; `devvm:3894`, `devvm:4403`; W39, W40 |
| Kind of machine | ordinary; agent machine (`create --from REMOTE --agent`) | Agent machine: shares nothing, gets no forwarded agent, git identity or shared Claude token; `setup-dev` runs the site's enrolment in it | help (`create --from`); `devvm:4369`; W42 |
| Where the project comes from | the checkout of the current folder; a Git remote (`create --from`, with `-n`) | From a remote: no checkout on the workstation; asks once whether the remote's `.devvm/` is trusted | help; `variants.md` |
| How the files get in | checkout shared read-write (`DEVVM_SHARE_WORKSPACE=1`); nothing shared, commits by `push` and `fetch` (`=0`); more folders and volumes by `DEVVM_MOUNTS` | Unshared: the machine can change nothing in the host's checkout | `defaults.env:64-67`; help (`push`, `fetch`) |
| Guest system | `debian:13`; `ubuntu:22.04`, `24.04`, `26.04`; `rocky:9`, `rocky:10`; a cloud image's URL with checksum (VM) or an OCI reference (container) | the project's own target system | `images:18-23`; `defaults.env:49`; `devvm:1226`, `devvm:4033` |
| Host | Linux, x86-64; messages and install lines per family (Debian, Ubuntu, Rocky and the like) | | `devvm:54` `host_family`; `images` (amd64 and x86_64 builds only) |
| Size | 8 CPUs, 16 GB RAM, 80 GB disk; site-wide caps, empty by default | | `defaults.env:11-13` |
| Parts of `setup-dev` | git, screenshots, claude, kaizen, mattpocock, openspec (all); `--parts` | | help (`setup-dev`) |

The top-level commands (27, as `./devvm --help` lists them and `variants.md` found them):
`setup`, `init`, `update`, `version`, `--version`, `help`, `ls`, `use`, `create`, `wait`,
`ssh`, `cp`, `ip`, `status`, `start`, `stop`, `save`, `snapshot`, `reset`, `test`,
`destroy`, `images`, `prune`, `setup-dev`, `add-work`, `push`, `fetch`; and a project's own
commands from `.devvm/commands.sh`. Other entry points: `install.sh`.

**Lists compared:** the sub-agent's axes and the table agree. It lists four more axes that
are settings, not variants a first reader chooses between (the libvirt connection and
network; ssh switches; the layers of settings; the CI matrix); they stay in the inventory.
It notes that whether devvm serves shared folders itself depends on a check at run time
(`devvm:2255` `own_virtiofsd`): a condition of the host, said in the body where shared
folders are described.

## What it is not

- Not a sandbox for the agent's network: the machine reaches the network. `[derived]`
  (no setting of the code limits it; to be confirmed by the inventory)
- Not a replacement for a devcontainer's editor integration: the way in is ssh. (P3)
- Not for hosts other than Linux on x86-64. (table)
- A container is a weaker separation than a VM: it shares the host's kernel, and Docker's
  daemon runs as root. (README "Machines in containers", to be verified by the inventory)
- A shared checkout is writable from the machine: what runs there can change the checkout
  and, for a linked worktree, the main repository's git directory. (commit 3dda4e5)

## Where it differs from the current text and the records

| Where | It says | The statement | Explained by |
|---|---|---|---|
| README, first sentence | "libvirt/KVM virtual machines for development and tests" | a VM by default, or a Podman or Docker container | 05370d4 (2026-12-15) added the two backends; the opening was not changed |
| `devvm:2`, the script's first comment | "disposable libvirt/KVM development VMs, one per git branch or worktree" | as above; and a VM lives as long as wished | 05370d4; d2c34a5 ("A colleague read "disposable" ... as short-lived") |
| `CLAUDE.md`, first line | "Bash tool for disposable libvirt/KVM development VMs" | as above | same |
| README, opening | "Like a devcontainer, but a whole machine" | says what it is without the comparison; the reader may not know a devcontainer (R1) | the tone: write for the reader who knows least |
| README, opening | names the purpose as Docker Compose, privileged containers, kernel settings | the purpose is the owner's (P2): an agent let loose behind barriers, without becoming an expert; the README's list is the case of reader R2 | `owner-notes.md`, 2026-12-18 |
| `design/requirements.md`, Demand | the same list as the README | as above | reconstructed by an agent from the README (c9f72ab) |
| The repository's description on GitHub | not read: no command allowed in this run reads it | | |
| README | agent machines and `create --from` come late (section 13 of 18) | a variant named in the statement | 433fce8, ea69005 (2026-12-08) |
