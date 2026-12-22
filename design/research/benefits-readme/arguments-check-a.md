# Check of the arguments (`arguments.md`)

Checked against the code of the worktree `why-c` (`devvm`, `defaults.env`, `images`,
`install.sh`, `cloud-init/`, `container/`, `guest/`), `./devvm --help`, `inventory.md`,
`readers.md`, and for sources `why.md` and `spares.md`. Not reviewed by a person. Nothing was
run beyond `./devvm --help`, `grep` and `sed`. "true" is yes or doubt; "recognised" is per
named reader. compelling and relevance are left empty, as the brief asks.

| id | true | recognised | duplicate-of | compelling | relevance | note |
|---|---|---|---|---|---|---|
| F1 | yes | R1 unclear, R3 yes | | | | R1 has never driven three tools; R3 has |
| F2 | yes | R1 yes | | | | Owner's W7, W24 match R1's profile |
| F3 | doubt | R1 yes | | | | By default only: site `-A`, `DEVVM_MOUNTS`, worktree git dir |
| F4 | yes | R1 unclear | | | | Hash pain came from devcontainers, which R1 never used |
| F5 | yes | R1 unclear | | | | Fear of others' machines needs a shared host first |
| F6 | yes | R1 yes, R2 yes | | | | Lifecycle commands present; save, snapshot, reset libvirt only |
| F7 | yes | R1 yes | | | | W12 is exactly R1's question |
| F8 | doubt | R1 yes, R6 unclear | | | | `create` asks size at a terminal; agent default stops it |
| F9 | doubt | R1 yes | | | | Container-only first user gets libvirt's line only |
| F10 | yes | R1 yes | | | | Ordinary machines; agent machines run the enrolment instead |
| F11 | yes | R2 yes | | | | `@docker` in default packages, Compose per family |
| F12 | doubt | R3 yes | | | | Container memory capped at the VM's default too |
| F13 | yes | R4 yes | | | | Holds for agent machines made with `--from` |
| C1 | doubt | R1 yes | F9 | | | Podman path needs README; default needs `install.sh` header |
| C2 | doubt | R1 unclear | F3 | | | Settles forwarding only; writable `.git` stays open (P3) |
| C3 | doubt | R1 unclear, R5 yes | | | | "clean" can be skipped; unpushed look covers home only |
| C4 | yes | R1 yes | F7 | | | Docker read-only unless ids mapped, as scoped |
| C5 | yes | R1 yes | F7 | | | Host key made before first connection, pinned |
| C6 | yes | R1 yes | F2 | | | Checksum for libvirt images only, as scoped |
| C7 | yes | R1 unclear | F5 | | | R1 has never removed a machine by hand |
| C8 | yes | R1 yes | | | | Default waits; `--no-wait` opts out |
| C9 | doubt | R1 yes | F9 | | | Not every stop names a fix |
| E1 | yes | R1 yes | | | | devvm:472-475, 4444-4448 as described |
| E2 | yes | R1 yes | | | | devvm:459, 540-545; Debian's folder is root's |
| E3 | yes | R1 yes | | | | Writable where shared: libvirt, rootless Podman |
| E4 | yes | R1 yes | | | | devvm:5260-5266 keeps ordinary key, removes agent's |
| E5 | yes | R1 yes | | | | defaults.env:86-92: empty means every part |
| V1 | yes | R2 yes, R5 yes | F11 | | | Adds the state to return to, otherwise F11 |
| V2 | yes | R3 yes | F12 | | | Same three reasons as F12 |
| V3 | doubt | R1 unclear, R3 yes, R7 yes | | | | Rootless Docker exists and devvm recognises it |
| V4 | doubt | R1 unclear, R5 yes | | | | `fetch` writes refs and objects into the host repository |
| V5 | yes | R4 yes | | | | Asked again when the definition changed |
| V6 | doubt | R2 unclear, R6 unclear | | | | Container bases are updated tags, not pinned builds |
| A1 | yes | R7 yes, R1 unclear | | | | setuid and device nodes are not R1's words |
| A2 | yes | R5 yes | | | | Fails without "clean" where it was skipped |
| A3 | yes | R1 unclear, R4 yes | | | | Copy-out checks in `cp_out`, all backends |
| A4 | yes | R6 yes | | | | `config.env`, `provision.sh`, `commands.sh` |
| A5 | doubt | R7 yes | | | | Environment lifts caps; site.env is per user |
| A6 | yes | R1 yes, R2 yes | | | | `devvm use`; answers W26's "disposable" misreading |

## Rows in doubt

**F3** `defaults.env:21-23` and `devvm:1868-1869`: `ssh -A` is allowed where site.env sets
`DEVVM_SSH_FORWARD_AGENT=1`; `defaults.env:71-79`: `DEVVM_MOUNTS` (also from a project's
`config.env`) shares further host folders; a linked worktree's main git directory is shared too
(inventory M2). Corrected: "By default no ssh agent, X11 or local command is forwarded on any
connection, and the machine gets the checkout (with its git directory) and only the further
folders a project or site names."

**F8** `devvm:1653-1708`: `create` shows the size and, at a terminal, asks for each value and a
`[Y/n]` (Enter keeps them); `devvm:4444-4448`: after the first setup's default answer, `create`
stops and asks for `--no-agent` (E1). Corrected: "No file has to be written for a first
machine: `devvm setup` asks a few questions once, and `devvm create` needs only Enter to its
size question."

**F9** `devvm:460-467`: on a host with neither libvirt nor Podman or Docker, setup prints only
libvirt's install line; the container route is in the help's `create` lines and the README.
Corrected: "A first user who wants a VM gets there by following what devvm prints ...; for a
container, the help points to the README."

**F12** `devvm:4234` gives the container `--memory` of `DEVVM_RAM_MB`, the same default as a VM
(`defaults.env:12`); the saving is in what is used, which the code does not show. Corrected:
"A container shares the host's kernel and memory, so it uses only what its processes use
(capped at `DEVVM_RAM_MB`) ..."

**C1** spares.md indicator table: the Podman way needs the README ("Machines in
containers"), the default way the header of `install.sh:6-7`. Corrected: "... with devvm the
remaining lookups are in its own output, help and README."

**C2** `devvm:1838-1890` (`ssh_check_forwarding`) settles forwarding only; the writable shared
`.git` is not settled (spares S6, P3; `defaults.env:63-67`). Corrected: "Which of the
workstation's keys and forwardings the machine can reach is settled by a default that holds
against the user's own ssh configuration; the shared checkout stays writable."

**C3** `devvm:4889-4897`: where QEMU refuses a live snapshot with a share, create finishes
without "clean"; `devvm:4909-4910`: the unpushed look covers repositories in the VM user's
home only. Corrected: "devvm takes the snapshot "clean" at create (or says why it could not),
and `reset` lists unpushed work in the VM's home and asks."

**C9** e.g. `devvm:1344` ("qemu-img info could not tell the size") and `devvm:1782` stop
without naming a fix; tests cover setup's stops (inventory S2) and prerequisites. Corrected:
"Where a first user's step stops (prerequisites, setup, create's checks), devvm's message
names the fix."

**V3** `devvm:2161-2165` treats Docker as mapping ids when `docker info` reports `rootless`
or `userns`. Corrected: "A container is the weaker separation: it shares the host's kernel,
and with Docker as usually installed, its daemon runs as root."

**V4** `devvm:5670`: `fetch` writes the VM's branches as `refs/remotes/<vm>/*` (with their
objects) into the workstation's repository; `DEVVM_MOUNTS` can still share folders
(`defaults.env:71-79`). Corrected: "Unshared: the machine cannot write to the workstation's
checkout; its commits arrive only as `<vm>/*` branches when you run `fetch`."

**V6** `images:11-13`: the `oci` key is "a tag that its publisher keeps updated"; only the
libvirt `url` with `sha256` is a dated build. Corrected: "Guests of Debian, Ubuntu and Rocky
by a short name; for VMs each a pinned, checksum-verified build, for containers the
distribution's current image of that release."

**A5** `devvm:1000-1007` restores the environment after the project, and `devvm:1631`
says limits come "from site.env or the environment"; site.env is per user
(`~/.config/devvm/site.env`). Corrected: "The site file can cap the size of machines; a
project's `config.env` cannot raise the caps (the environment can)."
