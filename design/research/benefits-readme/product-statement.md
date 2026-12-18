# Product statement: devvm

Step 3 of the benefits argumentation, by the session (Claude Fable 5.2), 2026-12-18,
at `f9c3479`. Each sentence names its source: `devvm:N` is a line of the script,
`help` is the output of `./devvm --help`, `variants.md` the list a sub-agent made from
the code alone. Not reviewed by a person; the person confirms it in step 6. It is not
rated; when a later step finds it wrong against the code, it is corrected here.

## What devvm is

**devvm is a command-line tool that sets up a working machine for a git checkout with
one command and manages it by name from then on: a KVM virtual machine by default, or
a Podman or Docker container, with the project's dependencies installed, the checkout
shared into it, Claude Code added by a second command, and, by default, none of the
workstation's credentials in it.**

Corrected after the round with the person (step 6, answer 1, `[stand-in]`). The
sentence put to them was: "devvm is a command-line tool that gives a git checkout a
machine of its own on a Linux workstation: by default a KVM virtual machine, or a
Podman or Docker container, made with one command, with the checkout shared into it
and none of the workstation's credentials." The answer: the facts are right; "none of
the workstation's credentials" holds by default only; and "it reads like a machine
only": what was wanted is "\"some VM that works\", my repo and its dependencies,
Claude, and tools to manage the VM life cycle". The new sentence names the four, each
from the code: the working machine (`create` waits until the first-boot setup and the
project's provisioning are done, I-CRE-1), the dependencies (`DEVVM_PACKAGES` and
`.devvm/provision.sh`, I-CRE-11, PROJ), Claude Code (`setup-dev`, I-DEV-1; on an agent
machine the site's enrolment instead, I-AGT-6), and the commands for the machine's
life (`ls`, `status`, `start`, `stop`, `save`, `snapshot`, `reset`, `destroy`, LIFE
and SNAP).
[`help`: "All commands act on the VM of this checkout", `create … --backend
libvirt|podman|docker`; `defaults.env:33` (libvirt), `defaults.env:67` (shared
checkout); credentials: inventory rows I-SSH-2 (`devvm:1417-1421`, no agent, X11 or
local command on any connection), I-SSH-3 (`-A` only where the site allows it) and
I-DEV-3 (a Claude token only on opt-in, `defaults.env:81-84`)]

In more words:

- One bash script, run from a git clone, without root for daily use.
  [`variants.md`, "What it is made of"; `install.sh`; requirements N4]
- A machine belongs to a checkout and is named after its branch, so each git worktree
  gets its own; `-n NAME` or `devvm use NAME` addresses another, and a machine can be
  kept for as long as wanted. [`help`, header and `use`; `devvm:1076-1106`]
- `create` downloads a pinned, checksum-verified base image, makes and boots the
  machine, waits until its first-boot setup and the project's own provisioning have
  finished, and takes a snapshot named "clean"; `reset` returns to it, `destroy`
  removes the machine. [`help`: `create`, `reset`, `destroy`; `images:18-23`]
- A project can carry its machine's definition in a folder `.devvm/`: settings, a
  provisioning script, commands of its own. [`devvm:1436-1460`; `help`: `init`]
- Logging in goes through `devvm ssh`, which forwards no SSH agent, no X11 and no
  local command. [`help`: `ssh`]

## Its variants

| Axis | Values, the default first | What each offers that the others do not | Where the code chooses |
|---|---|---|---|
| **Backend**: what the machine is | `libvirt`: a KVM virtual machine; `podman`, `docker`: a container | VM: a kernel of its own, Docker inside, snapshots, `reset`, `save`, `test` from a known state. Container: no libvirt or KVM needed, the host's NVIDIA GPUs with `--gpu`; no snapshots, `reset` or `save`, no Docker inside, and it shares the host's kernel. | `create --backend`, else `DEVVM_BACKEND`; fixed for the machine's life (`devvm:3894-3905`, `defaults.env:33`) |
| **Kind of machine** | ordinary; agent machine | Ordinary: the person works in it, under their git name and e-mail (inventory I-CRE-13). Agent machine: shares nothing with the workstation, never gets a forwarded SSH agent, a git identity or the shared Claude token, and `setup-dev` runs the site's enrolment in it; made from a remote only. | `create --agent` / `--no-agent`, else `DEVVM_AGENT_DEFAULT` in `site.env` (`devvm:4369`, `devvm:1031`); fixed for life |
| **Where the project comes from** | the checkout of the current folder; a Git remote | Checkout: edit on the workstation, run in the machine. Remote (`-n VM create --from REMOTE`): no checkout on the workstation at all; the machine clones its work repository itself, and devvm asks once whether the remote's `.devvm/` is trusted. | `--from` (`devvm:3463`) |
| **How code reaches the machine** | shared checkout at `/workspaces/<folder>`; unshared | Shared: commits made in the machine are commits in the workstation's repository. Unshared (`DEVVM_SHARE_WORKSPACE=0`): the machine sees nothing of the workstation's files; `push`, `fetch` and `cp` move commits and files. Always unshared for a machine from a remote. | `DEVVM_SHARE_WORKSPACE` (`defaults.env:67`, `devvm:1061-1067`) |
| **Guest** | `debian:13`; `ubuntu:22.04`, `ubuntu:24.04`, `ubuntu:26.04`, `rocky:9`, `rocky:10`; a cloud image's URL with its checksum (VM) or an OCI reference (container) | The distribution the project needs. | `create --image`, else `DEVVM_IMAGE` (`images:18-23`, `defaults.env:49`) |
| **GPU** | none; `--gpu` | The host's NVIDIA GPUs in the machine; containers only. | `create --gpu` (`devvm:4402-4406`) |
| **Development setup** (`setup-dev`, ordinary machine) | all of `git`, `screenshots`, `claude`, `kaizen`, `mattpocock`, `openspec`; any subset | The git identity alone, or Claude Code with or without its plugins. | `--parts`, `DEVVM_SETUP_DEV_PARTS` (`devvm:6355-6438`) |
| **Host** (found, not chosen) | Debian 13; Ubuntu 22.04, 24.04, 26.04; Rocky 9, 10; x86_64 | What differs is found at run time and said: whether live snapshots work with a shared folder, whether devvm can serve shared folders as the user. | `devvm:54-62`, `devvm:2255-2266`, `devvm:4866-4884` |

Not variants of the product, though the code branches on them: the four layers of
settings (defaults, site, project, environment), the installation (a branch or a fixed
tag), the test suites.

## What devvm is not

- Not a devcontainer and not an editor integration: nothing here reads
  `devcontainer.json`; only the syntax of `DEVVM_MOUNTS` is the devcontainer's.
  [`devvm:2009`]
- Not for hosts other than Linux x86_64. [`variants.md`, axis 5: only amd64 appears]
- Not a protection of the shared files: with a shared checkout the machine can change
  and delete the checkout's files; what it cannot reach is the rest of the
  workstation. [requirements, "Known limitations"]
- Not a fleet manager: one workstation, its own machines; no remote hosts, no
  scheduling. [`help`: no such command]
- A container is not a VM: it shares the host's kernel, and Docker's daemon runs as
  root. [requirements F16; `help`: "README, \"Machines in containers\""]

## The two lists of variants

The session listed the variants from the help before the sub-agent's list came back:
backend, kind of machine, checkout or remote, shared or unshared, guest, GPU, parts of
`setup-dev`. The sub-agent's list from the code (`variants.md`) has the same seven and
adds: the host as found at run time, the layers of settings, project extensions, the
installation, tests and CI. The code decides:

- The host is added to the table above as an axis that is found, not chosen.
- The session's list had the guest as "an image"; the code has six short names and two
  further forms, one per kind of backend. Corrected above.
- The other four are in the code, and are parts of the product, not variants of it:
  named under the table.
- No value of the session's list is missing in the code, and none of the code's
  values is missing above.

## Where the statement differs from the current text and the records

| Where | What it says | What the code says | The commit that explains it |
|---|---|---|---|
| README, first sentence | "libvirt/KVM virtual machines for development and tests" | A machine is a KVM virtual machine or a Podman or Docker container. | 05370d4 (2026-12-15), containers as backends; the opening was not changed |
| `CLAUDE.md`, line 3 | "Bash tool for disposable libvirt/KVM development VMs" | As above; and "disposable" is what a colleague read as short-lived (requirements F1). | 05370d4; F1's note of 2026-11-04 |
| README, opening | Names neither a machine from a remote nor agent machines. | Both are built: the second and third largest changes of the history. | ea69005, 433fce8 (2026-12-08) |
| README, opening | "By default there is one per git branch or worktree" | So for a machine of a checkout; a machine from a remote has no branch and is named with `-n`. | ea69005 |
| README, opening | "No host credentials are passed to the VM, except a Claude Code token if you opt in" | Also: a site may allow `devvm ssh -A` (`DEVVM_SSH_FORWARD_AGENT=1`), never into an agent machine; `setup-dev` copies the git name and e-mail, which are no credential. | d28c2d8 (2026-12-08) and the requirements' N1 |
| README, "Usage" | "outside a git repository it fails with \"Not in a git repository …\" (a known defect)" | Fixed: help needs no repository (`devvm:828-830`; inventory, difference D1). The inventory lists nine more differences between text and code (D2 to D10). | b2b96c8 |
| `design/requirements.md`, "Demand" | "a generic tool for any git repository" with "a mode for coding agents" | Agent machines are a kind of machine with rules of their own, not a mode of the same machine. | 433fce8 |
| `design/spec.md`, "Components" | `tests/` has `e2e/lifecycle.sh` | Three e2e files: `lifecycle.sh`, `shares.sh`, `containers.sh`. | 05370d4, 61a8dba |
