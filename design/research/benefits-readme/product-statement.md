# Product statement (step 5): devvm

By the session (Fable 5.2), 2026-12-18, from the code and the help; written before the session saw the sub-agent's list of variants (`variants.md`), compared with it below. To be confirmed by the owner in the round of step 6. Not rated.

## The statement after the round

The owner's answers (`answer-1.md`, by a stand-in; `why.md`, A10 to A14) confirmed the facts and said what the sentence is for. **This section holds over the sentences 1 to 6 below wherever they differ**; the variants table and "What devvm is not" stand.

> devvm is a command-line tool that gets an isolated machine up for working on a git repository with a coding agent, with the least fuss: one command makes the machine, a second puts Claude Code and its tools into it, and the same few commands start, stop, snapshot, reset, list and remove machines by names one can read. By default the machine is a libvirt/KVM virtual machine with Debian 13 and Docker, one per branch or worktree, with the checkout shared into it; with one option it is a Podman or Docker container instead, which can use the computer's NVIDIA GPUs. It is for people who work with coding agents and are not virtualisation or container experts.

Sources per clause: "gets an isolated machine up … with a coding agent … least fuss": A10 (`[answered]` `[stand-in]`), "a dedicated tool for getting the isolated environment up to work on some repo, have Claude, and the least amount of fuss"; one command makes the machine: `./devvm --help`, "create", `devvm:4408`; a second puts Claude Code in: `./devvm --help`, "setup-dev", `devvm:6471`, `guest/setup-dev.sh`; the life-cycle commands and names: `./devvm --help` (`start`, `stop`, `snapshot`, `reset`, `ls`, `destroy`), inventory areas C, F, G; the default: `defaults.env:33,49,56,67`; container and GPU: `devvm:3893`, `4107-4131`; for whom: A12.

Scopes that the text must carry: snapshots and `reset` hold for VMs only; `--gpu` for containers only; `setup-dev` installs Claude Code in an ordinary machine and runs the site's enrolment in an agent machine; "isolated" depends on the variant: a shared checkout is within the machine's reach, and a container shares the computer's kernel ("What devvm is not").

Not in the statement, because nobody's words carry it: when to share the checkout, when to push and fetch, when to take an agent machine (open, on top of the hand-over).

## What devvm is, as first derived from the code

1. devvm is a command-line tool, one Bash script, that makes a Linux machine for the git checkout it is run in, on the developer's own Linux computer, and manages that machine from then on. [`devvm` (6595 lines of Bash); `./devvm --help`: "All commands act on the VM of this checkout"]
2. One command, `devvm create`, makes the machine ready to log in to: it downloads and verifies a system image, creates and starts the machine, shares the checkout into it, waits until the set-up inside has finished and takes a snapshot named "clean". [`./devvm --help`, "create"; `cmd_create`, `devvm:4408`]
3. By default the machine is a virtual machine run by libvirt/KVM, with Debian 13 and Docker in it, named after the project and the branch, so that each branch or worktree gets a machine of its own. [`defaults.env:33` `DEVVM_BACKEND=libvirt`, `:49` `DEVVM_IMAGE=debian:13`, `:56` `DEVVM_PACKAGES="… @docker"`; `./devvm --help`: "named after the branch"]
4. Further commands log in or run a command over SSH (`ssh`), copy files (`cp`), stop, start and save the machine, take and list snapshots, return it to a snapshot (`reset`), run the project's tests in it from a known state (`test`), install Claude Code in it (`setup-dev`), list every machine on the computer (`ls`) and remove one (`destroy`). [`./devvm --help`]
5. The purpose, as far as first-hand words carry it: several machines side by side, "by default one per git branch", in which a coding agent can "go ham". [`why.md`, W9, `[answered]`] What the owner did before, and for whom besides themselves devvm is meant, is not on record; the statement says no more about purpose until the round of step 6.

## Its variants

| Axis | Values, the default first | What each offers that the others do not | Source |
|---|---|---|---|
| **Backend**: what the machine is | `libvirt` (a virtual machine); `podman`, `docker` (a container) | VM: a kernel of its own, snapshots, `reset`, `save`, `test` from a reset, Docker inside. Container: needs no KVM or libvirt on the computer; `--gpu` gives it the computer's NVIDIA GPUs. Fixed for the machine's life. | `defaults.env:30-33`; `./devvm --help`, "create … --backend"; `devvm:3893` |
| **Guest**: the system in the machine | `debian:13`; `ubuntu:22.04`, `ubuntu:24.04`, `ubuntu:26.04`, `rocky:9`, `rocky:10`; or, for a VM, any cloud image by URL with its checksum and family; or, for a container, any OCI image reference | the short names are pinned to a dated build and its sha256 | `images`; `defaults.env:49`; `./devvm --help`, "--image SPEC" |
| **How the work gets in** | the checkout shared read-write at `/workspaces/<folder>`; or nothing shared and commits by `push` and `fetch` (`DEVVM_SHARE_WORKSPACE=0`); or no checkout at all, the machine clones from a Git remote (`create --from REMOTE`) | shared: edit on the computer, run in the machine. Unshared: the machine cannot touch the computer's files. From a remote: nothing of the computer's checkouts is involved. | `defaults.env:63-67`; `./devvm --help`, "create --from", "push", "fetch" |
| **Role** | an ordinary machine; an **agent machine** (`create --agent`, or `DEVVM_AGENT_DEFAULT=1` in the site's settings), made from a remote only | agent machine: shares nothing, gets no forwarded SSH agent, no git identity and no shared Claude token; `setup-dev` runs the site's enrolment in it instead | `./devvm --help`, "--agent"; `devvm:3498` |
| **Host**: the computer's system | Debian 13, Ubuntu 22.04 to 26.04, Rocky 9 and 10 (no default: whatever the computer runs; on another Linux devvm gives no install hint) | on some hosts a feature is missing or weaker (live snapshots with a shared folder; an older virtiofsd), which devvm says | `.github/workflows/tests.yml:38,71` (unit tests on five, e2e on three guests); the particulars from `README.md`, to be verified by the inventory |
| **What `setup-dev` installs** | all parts (`git`, `screenshots`, `claude`, `kaizen`, `mattpocock`, `openspec`); or a choice with `--parts` | | `./devvm --help`, "setup-dev [--parts LIST]"; `defaults.env:92` |

## What devvm is not

- Not an implementation of the devcontainer specification: it reads no `devcontainer.json`. It takes over conventions from it (the checkout at `/workspaces/<folder>`, the `mounts` syntax, the git identity copied in). [`devvm:1966`, `:3029-3031`; no other occurrence of "devcontainer" in `devvm`]
- Not a tool for machines on other computers or in a cloud: it talks to the libvirt, Podman and Docker of the computer it runs on. [`defaults.env:42` `DEVVM_LIBVIRT_URI=qemu:///system`]
- Not for macOS or Windows: it needs Linux with KVM and libvirt, or Podman or Docker. [the prerequisites in `README.md`; `[derived]`, to be verified by the inventory]
- With the checkout shared, it protects the computer's system, not the shared files: what runs in the machine can change or delete them. [`design/requirements.md`, "Known limitations, accepted"; to be verified by the inventory]
- A container is not a virtual machine: it shares the computer's kernel. [`defaults.env:30-32`]

## Compared with the sub-agent's list of variants

`variants.md` was written by a sub-agent (Opus 5.5) from the code alone, without the README, the design records or this file. It lists 15 axes and the same top-level commands as `./devvm --help`. Where the lists differ, the code decided:

| Difference | What the code says | What became of it |
|---|---|---|
| The sub-agent lists **GPU** as an axis of its own (none; NVIDIA with `--gpu`, containers only, libvirt refused) | `devvm:4107-4131`, `4402-4405` | agrees with the statement, where it is a property of the container backends; kept there |
| A **guest** of a container may also be an OCI image reference; a cloud image's URL is for libvirt only | `devvm:1231`, `4038-4051` | the statement's row was incomplete; corrected here: guest by URL (VM only) or by OCI reference (container only) |
| **Guest family** (debian, ubuntu, el) as an axis | `guest/setup-dev.sh:67-99`, `container/Containerfile:15-33` | follows from the guest; not a choice of the user's; not added |
| **Host family** has a fourth value "other", and run-time checks for SELinux, AppArmor and the virtiofsd version | `devvm:54-79`, `2247-2274` | added to the host row: an unknown host family gets no install hint |
| Workspace access: the sub-agent has two values and says "always push/fetch for agent machines" | `cmd_push` calls `require_unshared` (`devvm:5627`); the help says `create --from` clones the work repository "in the VM only", and the requirements (F5) say `push` and `fetch` refuse there | the statement's three values stand; whether `push` refuses on a machine made from a remote is for the fact checks (the inventory decides) |
| Axes the statement did not list: the enrolment of an agent machine (four settings, no default); which container tools are asked; the libvirt connection (`qemu:///system` by default; another changes how folders are shared); how devvm is run (in the group `libvirt`, as root, under `sudo`); the project's extensions (`.devvm/config.env`, `provision.sh`, `commands.sh`); release or candidate | `devvm:1032-1050`, `885-905`, `2217-2262`, `15-31`, `1436-1460`, `796-817` | settings and ways of running, not kinds of machine a reader chooses between; they belong to the inventory and the reference documents, not to the sentence that says what devvm is. The project's extensions are added to "What devvm is" as sentence 6 below |
| Tests and CI as an axis | `.github/workflows/tests.yml` | for the reader who develops devvm; not a variant of the product |

6. A project can carry its own settings, set-up script and extra commands for its machines in a folder `.devvm/`. [`devvm:1436-1460`, `6579-6594`; `./devvm --help`, "init"]

The lists agree on the axes a reader chooses between: backend, guest, how the work gets in, role, and the parts of `setup-dev`.

## Where the statement differs from the current text, the repository's description and the records

| Where | It says | The statement says | Explained by |
|---|---|---|---|
| The repository's description on GitHub | "Manage VMs for development" | machines: virtual machines by default, containers with `--backend podman` or `docker` | 05370d4 (2026-12-15), "Podman and Docker as backends beside libvirt" |
| `README.md`, first sentence | "libvirt/KVM virtual machines for development and tests" | the same difference: the opening names one of three backends as the product | 05370d4; the section "Machines in containers" was added, the opening was not changed |
| `CLAUDE.md`, first line | "Bash tool for disposable libvirt/KVM development VMs" | machines live as long as wanted (`save`, `use`), and may be containers | d2c34a5 (2026-11-04) changed the README's "disposable" after a colleague read it as short-lived; `CLAUDE.md` kept the word; 05370d4 for the containers |
| `README.md`, first paragraph | "The VMs run Debian 13 with Docker, or Ubuntu or Rocky" | the same guests; in a container no Docker inside | 05370d4 (the help: containers have "no snapshots, reset or save"; the variants list: no Docker inside) |
| `README.md`, first paragraph | "No host credentials are passed to the VM, except a Claude Code token if you opt in" | not in the statement: a claim for the inventory and the fact checks (`setup-dev` copies the git identity; SSH agent forwarding is off unless the site's settings switch it on) | be74a09, d28c2d8 |
| `design/requirements.md`, "Demand" | "a generic tool for any git repository" with "a mode for coding agents" | agrees; the statement adds agent machines as a role and containers as backends, which the "Demand" section (2026-11-04) predates | 433fce8 (2026-12-08), 05370d4 |
| The current text's order | prerequisites and settings before the first example | no claim; the outline (step 9) decides the order | |
