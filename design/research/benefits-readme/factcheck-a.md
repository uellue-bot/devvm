# Fact check of the README draft

Checked: `README.md` of the worktree `why-pilot` (commit `faf1875`, code as
`upstream/main` `f9c3479`), against `devvm`, `install.sh`, `defaults.env`, `images`,
`cloud-init/`, `container/`, `guest/`, `tests/`, `.githooks/`, `.github/workflows/`,
`design/requirements.md`, `docs/reference.md` (anchors only) and the old text
(`git show upstream/main:README.md`). Motives against `why.md`, the ways without devvm
against `spares.md`, what was left out against `draft-notes.md`. Not reviewed by a
person.

Run: `./devvm --help`, `./devvm --version`, `./devvm version`, `tests/run.sh unit`
(661 passed, 0 failed, 0 skipped). Nothing else was run; no machine was made.

## The variants, from the code, and the first screen

Listed from the code before reading `product-statement.md`:

| Axis | Values | Where |
|---|---|---|
| Backend | libvirt (default), podman, docker | `devvm:3894-3905`, `defaults.env:33` |
| Kind | ordinary, agent machine | `devvm:4439-4448`, `devvm:1030-1031` |
| Source | checkout here, Git remote (`create --from`) | `devvm:4410-4412`, `devvm:3463` |
| Shared checkout | shared (default), unshared (`DEVVM_SHARE_WORKSPACE=0`; always for remote and agent) | `defaults.env:67`, `devvm:1061-1067` |
| Guest | six short names; a cloud image URL (VM only); an OCI reference (container only) | `images`, `devvm:4033-4066` |
| GPU | none, `--gpu` (containers only) | `devvm:4403-4406`, `devvm:4108-4133` |
| `setup-dev` parts | any subset of six (ordinary machine); the site's enrolment (agent machine) | `devvm:6355-6356`, `devvm:6496-6499` |
| Host, found | virtiofsd new enough to serve as the user or not; live snapshot with a share possible or not; AppArmor mediating sockets or not | `devvm:2255-2266`, `devvm:4866-4899`, `devvm:2375-2403` |

Compared with `product-statement.md`, "Its variants": the same eight axes. Two
differences:

- The statement's host row does not name AppArmor (a host whose AppArmor mediates
  sockets, where `create` stops once until a rule is added, `devvm:2375-2403`). Small.
- The code also branches on `DEVVM_LIBVIRT_URI` (`qemu:///system` by default,
  `qemu:///session` possible: `devvm:2246-2248`, `devvm:2216`, `devvm:4495`); the
  statement does not list it. It is a setting rather than a product variant; named for
  completeness.

**The first screen** (README lines 1-25) names the backends (VM by default, Podman or
Docker container) and Claude Code by a second command. It does not name: agent
machines, a machine from a Git remote, a machine without the shared checkout, the
choice of guest, the GPU. See F1.

## Findings

### F1: the first screen does not show which variants exist

> "It has the project's dependencies installed and the checkout shared into it, a second command adds Claude Code, and by default it holds none of the workstation's credentials." (README:6-7)

What is wrong: a reader who stops here knows two of the eight axes (backend, and
Claude Code by `setup-dev`). Agent machines, machines from a Git remote and machines
without the shared checkout are built (`devvm:4439-4448`, `devvm:3463`,
`defaults.env:67`), as are five further guests and `--gpu`; none is named. "The
checkout shared into it" reads as always; it is the default for an ordinary machine of
a checkout only.

Source: `product-statement.md:53-64`; `devvm:4439-4448`, `devvm:1061-1067`, `images`,
`devvm:4403-4406`.

Corrected wording (one sentence added after the first paragraph): "Besides the
default, a machine can be made from a Git remote without a checkout here, without the
shared checkout, as an agent machine that gets nothing of yours, with Ubuntu or Rocky
instead of Debian, or as a container with the host's NVIDIA GPUs: see
[Which machine when](#which-machine-when)."

### F2: "no login forwards an SSH agent" is false where the site allows it

> "It has `sudo` there; no login forwards an SSH agent, and the machine sees only the folders `devvm create` names." (README:18-19)
>
> "No connection forwards an SSH agent." (README:46, table row "Which credentials are in reach?")

What is wrong: with `DEVVM_SSH_FORWARD_AGENT=1` in `site.env`, `devvm ssh -A` forwards
the agent into an ordinary machine, with a warning only (`devvm:1864-1884`,
`defaults.env:21-23`). The README says so itself in "What devvm does not protect"
(README:171-173), so the first screen and the table contradict it.

Source: `devvm:1864-1884`; `defaults.env:21-23`.

Corrected wording (README:18-19): "It has `sudo` there; no login forwards an SSH agent
unless your site settings allow it, and the machine sees only the folders that
`devvm create` names." Table cell: "No connection forwards an SSH agent, unless
`site.env` allows `devvm ssh -A`; never into an agent machine."

### F3: "The agent's root rights end at the machine" holds for some variants only

> "**The agent's root rights end at the machine.**" (README:18)

What is wrong: the heading is unqualified, but it holds only for a VM on a host where
devvm serves the shared folders itself (virtiofsd with `--translate-uid`, 1.13 or
later, `qemu:///system`, devvm not run as root: `devvm:2255-2266`). Elsewhere root in a
VM can leave a setuid-root program in a writable shared folder (`devvm:2213-2228`,
README:174-177). For containers, root shares the host's kernel, and with Docker or
rootful Podman root of the machine is root of the host unless ids are mapped
(`devvm:2149-2172`); devvm then refuses writable shares, but read-only ones and the
kernel remain. Section 5 of the README states these limits; the first screen does not
point to them.

Source: `devvm:2149-2172`, `devvm:2213-2228`, `devvm:2246-2266`; README:166-168,
174-177.

Corrected wording: "**In a virtual machine, the agent's root rights end at the
machine.** It has `sudo` there; ... (exceptions: [What devvm does not
protect](#what-devvm-does-not-protect-and-does-not-do))."

### F4: "named after the project and the branch" does not hold for every machine

> "**Machines have names, not ids:** the project and the branch. A command acts on the machine of its checkout." (README:22-23)

What is wrong: a machine from a Git remote, and so every agent machine, is named with
`-n NAME` (`devvm:1096-1097`: "create --from needs the VM's name"); it has no checkout
here, and a command reaches it only with `-n`. A detached HEAD has no default machine
(`devvm:1099`). The sentence does not say it is about an ordinary machine of a
checkout.

Source: `devvm:1070-1101`; help, `create --from`: "with -n VM: a VM from a Git remote".

Corrected wording: "**Machines have names, not ids:** a machine of a checkout is named
after the project and the branch, and a command acts on it; any other is named at
`create` and addressed with `-n NAME`."

### F5: on Ubuntu 24.04 (and 22.04) hosts, `create` makes no "clean" with a shared folder

> "It says which folders it shares, downloads the image, says what it waits for, saves the state \"clean\" and prints the next commands." (README:116-117)
>
> "In a virtual machine, `create` saves the state \"clean\"; `devvm reset` lists unpushed work in the machine and asks, then returns to it." (README:41)

What is wrong: where QEMU cannot take a live snapshot of a VM with a shared folder,
`create` ends "ready, but without the snapshot \"clean\"" (`devvm:4866-4899`); the
requirements name Ubuntu 24.04 (`design/requirements.md:346-350`), and CI moved the e2e
host off ubuntu-24.04 for this (`.github/workflows/tests.yml:61-64`). Step 1 lists
Ubuntu 24.04 without this caveat, and step 6 (`devvm reset`) then fails with "No
snapshot \"clean\"" (`devvm:5043`). `draft-notes.md:22` knows the gap and left it out
on purpose; the sentences still read as true for every host they list.

Source: `devvm:4866-4899`, `devvm:5043`; `design/requirements.md:346-350`.

Corrected wording, step 1, after the Ubuntu lines: "On Ubuntu 22.04 and 24.04,
`create` cannot save the state \"clean\" of a machine with a shared folder while it
runs; it says so and prints the three commands that take it with the machine off." And
README:41: "... `create` saves the state \"clean\" (on Ubuntu 22.04 and 24.04 hosts, by
a step it prints) ...".

### F6: Ubuntu 26.04: `create` stops once for an AppArmor rule, which "Getting started" does not say

> "Debian 13, Ubuntu 24.04 and 26.04: `sudo apt install ...`" (README:62-63), then step 4 "`devvm create`" (README:107-117)

What is wrong: on a host whose AppArmor mediates unix sockets, `create`, `start` and
`reset` stop until a rule for devvm's sockets is installed, and print the two commands
(`devvm:2375-2403`); the reference names Ubuntu 26.04 as such a host
(`docs/reference.md:317-326`), and CI installs the rule before its e2e run
(`.github/workflows/tests.yml:104-110`). A reader on 26.04 meets a stop the path does
not mention. Unlike F5, `draft-notes.md` does not name this gap ("the AppArmor rule"
is listed as moved to the reference under "Shared folders", not as a gap in the path).

Source: `devvm:2375-2403`; `docs/reference.md:317-326`.

Corrected wording, step 4: "On Ubuntu 26.04 the first `create` stops once and prints
two `sudo` commands that let QEMU reach devvm's shared folders; run them, then
`devvm create` again."

### F7: `devvm setup` does not stop on a missing program where Podman or Docker is installed

> "If a program from step 1 is missing, it prints the line to paste and stops with nothing written." (README:82-83)

What is wrong: when libvirt, virt-install, qemu-img or setfacl is missing but the
`podman` or `docker` command exists (only `--version` is tried,
`devvm:367-375`), setup says they are "needed only for VMs, not for machines in
containers", offers the pool `~/.local/state/devvm`, writes `site.env`, and ends with
"Next: ... devvm create --backend podman|docker" (`devvm:460-468`, `583-593`). A reader
on a workstation that has Docker installed, who skipped step 1, gets a container setup
and a pool under the home folder, which libvirt's QEMU user may not reach later
(`devvm:85-101`).

Source: `devvm:367-375`, `devvm:460-468`, `devvm:583-593`.

Corrected wording: "If a program from step 1 is missing, it prints the line to paste
and stops with nothing written; where Podman or Docker is installed, it sets up for
containers instead and says so: install the programs and run `devvm setup` again,
choosing the pool folder it offered first."

### F8: `reset` asks only when it found something unpushed

> "`devvm reset` lists unpushed work in the machine and asks, then returns to it." (README:41)
>
> "`reset` first lists what is unpushed in the machine's own repositories and asks" (README:200)

What is wrong: the question comes only where the list is not empty
(`devvm:5052-5056`); with nothing unpushed, `reset` reverts without asking.

Source: `devvm:5052-5056`; help, `reset`.

Corrected wording: "`devvm reset` lists unpushed work in the machine and, if there is
any, asks before it returns to it."

### F9: "Test runs" leaves out machines made from a remote

> "`devvm test --no-reset ARGS` runs in the machine as it is, and is the only form for a container. A machine without a shared checkout gets the branch pushed first." (README:319-320)

What is wrong: `--no-reset` is also the only form for a machine made from a Git remote
(so for every agent machine): `test` refuses a reset there (`devvm:6088-6092`). Such a
machine has no shared checkout but gets nothing pushed (`devvm:6110`: the push
only where no stored definition exists).

Source: `devvm:6085-6092`, `devvm:6106-6113`.

Corrected wording: "... and is the only form for a container and for a machine made
from a remote. A machine of this checkout without the shared checkout gets the branch
pushed first."

### F10: `devvm ip` for Podman is not where the machine's ports are reached

> "devvm ip               # the machine's address, where its ports are reached" (README:197)

What is wrong: for a Podman machine `ip` prints `127.0.0.1:PORT`, the published port of
its sshd only (`devvm:1512`, `devvm:4243`); its other ports are not published.

Source: `devvm:1512`, `devvm:4239-4244`.

Corrected wording: "devvm ip               # the machine's address (a Podman
machine: 127.0.0.1 and the port of its SSH)".

### F11: a container also takes an OCI image reference

> "For a container the name is the distribution's own image as its publisher updates it." (README:339-340)

What is wrong: incomplete. Besides the six names, a container takes any OCI image
reference (`REGISTRY/PATH[:TAG][@sha256:HEX]`), and refuses a cloud image's URL
(`devvm:4036-4045`). The README names the URL form for VMs only.

Source: `devvm:4033-4066`; `product-statement.md:61`.

Corrected wording: "For a container the name is the distribution's own image as its
publisher updates it, and any other image can be given by its OCI reference, such as
`docker.io/library/debian:13`."

### F12: "An agent machine gets neither" is ambiguous about the Claude token

> "With a Claude token passed by `setup-dev`, everything in the machine can use that Claude account. Where `site.env` allows `devvm ssh -A`, that login forwards the SSH agent. An agent machine gets neither." (README:171-173)

What is wrong: an agent machine gets neither the shared token of `site.env` nor a
forwarded agent, but `setup-dev --claude-token-file FILE` passes a token into it
(`devvm:6477-6479`, `devvm:6496-6499`; help). `draft-notes.md:145-147` notes this.
Read as written, the sentence says an agent machine never holds a Claude token.

Source: `devvm:6477-6499`; help, `setup-dev [--claude-token-file FILE]`.

Corrected wording: "An agent machine gets neither the shared token nor a forwarded
agent; a token named with `setup-dev --claude-token-file` goes in."

### F13: the refusal of writable shares covers rootful Podman too

> "Docker needs the group `docker`, and devvm refuses a writable shared folder with it unless Docker maps user ids, since files that root writes in the container would be root's on the workstation." (README:277-280)

What is wrong: incomplete. The same refusal applies to Podman when it runs as root
(devvm run as root), where root of the machine is root of the host
(`devvm:2167-2172`, `devvm:2176-2179`).

Source: `devvm:2149-2179`.

Corrected wording: add "The same holds for Podman run as root."

### F14: `tests/run.sh e2e` also makes containers

> "tests/run.sh e2e       # real machines; needs KVM and libvirt" (README:367)

What is wrong: `tests/e2e/containers.sh` makes a Podman and a Docker machine and needs
rootless Podman with subordinate ids and Docker; without them it skips, unless
`DEVVM_E2E_REQUIRED` is set (`tests/e2e/containers.sh:1-25`, `tests/run.sh:62-66`).

Source: `tests/e2e/containers.sh:1-25`.

Corrected wording: "tests/run.sh e2e       # real machines; needs KVM and libvirt,
and for the container tests rootless Podman and Docker (skipped without them)".

### F15: devvm's messages point to README sections whose content moved to `docs/reference.md`

> (no line of the README: the README is where devvm's own messages send the reader)

What is wrong: devvm's messages and help cite README sections for content that is now
only in `docs/reference.md`:

- AppArmor rule: "(README, \"Shared folders are served as you\")" (`devvm:2386`,
  `devvm:2400-2401`; `defaults.env:26-28`). The README has no such passage; the
  reference has it (`docs/reference.md:292`, `317-336`).
- Docker's FORWARD policy: "(README, \"Machines in containers\")" (`devvm:4164-4165`).
  The README's "Machines in containers" does not mention it; the reference does
  (`docs/reference.md:730-735`).
- `ssh -A` and `DEVVM_SSH_FORWARD_AGENT`: help "(README)" (`devvm:1505`); the README
  names the setting only in passing (README:172), the reference explains it
  (`docs/reference.md:454-470`).
- `cp` stopping at a link: help "(README)" (`devvm:1511`); only the reference has it.

The old text told readers these things where the messages point; the new text holds
them, but not there. `draft-notes.md` does not mention the messages.

Source: as listed.

Corrected wording: either one line per such section of the README ("Details,
including the AppArmor rule devvm asks for: [reference](docs/reference.md#shared-folders)"),
or the messages changed to cite `docs/reference.md` (a code change; see the questions
below).

### F16: "Another distribution: the system the project targets" has no line in `why.md`

> "| Another distribution | The system the project targets: Ubuntu 22.04, 24.04, 26.04, Rocky 9, 10 | | `create --image ubuntu:24.04` |" (README:153)

What is wrong: the column says what each choice is for. Every other row of it rests on
a line of `why.md` (`[answered]` W11, W15/W20 for containers; `[record]` scenarios for
agent machines and the tester of a fixed commit, `why.md:102-106`). For guests,
`why.md` has none. The requirements hold an owner's quote on it
(`design/requirements.md:356-360`, "support both as a host and as a guest all supported
stable versions of Debian, Ubuntu and Rocky"), which `why.md` did not take over. Low
weight: the purpose is plain from the code.

Source: `why.md` (no line); `design/requirements.md:356-360`.

Corrected wording: none needed in the README; add the requirements' quote to `why.md`
as a `[record, quoting the owner]` line under "Pull".

## Questions about the code itself

- Q1: setup treats an installed `docker` or `podman` command as reason to set up for
  containers (`devvm:367-375`, `460-468`), even where the person wants VMs and only
  forgot libvirt. Should setup say which way it took and how to get the other, and
  should a pool under the home folder be offered when libvirt may follow?
- Q2: messages and help cite README sections that no longer hold the content (F15).
  Should they cite `docs/reference.md`, or should the README keep a line per section?
  `install.sh:47` also points to "the prerequisites in README.md", which now are step 1
  plus the reference for Rocky and Docker hosts.
- Q3: `own_virtiofsd` decides by the options virtiofsd offers (`devvm:2258-2263`), not
  by its version; the README and requirements speak of "1.13 or later". Consistent as
  long as 1.13 is the first release with all three options; not checked against
  virtiofsd's history.
- Q4: `reset` asks only when something is unpushed (F8). Intended (the help says the
  same), noted only because two README sentences read otherwise.
- Q5: `docs/reference.md` is not the old text unchanged: three passages differ from
  `upstream/main:README.md` (the `[Y/n]` question, help outside a repository,
  `shellcheck`). Each correction matches the code (`devvm:1700-1705`, `devvm:1094`,
  `tests/run.sh`), so they are right; the brief's description "carried over" is not
  exact.

## Checked and found correct

Commands, options, paths, output sketches:

- Install: the clone URL and `install.sh` (`install.sh:6-7`); it calls neither `sudo`
  nor a package manager, and says when `~/.local/bin` is not on `PATH`
  (`install.sh:41-45`).
- Prerequisite lines: Debian 13, Ubuntu 24.04/26.04, and 22.04 without `virtiofsd`
  (`devvm:65-75`); `sudo usermod -aG libvirt $USER` (`devvm:39`, `157`); "Ubuntu 22.04
  ... unit tests only, not tried with virtual machines" (`design/requirements.md:355`).
- Setup: writes `~/.config/devvm/site.env` (`devvm:173`); the pool question and its
  default `/var/lib/libvirt/images/devvm`; "about 100 GB per machine" (setup's text,
  `devvm:479-480`); the stop with `sudo install -d -o USER ...` (`devvm:541-545`); the key
  question; "Make VMs agent machines by default? [Y/n]" with Enter meaning yes on a
  first run (`devvm:474-475`, `501-504`); `create` then refuses and names
  `devvm create --no-agent` (`devvm:4444-4448`). Three questions when answered `n`.
- `devvm init` writes `.devvm/config.env` with the `DEVVM_PACKAGES` line commented
  (`devvm:701-724`); packages are installed by cloud-init at create.
- `create`: default size 8 cores, 16384 MB, 80 GB (`defaults.env:11-13`); each value with
  its origin, Enter keeps it, Enter confirms (`devvm:1653-1708`); prints its shares,
  downloads, waits, takes "clean", prints the next commands (`devvm:4510-4640`,
  `3170-3215`).
- `setup-dev`: Claude Code and five further parts, their names (`devvm:6355`, help);
  `--parts git,claude` gives exactly these two (`devvm:6385-6405`: a name without sign
  starts a fresh set); `--parts git`, `--parts -openspec`; prints the set before it
  installs (`devvm:6453-6469`).
- Step 6: `snapshot dev`, `reset dev`, `destroy` (`devvm:6540-6550`, help); reset leaves
  the shared checkout (the revert acts on the VM's disk and memory only).
- Usage block: every command and its comment against the help, including `prune`'s
  seven days, `snapshot -l/-u/-d`, `save`, `start` waiting for SSH; `devvm` without
  arguments prints the commands (`devvm:828-830`).
- Machine names `<repository>-<branch>` (`devvm:728-734`, `1070-1074`), `use`, `-n`.
- Shared folders: `/workspaces/<folder>` (`defaults.env:66-67`), writable; the main git
  directory of a linked worktree; `DEVVM_MOUNTS` fixed at create; served as the user
  where devvm runs virtiofsd, else a warning (`devvm:2219-2227`, `4520-4525`).
- Push and fetch: the comments match the help; the machine gets no upstream credentials
  (`devvm:1916-1935`).
- `cp`: the two examples (`:PATH` for this checkout's machine, relative to the home
  folder); no size limit (`docs/reference.md:571`).
- A VM from a remote: `-n NAME create --from`, the trust question once and on change,
  `--trust-unread-definition`, `--commit`, `--work`, `--branch` (help); the clone
  without credentials (`devvm:4643-4650`).
- Machines in containers: same commands, no libvirt needed (`devvm:831-846`); `reset`,
  `snapshot`, `save` refused naming a VM (`devvm:1603`, `4794`, `5037`, `5358`);
  Docker left out of the packages and said (`devvm:4220-4230`); subuid entries not
  checked by devvm (no `subuid` in `devvm`); `--gpu` tested with stand-ins only (no
  e2e test passes `--gpu`).
- Agent machines: no share, no forwarded agent, no git identity, no shared token; the
  mark outside the machine, read first, unreadable stops (`devvm:186-232`);
  `setup-dev` runs the enrolment (`DEVVM_ENROL_*`); `add-work`.
- Configuration: four layers (`devvm:4-7`, `defaults.env:1-3`); `DEVVM_MAX_*` from
  `site.env`, a project cannot raise them, none by default (`defaults.env:15-19`,
  `devvm:1632-1647`).
- The guest's image: six names (`images:18-23`), `devvm images`, dated builds with
  checksums; a download with another checksum is not used (`devvm:1325-1330`).
- Project configuration: `config.env`, `provision.sh` once after the packages as the
  VM user (`devvm:3110-3121`), `commands.sh` with `project_cmd_NAME` (`devvm:1436`,
  `6582`).
- Updating: `update` pulls, at a tag says nothing to pull (`devvm:783-791`); `version`;
  `--version` without the network, naming `werkstatt-update` where the clone holds
  `stable` of origin (upstream has a `stable` branch, so a clone of it does; run:
  "... a candidate: not on stable of origin (...; werkstatt-update --status asks
  GitHub)").
- Developing: `tests/run.sh` default suites (`tests/run.sh:24`), the pre-push hook
  (`.githooks/pre-push`), CI on pull requests (`.github/workflows/tests.yml:5-7`).
- "What devvm does not protect": the shared checkout with `.git`; no network rule
  (no code limits outbound traffic; Docker machines get an own network without
  inter-container traffic, `devvm:4234-4244`, which limits who reaches them, not what
  they reach); containers share the kernel; `.devvm/` runs on the workstation, only
  `create --from` asks; the two opt-ins; older virtiofsd and the warning at `create`,
  `start`, `reset`; not built: GPU for VMs (`devvm:4403-4406`), non-x86_64 hosts,
  changing shares after create, `devcontainer.json`.
- Links: all 16 anchors into `docs/reference.md` exist (its headings, GitHub's slug
  rule; "The guest's image" gives `the-guests-image`); the five internal anchors exist;
  `LICENSE` exists.

Variant scope of the sentences outside variant-named sections:

| Where | Holds for | Says so? |
|---|---|---|
| First screen, paragraph 1 | ordinary machine of a checkout, shared (credentials: by default) | partly ("by default" for credentials only); F1 |
| Bullet 1 | VM on a host where devvm serves shares; not older hosts, not containers fully; `-A` where allowed | no; F2, F3 |
| Bullet 2 | all backends (`--no-wait` aside) | not needed |
| Bullet 3 | ordinary machine of a checkout | no; F4 |
| Comparison table, "With devvm" | the default VM of a checkout; rows 2 and 3 say "in a virtual machine", row 6 says containers differ | mostly; row 1 does not name the shared, ordinary case; F2, F5 |
| Getting started | the default VM | yes (its opening) |
| Usage | all, with `save`, `snapshot`, `reset` for VMs only | yes |
| Machine names | machines of a checkout | implicitly; `-n` named |
| Shared folders | ordinary, shared; the ownership paragraph says VM | yes |
| Test runs | VM of a checkout; container and unshared named | partly; F9 |
| Configuration, Project configuration, Updating | all | not needed |

Motives (sentences on why devvm exists, what its author wanted, whom it is for):

| Sentence | Line of `why.md` | Marker |
|---|---|---|
| "It is for people who let a coding agent work on their code, have become uneasy ..., and do not want to become experts ..." (README:9-11) | W17 (`why.md:225-229`), W14 | `[answered] [stand-in]` |
| "devvm's author wanted \"some VM that works\" with the repository, its dependencies, Claude and commands for the machine's life" (README:29-30) | W5, W10 (`why.md:179-181`, `201-202`) | `[answered] [stand-in]` |
| "... without first learning the tools underneath" (README:30) | W8 (`why.md:190-193`: "too general and actually too capable: I need to know and understand what I want from them"); W14 is about the colleague | `[answered] [stand-in]`; a paraphrase, fair to W8 |
| "It became a tool for others from the view that an agent can only be left to work when what could do real damage is out of its reach" (README:31-32) | W9 (`why.md:194-197`), W19 | `[answered] [stand-in]`; "real damage" softens "more damage than what one is willing to absorb" |
| "... most people will run agents directly on their workstation unless isolating them is a very short path" (README:32-33) | W13, W16 (`why.md:207-208`, `219-221`) | `[answered] [stand-in]` |
| "Machines have names, not ids" among the first three | W7, W12, W22 | `[answered] [stand-in]` |
| Containers "for a workstation without libvirt or without the rights for it" (README:149, 55-56) | W15, W20 | `[answered] [stand-in]` |
| Containers for "the host's NVIDIA GPUs" (README:149) | W11 | `[answered] [stand-in]` |
| Agent machine "an agent that works and pushes by itself" (README:150, 289) | "For whom", requirements table (`why.md:102-106`) | `[record]` |
| Without the shared checkout, "one that tests a fixed commit" (README:152) | same | `[record]` |
| Another distribution, "the system the project targets" (README:153) | none | F16 |

Sentences on what a reader would do without devvm, against `spares.md`:

| Sentence | Row in `spares.md` | Its source |
|---|---|---|
| "the agent runs on the workstation itself, where a command it may run can use whatever its user can" (README:13-14) | D, "What stays in reach" (`spares.md:217-238`) | code.claude.com Security, Sandbox, Authentication |
| "Or it runs in a devcontainer or a hand-made virtual machine, set up and looked after with tools of their own" (README:15-16) | A, B | the tools' docs |
| Table row 1, VM by hand / container by hand | B6, B9; C3 | `man virt-install`, kbase/virtiofs; Docker bind mounts, userns-remap |
| Row 2 | B11, B12; C7 | `man virsh`, kbase/snapshots; `--help` |
| Row 3 | B3 | cloud.debian.org |
| Row 4 | B5 | cloud-init user_groups |
| Row 5 | B6, B7 | `man virt-install`, `man virsh` |
| Row 6 | A4; C4 | VS Code use-docker-kubernetes; `man podman-run`, Docker postinstall |
| Row 7 | A "What is in reach"; D | VS Code sharing-git-credentials; Claude Code Security |
| Row 8 | A7; B13 | `devcontainer up --help`; `man virsh` |

All rows found. The cells are shortened as `draft-notes.md:124-128` says (credential
helper, memory setting left out); nothing in them goes beyond its row.

Built, not only specified: nothing in the README presents a proposal as built. GPUs for
VMs are under "Not built"; `--gpu` and Ubuntu 22.04 are marked as tested with
stand-ins or unit tests only.

What the old text told its readers: its opening (before "Prerequisites") is in the
README or dropped on purpose (`draft-notes.md:19-20`); from "Prerequisites" on it is in
`docs/reference.md`, with the three corrections of Q5. Exception: what devvm's own
messages send readers to the README for (F15).

## Could not check

- No output of `setup`, `create`, `setup-dev`, `reset` was seen running; all from the
  code.
- That Ubuntu 26.04 is the host whose AppArmor stops `create` (F6) rests on
  `docs/reference.md:317` and CI's workflow, not on a run.
- "`virtiofsd` 1.13 or later", and that Ubuntu 22.04 and 24.04 have older ones: from
  `design/requirements.md:299`, `376` and the code's comment (`devvm:2250`), not from a
  host (Q3).
- The "Without devvm" column: only against `spares.md`, which ran none of those tools.
- That a rootless Podman machine's reach matches the reference's trial
  (`docs/reference.md:802`); not repeated.
- Whether `docker`/`podman` installed but unusable changes F7's path further (setup
  checks only `--version`).

## True, but possibly not needed by the readers (suggestions)

- "its output names `werkstatt-update`, a command of another tool, which devvm does
  not need" (README:360-361): explains a name the reader of this README has no reason
  to meet; it only answers a question that the output raises.
- "The mark that says so is kept outside the machine and read before any project
  file; a mark that cannot be read stops the command." (README:291-292): how the rule is
  enforced, not what the reader does; the reference has it.
- "`--commit`, `--work` and `--branch` choose the definition and the repository to work
  on separately." (README:260-261): three options without saying when one needs them;
  the help lists them.
- "A copy out is checked before anything is written; its size is not limited."
  (README:241): checks the reader cannot act on; the reference has them.
- "The steps of the other ways were taken from their own documentation and help; none
  of them was run." (README:49-50): true and honest, but reads as a note of the
  research rather than for a user; perhaps a footnote.
- "`git config core.hooksPath .githooks` switches on the pre-push hook ..." and "CI
  runs on pull requests" (README:372-373): for contributors only; fine in
  "Developing devvm", not needed elsewhere.
