# Check of the arguments (step 8)

Not reviewed by a person. Checked against the code of the worktree `why-c` (`devvm`,
`defaults.env`, `images`), `./devvm --help`, `inventory.md`, `spares.md`, `why.md`, and
`README.md` only for E3 and V3, which name it as a source. Nothing was created or started;
no test was run. The columns compelling and relevance are left empty, as asked.

Recognised is given per reader where the readers differ. The rows E1 to E5 name no reader;
they are read as R1, who meets them in the first task.

| Id | True | Recognised | Duplicate-of | Compelling | Relevance | Note |
|---|---|---|---|---|---|---|
| F1 | yes | yes | | | | Scope names what VMs alone have. |
| F2 | yes | yes | | | | Defaults as in `defaults.env`; each can be changed. |
| F3 | doubt | yes | | | | Holds by default; further mounts, git identity, a site setting excepted. |
| F4 | yes | yes | | | | Name follows repository and branch by default. |
| F5 | yes | yes | | | | `destroy -y` does not ask. |
| F6 | yes | yes | | | | Scope names the commands of VMs only. |
| F7 | yes | yes | | | | Default Docker refuses the shared checkout; the scope says so. |
| F8 | doubt | R1 unclear, R6 yes | | | | `create` asks four questions; after setup's default it stops. |
| F9 | yes | yes | | | | Unknown hosts get Debian's line; Podman is named in the README. |
| F10 | yes | yes | | | | Claude login still needed, unless a token file is set. |
| F11 | yes | yes | | | | Docker inside by the default packages. |
| F12 | doubt | yes | | | | Same memory limit as a VM; the GPU needs root once. |
| F13 | yes | yes | | | | Volumes are allowed, folders of the workstation refused. |
| C1 | doubt | yes | | | | Podman's way and the install line are in README and `install.sh`. |
| C2 | doubt | unclear | F3 | | | The check covers forwarding only, not all the machine reaches. |
| C3 | doubt | R1 unclear, R5 yes | | | | "clean" is not taken on every host, nor with `--no-wait`. |
| C4 | doubt | yes | F7 | | | Docker without mapped ids refuses the checkout, not read-only. |
| C5 | yes | yes | F7 | | | The login part of F7. |
| C6 | yes | yes | F2 | | | The image and size part of F2. |
| C7 | yes | yes | F5 | | | Snapshots exist for VMs only. |
| C8 | yes | yes | | | | Not with `--no-wait`. |
| C9 | doubt | yes | F9 | | | Some stops print the tool's error without a fix. |
| E1 | yes | yes | | | | First run only; later runs keep the site file's value. |
| E2 | doubt | yes | | | | Holds on hosts with libvirt; container-only hosts get another pool. |
| E3 | yes | unclear | | | | Also `.devvm/` files, which devvm loads on the workstation. |
| E4 | yes | unclear | | | | An agent machine's host key is removed. |
| E5 | yes | yes | | | | The help lists the parts. |
| V1 | yes | yes | F11 | | | F11 with the state to return to of C3. |
| V2 | yes | yes | F12 | | | Same as F12, shorter; the memory part as there. |
| V3 | doubt | R1 unclear, R3 and R7 yes | | | | Docker's daemon runs as root unless Docker is rootless. |
| V4 | yes | R1 unclear, R5 yes | | | | `fetch` adds refs to the workstation's repository; further mounts excepted. |
| V5 | yes | yes | | | | Asked again when the definition changed. |
| V6 | doubt | unclear | | | | Containers build on a tag that is kept updated, not pinned. |
| A1 | yes | R7 yes, R1 unclear | | | | Scope gives the conditions. |
| A2 | yes | yes | | | | Ordinary VMs; a machine from a remote needs `--no-reset`. |
| A3 | yes | R4 yes, R1 unclear | | | | No bound on the size of a copy. |
| A4 | yes | yes | | | | |
| A5 | doubt | yes | | | | The caps are in the user's own file and environment. |
| A6 | yes | yes | | | | `devvm use`; holds for containers too. |

## The rows doubted

**F3.** `devvm:1864-1878` (with `DEVVM_SSH_FORWARD_AGENT=1` in the site file, `ssh -A`
forwards the agent into an ordinary machine, with a warning), `devvm:1989-2003` and
`defaults.env:81-90` (besides the checkout, a linked worktree's main git directory and
every folder of `DEVVM_MOUNTS` are shared), `devvm:1001-1004` (the checkout's
`.devvm/config.env`, which the machine can write, is sourced on the workstation at every
call), and row C18 of `inventory.md` (the git name and email are copied at create). "Out
of its reach" holds for keys and for files that are not shared, by default; what the
machine reaches over the network was not checked here.
Corrected: "By default no ssh agent, X11 or local command is forwarded on any connection,
and of the workstation's files the machine gets only the checkout (with its git directory)
and the folders the settings name."

**F8.** `devvm:1687-1705` (at a terminal `create` asks cores, memory, disk and a
confirmation, each answered with Enter), `devvm:4444-4448` (after setup's default answer
`devvm create` in a checkout stops and names `--no-agent`), `devvm:462-467` and
`devvm:541-545` (setup stops and is run again where prerequisites or the pool folder are
missing).
Corrected: "No file has to be written to get a first machine: `devvm setup` asks a few
questions and writes the site file, and `devvm create` proposes a size that Enter accepts."

**F12.** `devvm:4234` (a container gets `--memory` with the same `DEVVM_RAM_MB` as a VM:
the code sets a limit, it does not make the machine smaller), `devvm:4108-4130` (`--gpu`
needs the NVIDIA Container Toolkit and one command as root, which `create` names).
Corrected: "A container holds no memory of its own beyond what its processes use, up to
the same limit, and can use the host's NVIDIA GPUs while others keep using them, once the
host's NVIDIA Container Toolkit is set up; with Podman it needs no root rights and no
special group."

**C1.** `devvm:462-467` (without libvirt and without a container tool, setup names
libvirt's packages only; that Podman is another way is said in the help with a pointer to
the README), `install.sh:6-7` (the install line is in the installer's header).
`spares.md` counts both as lookups in the product's text and README.
Corrected: "... with devvm the remaining lookups are in its own text: the installer's
header, its output and help, and for a container its README."

**C2.** `devvm:1838-1890` (the check resolves `ForwardAgent`, `ForwardX11` and
`PermitLocalCommand` only), `devvm:1864-1878` (the site file can allow `-A`). What the
machine reaches through the shared checkout is not settled by it (the row's source S6
says so).
Corrected: "That no ssh agent, X11 or local command is forwarded holds against the user's
own ssh configuration, where the ways by hand leave it to the user."

**C3.** `devvm:4889-4897` (where QEMU refuses a snapshot of a running VM with a shared
folder, create ends "ready, but without the snapshot \"clean\""; the message at
`devvm:4876-4882` names the three commands that take it),
`devvm:4909-4910` (the list covers repositories directly in the VM user's home folder).
Corrected: "devvm takes the snapshot \"clean\" at create, or says how to take it where the
host's QEMU cannot while the VM runs, and `reset` lists unpushed work in the repositories
of the VM's home folder and asks."

**C4.** `devvm:4202-4205` and `devvm:2191-2203` (with Docker that does not map ids, and
with Podman run as root, `create` refuses the writable shared checkout and makes nothing),
`devvm:1993` (the checkout is always shared writable; read-only exists for entries of
`DEVVM_MOUNTS` only).
Corrected scope: "shared checkout; libvirt and rootless Podman; Docker only where it maps
ids, otherwise create refuses and names `DEVVM_SHARE_WORKSPACE=0` or Podman."

**C9.** `devvm:4871-4874` (a snapshot error other than the known one is printed as libvirt
gave it), `devvm:5468-5470` (`ls` prints libvirt's own text where it cannot list). The
source counts three stops of the first task, each with its fix named.
Corrected: "At the stops of the first task (prerequisites, pool folder, agent machines by
default) devvm's message names the fix; by hand the fix had to be found."

**E2.** `devvm:459-463` (the pool `/var/lib/libvirt/images/devvm` is proposed on a host
with libvirt; on a host with only Podman or Docker setup proposes
`~/.local/state/devvm`, which the user can make), `devvm:541-545` (the stop).
Corrected: "On a host with libvirt, the pool folder setup proposes cannot be made by the
user by default; setup stops and names the command."

**V3.** `devvm:2150-2152` and `devvm:2163` (devvm asks Docker whether it is rootless or
remaps ids, and treats such a Docker as one that maps root away), `README.md:801-802`
(the sentence the row quotes, without that case).
Corrected: "A container is the weaker separation: it shares the host's kernel, and with
Docker, unless it runs rootless, the daemon runs as root."

**V6.** `images:10-11` (a container is built on the distribution's image by "a tag that
its publisher keeps updated"), `images:4-5` (the dated build and its checksum are keys of
the libvirt backend). The row's source G2 has the scope libvirt.
Corrected: "Guests of Debian, Ubuntu and Rocky by a short name: for a VM each a pinned
build with its checksum, for a container the distribution's current image."

**A5.** `devvm:173` (the site file is `~/.config/devvm/site.env`, the invoking user's
own), `devvm:1631` and `defaults.env:15-16` (the limits come from that file or the
environment), `devvm:1000-1006` (only a project's file cannot raise them). An
administrator cannot hold another user to them.
Corrected: "A user can cap the size of the machines they make on a host; a project's
settings cannot raise the caps."
