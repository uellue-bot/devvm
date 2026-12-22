# Product statement (step 5)

By the session (Fable 5.2), 2026-12-18, from the code and the help; compared with `variants.md`
(a sub-agent's list from the code alone, made without the inventory and without this file). Not
confirmed by the person (no round in this run).

## The statement

**devvm is a command-line tool that gives a git checkout a Linux machine of its own on the same
workstation: by default a libvirt/KVM virtual machine, or on request a Podman or Docker container,
with the checkout shared into it and a login over SSH.** [`devvm --help`: `create`, `ssh`, `ls`
"with its backend (libvirt, podman, docker)"; `devvm:3894-3906` (the backend), `defaults.env`
(`DEVVM_SHARE_WORKSPACE=1`)]

One command (`create`) downloads and verifies the system image, makes and starts the machine, waits
until it is set up and, for a virtual machine, takes a snapshot named "clean" that `reset` returns
to; further commands log in, copy files, stop, save, list and remove machines, and run the
project's tests from a snapshot. [`devvm --help`]

**What it is for** is left out of the statement: the why has no first-hand or relayed line that
says it. The lines on record are an agent-co-written commit message, "to run the deploy/ services
and Docker-based tests isolated from the host" (e11fd57, `[record]`), and the owner's "VM in VM
where Claude can go ham" (1b229a0, `[answered]`, a hope for a later step, not a purpose of the
whole). The text may say what the mechanisms do (the machine is given no credentials of the
workstation; root in it is not root on the workstation) and cite the record line as what the first
commit says.

## The variants, per axis

| Axis | Values, default first | What each offers that the others do not | Source |
|---|---|---|---|
| Backend (kind of machine) | **libvirt** (a virtual machine); `podman`, `docker` (a container) | VM: its own kernel, snapshots, `reset`, `save`, `test` with a reset, Docker inside, a disk size. Container: no libvirt needed, the host's NVIDIA GPUs (`--gpu`); shares the host's kernel. Podman (rootless) maps root of the machine to an id of the user; Docker does not, and a writable shared folder is refused there unless Docker maps ids. | `devvm:3894-3906`, `4403-4406`; help of `create` |
| Guest system | **debian:13**; `ubuntu:22.04`, `24.04`, `26.04`, `rocky:9`, `rocky:10`; a cloud image's URL with checksum (VM only); an OCI reference (container only) | amd64 only | `images:18-23`; help of `create`, `images` |
| Host system | Debian, Ubuntu, Rocky (and unrecognised) | messages name that system's install commands; SELinux and AppArmor handled | `devvm:54-75` |
| How the checkout reaches the machine | **shared read-write** at `/workspaces/<folder>`; unshared, with `push` and `fetch`; from a Git remote, cloned in the machine (`create --from`) | shared: edits on either side are the same files. Unshared: the machine reaches nothing of the checkout. From a remote: no checkout on the workstation at all | `defaults.env`; help of `create`, `push`, `fetch` |
| Ordinary or agent machine | **ordinary**; agent machine (`create --agent --from`, or the site's default) | agent machine: shares nothing, no forwarded SSH agent, no git identity of the person, the site's enrolment instead of `setup-dev`'s parts; marked for its life | `devvm:4369-4375`, `4439-4449`; help |
| Which machine a command acts on | **the one named after the branch**; `-n VM`; `devvm use VM` | a machine per branch or worktree; or one kept across branches | `devvm:1076-1091` |
| Size | 8 CPUs, 16 GB RAM, 80 GB disk by default; site limits a project cannot raise | | `defaults.env`; `variants.md` axis 9 |
| Settings | defaults, site (`~/.config/devvm/site.env`), project (`.devvm/config.env`), environment | some lines count from the site file alone | `variants.md` axis 10 |
| Development set-up (`setup-dev`) | parts `git`, `screenshots`, `claude`, `kaizen`, `mattpocock`, `openspec`, **all by default** | | `devvm:6355-6438` |
| What a project adds | nothing by default; `.devvm/config.env`, `provision.sh`, `commands.sh`, a test command | | `devvm:6581-6587` |

The top-level commands are those of `./devvm --help` (28, plus a project's own); `variants.md`
lists each with its line.

## What it is not

- Not a devcontainer implementation: it reads no `devcontainer.json`; it borrows the place of the
  workspace (`/workspaces/<folder>`) and the syntax of `mounts`. [help; `variants.md` axis 7]
- Not for hosts other than Linux x86_64. [`variants.md` axis 3: one architecture]
- Not a protection of the shared files: with the default shared checkout, the machine writes to the
  checkout. [help of `create`; requirements, Known limitations]
- A container machine is not a virtual machine: it shares the host's kernel and has no snapshots.
  [help of `create`]
- No graphical desktop, no fleet or remote hosts: machines are on this workstation. [nothing in the
  help offers either]

## Where the lists agree and differ

`variants.md` and this statement agree on the backends, guests, hosts, the sharing modes, agent
machines, naming, sizes, settings layers, `setup-dev` parts and project additions. `variants.md`
adds three axes this statement does not count as variants of the product: which backends the host
offers at run time (a condition, folded into "Backend"), install and version (a clone on a branch
or at a tag), and the CI matrix (a fact for "Developing devvm"). Checked: the default disk is 80 GB
(`defaults.env:13`); the README's and the requirements' "about 100 GB ... per VM" is the free space
the pool needs, not the disk's size, so the two do not differ.

## Differences to the current text and the records

| Where | It says | The code | Explained by |
|---|---|---|---|
| README, first sentence | "libvirt/KVM virtual machines for development and tests" | also Podman and Docker containers; the first screen does not name them | 05370d4 (2026-12-15), which added the backends and a section far below |
| README, first paragraph | "one per git branch or worktree" before anything says a machine can be kept | a name by default, `use` keeps one | 583c118, d2c34a5 |
| README, second paragraph | "No host credentials are passed to the VM, except a Claude Code token if you opt in" | holds; `setup-dev` also copies the git identity (not a credential), and an agent machine gets neither | 433fce8 |
| `CLAUDE.md`, first line | "Bash tool for disposable libvirt/KVM development VMs" | "disposable" is what d2c34a5 took out of the README; containers are missing | d2c34a5, 05370d4 |
| `design/requirements.md`, Demand | "The problem it solves: a devcontainer is not enough when ..." | a purpose, not checkable against code; written by an agent from the README | c9f72ab |
| GitHub's repository description | not read in this run (it is not in the clone) | | |
