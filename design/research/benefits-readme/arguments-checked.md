# The arguments after the two blind checks

Step 8, second part. Two sub-agents checked every row of `arguments.md` independently
(`arguments-check-a.md` by Claude Opus 5.5, `arguments-check-b.md` by Claude Fable 5.2;
neither knew of the other's result). Neither rated how compelling a row is. Both doubted
12 rows; 10 of them are the same rows. Every doubt was a matter of scope or of "only by
default", none a false mechanism. Each doubted row is corrected here against the code; no
row was left out. **Where this file corrects a row, the correction holds over
`arguments.md`.**

| Id | Doubted by | Corrected argument | Source of the correction |
|---|---|---|---|
| F3 | both | By default, no ssh agent, X11 or local command is forwarded to the machine, also against the user's own ssh configuration; the machine gets the checkout (for a linked worktree also the main repository's git directory), the folders the settings name, the git name and email, and nothing else of the home folder. The site's settings can allow `ssh -A`. What is shared writable stays in the machine's reach (E3), and the machine reaches the network. | `devvm:1864-1878`, `devvm:1989-2003`; C18 |
| F8 | both | No file has to be written for a first machine: `devvm setup` asks a few questions once; `devvm create` shows the size (cores, memory, disk) and takes Enter. A stop on the way names what to do (E1, E2). | `devvm:1653-1708`, `devvm:4444-4448` |
| F9 | A | On a host with libvirt's packages or a container tool, a first user gets there by what devvm prints. On a host with neither, setup prints libvirt's install line only: that containers are another way is in the help and the README. | `devvm:460-467` |
| F12 | both | A container needs no virtual machine underneath: no libvirt, and with Podman no root rights and no special group; `--gpu` gives it the host's NVIDIA GPUs without taking them from other users (needs the NVIDIA Container Toolkit set up). "Less RAM" is the owner's reason (W40) and is said as such a use, not as a measurement: devvm sets the same memory limit for a container as for a VM. | `devvm:4234`, `devvm:4108-4130` |
| C1 | both | Without devvm, every way walked needs reading outside the tool's own documentation and concepts the reader lacks. With devvm, what remains is in its own output, help and README. | `devvm:462-467`, `install.sh:6-7` |
| C2 | both | Forwarding of the ssh agent, X11 and local commands is settled by a default that holds against the user's own ssh configuration. Not settled by it: what is shared (E3). | `devvm:1838-1890` |
| C3 | both | For a VM, `create` takes the snapshot "clean" (on a host whose QEMU cannot snapshot a running VM with a shared folder, Ubuntu 24.04, it says so and names the commands instead); `reset` first lists unpushed work in the repositories of the VM user's home folder and asks. | `devvm:4889-4897`, `devvm:4909-4910` |
| C4 | B | The checkout is shared writable with the user's ids for a libvirt VM and for rootless Podman; with Docker whose ids are not mapped, and with Podman run as root, `create` refuses a writable shared folder and makes nothing (the unshared way, or read-only mounts, remain). | `devvm:4202-4205`, `devvm:2191-2203` |
| C9 | both | The stops a first user meets (missing packages, the group, the pool folder, the agent-machine default) each name the command that fixes them. Not every error does: some pass on libvirt's own message. | `devvm:4871-4874` |
| E2 | B | Holds on hosts with libvirt; a host with only Podman or Docker is offered `~/.local/state/devvm`, which the user can make. | `devvm:459-463` |
| V3 | both | A container shares the host's kernel, and with the usual Docker install its daemon runs as root (devvm detects rootless Docker and Docker with mapped ids). | `devvm:2150-2165` |
| V4 | A | Unshared: the machine has no folder of the workstation (unless `DEVVM_MOUNTS` names one); commits go in by `push`, and `fetch` brings the machine's branches into the host repository under the machine's name, where they can be looked at before they are merged. | `devvm:5670` |
| V6 | both | Guests by short name: for a VM each is a dated build checked against its sha256; for a container the distribution's image by its tag, which its publisher updates. | `images:4-13` |
| A5 | both | A user can cap the size of their machines in their site file; a project's settings cannot raise the caps (the environment can). It is not a means for an administrator to hold other users to a limit. | `devvm:1000-1007`, `devvm:1631` |

**Duplicates** (both checkers): C2 of F3; C4 and C5 of F7; C6 of F2; C7 of F5; C9 of F9;
V1 of F11; V2 of F12; and C1 of F9 (one checker). A duplicate is not a second argument:
the counted row gives the fixed one its example and its figure of what is spared.

**Recognised:** no row "no". "Unclear" for R1, who has never met the situation: ids among
many containers (F4), other people's machines (F5), snapshots (C3), setuid files (A1), the
shared kernel (V3), E3 and E4; and for V6, which has no reader on record. The text
therefore says these in the reader's words (which one is mine; go back to how it was) and
keeps A1's and V3's detail in the body.

## The pressure points, in order

The fixed arguments F1 to F13 (corrected as above), then the spared events C1 to C9 as
their examples (C3 is the one that is no duplicate), then V3 to V6, then A1 to A6. The
first screen carries the first of them: F1 (one command, three backends), F2 (the choices
are made), F3 (what is out of reach, by default), F4/F5 (which one is mine), F7 (in and
out); the body the others.
