# Arguments for devvm's README

Step 8 of the benefits argumentation, by the session (Claude Fable 5.2), 2026-12-18.
Not reviewed by a person. Readers: `readers.md` (R1 to R13). Why lines: `why.md`
(W1 to W23, all `[answered] [stand-in]`). Inventory rows: `inventory.md` (I-…).
Spared events: `spares.md`.

## 1. Fixed: what the person said mattered, borne out by the code

Not ranked. Each is the purpose or effect of a mechanism; the wording for the text is
the drafter's.

| Id | Kind | Argument | Why line | Reader | Scope | Mechanism and source |
|---|---|---|---|---|---|---|
| A1 | fixed | An agent that works in a devvm machine has `sudo` and Docker there and not on the workstation, and the workstation's keys and logins are not in its reach: the machine holds none of the workstation's credentials by default, and of the workstation's files only the folders that `create` names. | W9, W21, W23 | R2, R4 | all; "by default": a Claude token goes in on opt-in, a site may allow `ssh -A`; with a shared checkout the checkout's files, its `.git` included, are in reach; what the machine reaches on the network is not limited by devvm (`spares.md`, part 2: "not settled") | I-SSH-2, I-SSH-3, I-DEV-3, I-CRE-3, I-SHR-14 |
| A2 | fixed | One command makes a machine that works: image, user, key, packages and the project's own provisioning, and it returns when the machine is ready. Nobody has to learn libvirt, cloud-init or how to reach into a VM first. | W5, W8, W10, W14 | R2 | libvirt (the default); containers: the same command, without the snapshot | I-CRE-1, I-CRE-7, I-CRE-9, I-CRE-10, I-CRE-15, I-SSH-4 |
| A3 | fixed | The repository and its dependencies are in the machine: the checkout is shared at `/workspaces/<folder>`, and the project's packages and provisioning script are installed by `create`. | W10 | R2, R2c | shared checkout: ordinary machines from a checkout; a machine from a remote clones instead | I-SHR-1, I-CRE-11, I-PROJ-1, I-PROJ-2 |
| A4 | fixed | Claude Code and what a developer needs around it are installed by one further command, `setup-dev`. | W10, W11 ("get started with development right off the bat"), W18 | R2, R4 | ordinary machines; an agent machine runs the site's enrolment instead | I-DEV-1, I-DEV-2, I-AGT-6 |
| A5 | fixed | The machine's life is managed with devvm's own commands, by name: list, status, start, stop, save, snapshot, reset, destroy. | W2 ("no commands to manage the life cycle"), W10 | R2, R3 | all backends for ls, status, start, stop, destroy; snapshot, reset, save: libvirt only | LIFE, I-SNAP-1, I-SNAP-2, I-NAME-5 |
| A6 | fixed | A machine has a readable name, taken from the project and the branch, and `devvm ls` marks the one of the current checkout: no opaque ids to tell apart, and a command without `-n` acts on one's own machine only. | W7, W12, W22 | R2, R3, R8 | machines of a checkout; a machine from a remote is named with `-n` | I-NAME-1, I-NAME-2, I-NAME-5, I-NAME-6 |
| A7 | fixed | One command drives libvirt, Podman and Docker: `create --backend` chooses, and afterwards the same commands work. | W11 | R9, R2b | all three; what containers lack is refused with the way on | I-CTR-1, I-CTR-2, I-CTR-6 |
| A8 | fixed | The host's NVIDIA GPUs go into a machine with one option, `create --gpu`. | W11 ("passing in a GPU \"just like this\"") | R9 | containers only; refused for libvirt VMs; covered by tests with stubs only | I-CTR-7, I-CRE-16 |
| A9 | fixed | A container needs no libvirt and no membership in its group. | W15, W20 | R2b | Podman, Docker; rootless Podman needs entries in `/etc/subuid` and `/etc/subgid`, Docker the group `docker`, which is as good as root: to be checked against `spares.md`, way F | I-HOST-4, I-CTR-1, I-CTR-5 |
| A10 | fixed | A project that needs more than a container gives (Docker Compose, system settings, privileged containers) gets a whole machine with a kernel of its own. | W6 | R2c | libvirt | I-CRE-11, product statement, axis "Backend" |
| A11 | fixed | The path is short: install from the link; `install.sh`, `setup`, `create` and `setup-dev` each end by naming the next command. | W13, W18 | R2 | all; three things no command prints (N1 to N3 below, and N8 for Podman) | I-INST-2, I-SET-7, I-CRE-9, I-HOST-1 |

Why lines not used as arguments, and why:

- W1, W3, W4 (what was done before): they are the "before" of the text, not benefits.
- W16 (habit) and W19 ("pretty much everyone", "a pathfinder for the rest of the
  institute"): a motive of the author's; the text may say it once, as theirs, from
  W19, where it says why devvm exists. Not an argument about the product.
- W17 (the hallway test without reading up): a requirement on the text itself; it is
  the first reader's test in step 12.

## 2. Spared events, in the order of what is removed

From `spares.md`, part 2 (on paper; a sub-agent's count against the profile of R2, a
lower bound). The ways without devvm: A a devcontainer, B a libvirt VM by hand, C a
container by hand, D the agent on the workstation. Order: rows that remove a lookup
outside the documentation, a missing concept or a recovery first. Fixed, not ranked.

| Id | Kind | The question the task poses | What devvm removes (the step of the other way) | How devvm settles it | Reader | Scope | Source |
|---|---|---|---|---|---|---|---|
| E1 | fixed | How does the checkout get into the machine, and who owns its files? | B: the concepts virtiofs and id mapping, a hidden dependency on memory backing, a value to carry; C: a decision and a hidden dependency (Docker's root writes root's files) | The checkout is shared at `/workspaces/<folder>`, and files written by root in the machine belong to the user | R2 | libvirt on `qemu:///system` with virtiofsd 1.13 or later; rootless Podman; Docker: a writable share is refused | I-SHR-1, I-SHR-4, I-SHR-5, I-CTR-5 |
| E2 | fixed | How do I get back to a clean state? | B: a concept, a decision, a lookup, a hidden dependency, and an irreversible step (a revert that asks nothing) | `create` takes the snapshot "clean"; `reset` lists unpushed work and asks | R2 | libvirt only; the shared checkout is not reset | I-CRE-1, I-SNAP-2, I-SNAP-3 |
| E3 | fixed | Which image, and is it the real one? | B: a decision without a default, the concept "cloud image", two lookups | A default image, pinned and checked by its checksum | R2 | libvirt (the checksum); containers: the table's base image | I-IMG-1, I-IMG-3 |
| E4 | fixed | How does the machine get a user and a key? | B: a concept, a lookup, a hidden dependency (the user's id and file owners) | The machine's user has the person's ids, `sudo` without a password, and the key chosen at `setup` | R2 | all | I-CRE-10, I-SET-3 |
| E5 | fixed | When is the machine ready, and where is it? | B: a step without feedback, two lookups, a value to carry (the address) | `create` waits and says what it waits for; `devvm ssh` needs no address | R2 | all | I-CRE-7, I-SSH-1 |
| E6 | fixed | How does Docker get into it? | A, C: a decision, a concept and a hidden dependency (privileged mode or the host's socket) | Docker is in the default packages of a VM | R2c | libvirt only; a container has no Docker inside | I-CRE-11, I-CTR-6 |
| E7 | fixed | What do I remove afterwards? | A: a lookup and a value to carry; B: a lookup | `destroy` removes machine, disk and snapshots; `prune` the unused base images | R2 | all; removing devvm itself is not settled | I-LIFE-5, I-LIFE-6 |
| E8 | fixed | Which group do I need? | B: a lookup | The missing packages and the group are named with the line to paste | R2 | libvirt | I-HOST-1, I-HOST-3 |
| E9 | fixed | Which credentials are in reach? | A: a hidden dependency (the editor forwards the SSH agent and git credentials into a devcontainer by itself); D: everything the user can reach | No agent, X11 or local command is forwarded on any connection | R2, R4 | all; the opt-ins as in A1 | I-SSH-2, I-SSH-3 |
| E10 | fixed | How do I log in without accepting an unknown host key? | B: a decision and a value to carry | The host key is made on the workstation and checked at every connection | R2 | all | I-CRE-15, I-SSH-4 |
| E11 | fixed | How do I tell my machine from others'? | B, C: a value to carry | The name comes from the project and the branch | R2, R3 | machines of a checkout | I-NAME-1, I-NAME-5 |
| E12 | fixed | How does Claude Code get in? | A: a hidden dependency and a value to carry | `setup-dev` | R2 | ordinary machines; the login stays; five further parts come by default | I-DEV-1, I-DEV-2 |

**What devvm does not remove, or adds** (the same count, `spares.md`, part 3). These
go into the text where the reader meets them, and into the hand-over as questions
about the code:

| Id | Event | Where | For the text |
|---|---|---|---|
| N1 | A recovery and a decision without a default: at the first `devvm setup`, Enter at "Make VMs agent machines by default? [Y/n]" means yes, and `devvm create` in a checkout then refuses (`devvm:472-475`, `4443-4448`) | first steps | "Getting started" says to answer `n` there for the path it describes |
| N2 | A recovery on a host where `/var/lib/libvirt/images` is root's: the pool folder that `setup` offers cannot be made by the user (seen on this one Debian 13 host) | first steps | "Getting started" says what to do |
| N3 | A lookup and a hidden dependency: where the project's packages go (`.devvm/config.env`), and that they are installed at `create` only | first steps | said in "Getting started" |
| N4 | A hidden dependency: `reset` reverts the machine's disk, not the shared checkout | `reset` | said where `reset` is introduced |
| N5 | Not settled: what the machine reaches on the network | protection | section 5 |
| N6 | `setup-dev` installs five parts besides Claude Code by default | `setup-dev` | the parts are named, with `--parts` |
| N7 | Not settled: how to remove devvm itself | afterwards | a question for the hand-over; nothing is written without a source |
| N8 | With Podman and no root: entries in `/etc/subuid` and `/etc/subgid` are needed from an administrator, devvm does not name them; no Docker inside, no `reset` | containers | section 12 and "Which machine when" |

By the plugin's rule, which rests on little (one person's remark that having to search
or ask is what makes a task strenuous), all of A, B, C and both ways with devvm are
*heavy*: A, B and C for lookups outside their documentation and missing concepts,
devvm for the two recoveries N1 and N2 and, with Podman, N8. Without N1 and N2, devvm's
default way would be *moderate*. The text does not use the scale; it names the events.

## 3. Per variant: what it is for and when to choose it

| Id | Variant | What it is for | Source | Marker |
|---|---|---|---|---|
| V1 | libvirt VM (default) | A whole machine: a kernel of its own, Docker inside, snapshots and `reset`. Choose it unless something below applies. | W6; product statement | `[answered] [stand-in]`, code |
| V2 | Podman or Docker container | Where libvirt or the rights for it are missing, or the host's GPU is needed. Gives up snapshots, `reset`, `save`, Docker inside; shares the host's kernel. | W15, W20, W11; I-CTR-6, I-CTR-9 | `[answered] [stand-in]`, code |
| V3 | Agent machine | For an agent that works and pushes by itself: nothing of the person's goes in, whatever the site allows. | requirements F15 | `[record]` |
| V4 | Machine from a remote | No checkout on the workstation; the machine clones its repository itself. | requirements F5, uellue-bot/devvm#3 (not read) | `[record]` |
| V5 | Unshared checkout with `push` and `fetch` | The machine sees none of the workstation's files; for a tester of a fixed commit. | requirements, users table row 4 | `[record]` |
| V6 | Another guest (`--image`) | The distribution the project targets. | requirements, "Operating conditions", quoting the owner | `[record, quoting the owner]` |
| V7 | Parts of `setup-dev` | The git identity alone, or Claude Code without the plugins: "I don't always need claude, but git identity is almost always useful". | `modama-rdm/devvm#16` (a user) | `[record]` |

## 4. Per large or recent area: what it gives its reader

The five largest changes of the history (inventory, "Changes per area"):

| Id | Area | What it gives | Reader | Scope | Source |
|---|---|---|---|---|---|
| L1 | Machines in containers (05370d4, +3398) | A7, A8, A9 above. | R9, R2b | Podman, Docker | CTR |
| L2 | Agent machines (433fce8, +2939) | A machine marked for life as an agent's: the mark is kept outside the machine and read before any project file; a mark that cannot be read stops the command. | R7 | agent machines | I-AGT-1 to I-AGT-4 |
| L3 | A machine from a remote (ea69005, +1566) | The remote's `.devvm/` runs on the workstation only after the person said, at a terminal, that they trust exactly that content; a changed content asks again. `--trust-unread-definition` skips the question, on the person's own word. | R7 | `create --from` | FROM; `devvm:3479`, `3590` |
| L4 | `cp` (4b2b2e2, +1514) | Files in and out of a machine without a shared folder, by the rules of `docker cp`; a copy out is checked before anything is written. | R6, R7 | all backends, running machine | I-CP-1, I-CP-2 |
| L5 | Shared folders served as the user (61a8dba, +1260) | Root in the VM cannot leave a setuid-root program or a device node in a shared folder: files it writes there belong to the user. | R4, R8 | libvirt on `qemu:///system`, virtiofsd 1.13 or later, devvm not run as root; elsewhere a warning | I-SHR-4, I-SHR-5 |

## 5. Ranked: the rest

**The ranking ran.** Two blind writers wrote 45 and 43 statements (`statements-a.md`,
`statements-b.md`; about 40 each were asked for, not the skill's 80, to hold the
ceiling). Two blind raters checked all 122 rows of `to-rate.md` (34 fixed, 88 ranked)
and rated the ranked ones (`ratings-a.md`, `ratings-b.md`). Per statement the lower of
the two scores (compelling × relevance, 0 to 9) ranks; a statement either rater doubts
is left out; of two statements that make the same argument, one stays.

| Id | From | Lower score | Argument | Reader | Scope | Source |
|---|---|---|---|---|---|---|
| K1 | Sb-29 (Sa-3 said the same and was doubted: the shared checkout is not reverted) | 9 | `devvm test` returns the machine to the snapshot "clean", runs the project's test command in the checkout and exits with its status: each run starts from the same machine. | R5 | libvirt; a project with `DEVVM_TEST_COMMAND`; the shared checkout is not reverted | I-TEST-1; `devvm:6060-6117` |
| K2 | Sb-3 (Sa-31 doubted: the limits bind a project, not a colleague) | 9 | `create` refuses a machine larger than the limits of cores, memory and disk and names the limit; a project's `config.env` cannot raise them. | R8 | limits from the user's own `site.env` or environment; none unless set; there is no host-wide file | I-SET-2; `devvm:999-1006`, `1632-1647` |
| K3 | Sa-11, Sb-20 | 6 | For a linked git worktree, devvm also shares the main repository's git directory at its path on the workstation, so that `git status`, commits and submodules work in the machine. | R3 | linked worktrees, shared checkout | I-SHR-2; `devvm:1995-2005` |
| K4 | Sb-41 (Sa-44 doubted: "about 20 s" was 42 s here) | 6 | The unit tests run devvm's functions against stand-ins for libvirt, Podman and Docker and make no machine. | R12 | developing devvm; 661 tests, 42 s on this machine | I-QA-1 |
| K5 | Sa-7, Sb-31 | 6 | For a machine without a shared checkout, `devvm test` pushes the workstation's branch into the machine first, so that the tests run on that commit. | R6 | unshared checkout | I-TEST-3; `devvm:6106-6113` |
| K6 | Sa-8, Sb-26 | 6 | `devvm push REF` puts exactly that commit into the machine's checkout; `push --force` after a rebase. | R6 | unshared checkout, not from a remote | I-GIT-1; `devvm:5614-5656` |
| K7 | Sa-40, Sb-1 | 4 | `install.sh` clones devvm and links the command into the user's own `~/.local/bin`: it calls neither `sudo` nor a package manager. | R2b | all; needs git | I-INST-1; `install.sh` |
| K8 | Sa-4 | 4 | `devvm test --no-reset ARGS` runs the named tests in the machine as it is. | R2c | all backends | I-TEST-2; `devvm:6073-6092` |

Doubted by a rater and left out: Sa-3, Sa-10, Sa-13, Sa-26, Sa-31, Sa-35, Sa-36,
Sa-44, Sb-11, Sb-15, Sb-23. Two of these doubts are findings about this run's own
files: I-CRE-4 of the inventory says the disk size is checked before the download,
the code checks it after (`devvm:4540-4541`); and a short image name stands for a
dated, checksummed build for libvirt only, for a container it is a tag its publisher
updates (`images:11-13`).

### What the raters found in the fixed arguments

| Row | Rater(s) | Finding | What became of it |
|---|---|---|---|
| A1 | both | "Out of its reach" claims too much: the shared checkout with its `.git` is writable, and devvm does not limit the network. | A1 reworded above: it names what is kept out (keys and logins) and its scope names the checkout and the network. |
| A11 | one | "Follow what each command prints" does not hold everywhere (N1 to N3, N8). | A11 reworded; its scope names the gaps. |
| L3 | both | `--trust-unread-definition` skips the trust question. | Added to L3. |
| A2, A7, A9 | one, as caveats | True within scope: the packages, the group and `setup` need `sudo` once; Docker needs its group. | For the draft: said in "Getting started" and "Which machine when". |
| V7 | one | The quote is a user's, on `modama-rdm/devvm#16`. | As marked: `[record]`. |
| E9, E11, E12 | one | Duplicates of A1, A6, A4. | Kept: the same point once as the person's reason and once as a counted event; the text makes it once. |

All other fixed rows: true and recognised, by both.

## 6. The pressure points, in order

The fixed arguments first, then the spared events in their order, then the ranked
rest. The first screen carries the first three; the body the others.

1. **A1** The agent has root in the machine and not on the workstation; the
   workstation's keys and logins stay out of its reach, by default. (With E9.)
2. **A2** One command makes a machine that works, and nobody has to learn the tools
   under it first. (With E3, E4, E5, E10.)
3. **A6** A name instead of an id: the machine is named after the project and the
   branch, and commands act on one's own. (With E11.)
4. **A3** The repository and its dependencies are in the machine. (With E1.)
5. **A4** Claude Code by one further command. (With E12.)
6. **A5** Commands for the machine's life; a clean state to return to. (With E2, E7.)
7. **A11** A short path: each command names the next.
8. **A7, A8, A9, A10** One command for a VM or a container; the GPU with one option;
   a container where libvirt or its rights are missing; a whole machine where a
   container is not enough. (With E6; V1, V2.)
9. **E1** Files that root writes into the shared checkout belong to the user. (L5.)
10. **E8** The missing packages and the group, named with the line to paste.
11. **V3 to V7, L2 to L4** The other variants, each for what it is for.
12. **K1 to K8** The ranked rest, in the sections of their areas.
