# Arguments for devvm's README

Step 8 of the benefits argumentation, by the session, 2026-12-18, at f9c3479. Each row:
its reader (`readers.md`), its scope, the mechanism and the source: W numbers are lines of
`why.md`, S and P numbers rows of `spares.md`, letters with numbers rows of
`inventory.md`. No ranking was wished; the order is the skill's: first what the owner said
mattered (fixed), then what the task walked on paper spares, ordered by what is removed
(a goal undone, a lookup outside the documentation, a concept or a recovery first), then
the variants, then the large and recent areas.

## Fixed: the owner's reasons that the code bears out

| Id | Argument | Reader | Scope | Mechanism | Source |
|---|---|---|---|---|---|
| F1 | One command makes and manages the machine, whether it is a libvirt VM, a Podman container or a Docker container; the commands after `create` find the backend themselves. | R1, R3 | all backends; snapshots, `reset`, `save` are for VMs only | `create --backend`, one name space, `ls` with the backend | W20; K1, N6, L1, K9 |
| F2 | The user does not have to know what to ask of libvirt, Podman or Docker for this purpose: devvm has made those choices (image, size, user, login, shared folder, what is not forwarded). | R1 | all backends; the defaults named are those of `defaults.env` | defaults and fixed choices | W7, W18, W24; S1, S2, S3, S4; C1, C3, G2, C15 |
| F3 | The agent can be let loose in the machine without being watched at every step, because what is not shared is out of its reach: no ssh agent, X11 or local command is forwarded on any connection, and the machine gets the checkout and nothing else of the home folder. | R1 | all backends; holds for the workstation's files and keys outside what is shared; a writable shared checkout stays in reach, its git directory included (P3) | ssh options checked against the user's configuration; shares listed before create | W13, W19, W46; X3, X4, C4, S6 |
| F4 | Machines have readable names, after the project and the branch, and `devvm ls` marks this checkout's, so that one's own is not looked for among ids. | R1 | all backends; `ls` lists every machine of the host, also other users' libvirt VMs | name from repository and branch; `*` in `ls` | W9, W11; N1, N2, L1; S8 |
| F5 | Commands act on this checkout's machine unless another is named, and `destroy` asks first: stopping or removing someone else's by mistake takes naming it. | R1 | all backends | default machine by checkout; `-n` for another; confirmation | W10; N3, L9, U6; S12 |
| F6 | The whole life of the machine is in devvm's own commands: see what runs, stop, start, save, go back to a clean state, remove, prune images. | R1, R2 | `ls`, `status`, `start`, `stop`, `destroy`, `prune`: all backends; `save`, `snapshot`, `reset`: libvirt VMs | lifecycle commands | W9, W17; L1 to L9, R1, R2, G11, K14 |
| F7 | Getting into the machine and getting files in and out are settled: `devvm ssh` logs in in the checkout, the checkout is shared by default, `devvm cp` copies. | R1 | all backends; a writable shared checkout with Docker only where ids are mapped (K7) | ssh with a pinned host key; shared folder with the user's ids; `cp` | W12, W48; X1, X2, M1, C15, W5; S3, S4 |
| F8 | No file has to be written to get a first machine: `devvm setup` asks a few questions once, `devvm create` needs none. A project may add a `.devvm/` folder later. | R1, R6 | all backends | `setup`, defaults; `.devvm/` optional | W9 ("a dense configuration file"); S1, P1, P4 |
| F9 | A first user gets there by following what devvm prints: it names what is missing in the order to fix it and ends with the next command. | R1 | all; install lines per host family (Debian, Ubuntu, Rocky) | prerequisite hints, "Next:" lines | W21, W24, W33; U1, S7, C5, I4; S13 |
| F10 | `devvm setup-dev` installs Claude Code and the git identity in the machine, so that development can start at once. | R1 | ordinary machines, all backends; parts can be left out with `--parts` | `setup-dev` | W17, W20 ("get started with development right off the bat"); D1, D2; S5 |
| F11 | A VM is a whole machine: another kernel than the host's, full root, Docker and Docker Compose inside, for a project that does not fit in a container. | R2 | libvirt VMs | KVM guest with sudo and Docker | W8, W39, W23; C16, G7 |
| F12 | A container takes less memory and can use the host's NVIDIA GPUs while others keep using them; with Podman it needs no root rights and no special group. | R3 | Podman and Docker for the first two; "no special group" Podman only (Docker needs the group `docker`) | `--backend podman`, `--gpu` | W40, W25; K1, K10, K13 |
| F13 | An agent machine holds nothing of its user: no shared folder, no forwarded agent, no git identity, no shared token; the site's enrolment gives the agent what it works with. | R4 | agent machines (`create --from REMOTE --agent`), all backends | the mark of the machine, read before any project file | W42; A1, A3, A7 |

## Counted: what the first task spares (on paper, `spares.md`)

The levels and kinds of event carry; a single count does not (`load-indicators.md`).

| Id | Argument | Reader | Scope | Mechanism | Source |
|---|---|---|---|---|---|
| C1 | Without devvm, every way walked needs reading outside the tool's own documentation and at least one concept the reader lacks; with devvm the remaining lookups are in its own output and help. | R1 | default VM and Podman | checks and hints | spares, indicator table; U1, S7 |
| C2 | What of the workstation the machine can reach is settled by a default that holds against the user's own ssh configuration, where the ways by hand leave it to the user. | R1 | all backends | `ssh -G` check | S6; X3 |
| C3 | Going back to a clean state: by hand a snapshot has to be planned and its revert can fail; devvm takes the snapshot "clean" at create, and `reset` lists unpushed work in the VM and asks. | R1, R5 | libvirt VMs only; containers have no reset | `create`, `reset` | S10; C2, R2, R3 |
| C4 | How the repository gets in: by hand a shared folder needs settings in two places and the file owners differ; devvm shares the checkout with the user's ids, linked worktrees included. | R1 | shared checkout; libvirt and rootless Podman writable, Docker read-only unless ids are mapped | virtiofs or bind mount, uid and gid of the host user | S4; M1, M2, C15, K7 |
| C5 | Logging in: by hand a user, a key and the machine's address have to be set up and found; `devvm ssh` does it, with a host key made before the first connection. | R1 | all backends | host key on the workstation | S3; X1, X2, C14 |
| C6 | Which system and how big: a pinned image with its checksum and sizes shown with where each value comes from, instead of choices without a default. | R1 | image check: libvirt; sizes: disk for libvirt only | `images`, `create` | S1, S2; G1, G2, C3 |
| C7 | Removing: `destroy` asks and removes disk and snapshots; by hand the removal runs without a question on any machine named. | R1 | all backends | confirmation | S12; L9 |
| C8 | Ready or not: `create` waits until the machine is provisioned and says so; a failed provisioning fails `create`. | R1 | all backends | `wait` | S9; C1, C6, C7 |
| C9 | When a step stops, devvm's message names the fix; by hand the fix had to be found. | R1 | all | messages | spares, recoveries; U1, U2, S2 |

## Events devvm itself adds (into the text where the reader meets them; questions for the hand-over)

| Id | Event | Source |
|---|---|---|
| E1 | The first `devvm setup` asks whether machines are agent machines by default, and Enter means yes; `devvm create` in a checkout then stops and names `--no-agent`. | P1; A2, U7 |
| E2 | The pool folder setup proposes cannot be made by the user on a default host; setup stops and names the command. | P2; S5 |
| E3 | A shared checkout is writable from the machine, git directory included: hooks and git settings changed there run on the workstation at the next git command. | P3; M1; README "Shared folders" |
| E4 | `destroy` keeps the host key of an ordinary machine; no command removes it. | P4; L9, C14 |
| E5 | `setup-dev` installs more than Claude Code unless parts are left out. | P5; D1, D2 |

## Variants: what each is for and when to choose it

| Id | Argument | Reader | Scope | Source |
|---|---|---|---|---|
| V1 | A VM when the work needs its own kernel, full root, Docker inside, or a state to return to. | R2, R5 | libvirt | W39; F11, C3 |
| V2 | A container when memory is short, a GPU is to be shared, or there are no root rights (Podman). | R3 | Podman, Docker | W40; F12 |
| V3 | A container is the weaker separation: it shares the host's kernel, and Docker's daemon runs as root. | R1, R3, R7 | Podman, Docker | K3, K6, K7; README "Machines in containers" (to be traced by the checkers) |
| V4 | Unshared (`DEVVM_SHARE_WORKSPACE=0`): the machine can change nothing in the workstation's checkout; commits go in by `push` and come back by `fetch`. | R1, R5 | ordinary machines, all backends | W1, W3 (inventory); W43 (why, a record) |
| V5 | From a remote (`create --from`): no checkout on the workstation at all; the remote's `.devvm/` is shown and trusted once before anything is made. | R4 | all backends | F1, F3 (inventory) |
| V6 | Guests of Debian, Ubuntu and Rocky by a short name, each a pinned build. | R2, R6 | VMs and containers | G1, G2 |

## Large and recent areas: what each gives its reader

| Id | Argument | Reader | Scope | Source |
|---|---|---|---|---|
| A1 | Shared folders are served as the user: root in the VM cannot leave root-owned or setuid-root files or device nodes on the workstation. | R7, R1 | libvirt on `qemu:///system`, devvm not run as root, virtiofsd 1.13 or later; elsewhere a warning | M6, M10 |
| A2 | `devvm test` runs the project's tests from the snapshot "clean" and exits with their status. | R5 | libvirt VMs; `--no-reset` on all backends | T1, T2 |
| A3 | `devvm cp` copies out of a machine without trusting it: links leading out, setuid bits and ownership do not arrive. | R1, R4 | all backends | W5, W6 |
| A4 | A project carries its machine's settings, provisioning and commands in `.devvm/`. | R6 | all backends | P1, P2, P3 |
| A5 | The host's owner can cap the size of machines; a project cannot raise the caps. | R7 | all backends (disk: libvirt) | S10 (inventory) |
| A6 | A VM lives as long as wished and can be kept across branches under a name of its own. | R1, R2 | checkouts | N4; W26 |
