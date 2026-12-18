# Fact check of the README draft

Checked: `README.md` of the worktree `why-c` (draft of commit f0dfd3b) against the code,
`./devvm --help`, `./devvm images`, `defaults.env`, `images`, `install.sh`,
`cloud-init/user-data.tmpl`, `container/Containerfile`, `.github/workflows/tests.yml`,
`tests/run.sh`, `LICENSE`, `git show upstream/main:README.md`, the headings of `docs/*.md`,
and of the research folder `product-statement.md`, `why.md`, `spares.md`, `draft-notes.md`.
Not reviewed by a person. Line numbers: `README.md:N` is the draft; `devvm:N` the script at
this worktree.

## Part 1: findings

Ordered by weight. Each: the quoted line, what is wrong, the source, a corrected wording.

### F1 The first screen does not name agent machines or the machine from a remote

- Quoted: README.md:3-24 (the first screen) names a VM and a Podman or Docker container,
  and "By default ..." for the system and the sharing; it does not name agent machines,
  a machine made from a Git remote, or a machine without a shared checkout.
- What is wrong: by my list from the code (Part 2), the variants are the backend
  (libvirt VM; Podman or Docker container, `--gpu` only there), the kind (ordinary; agent
  machine), the source (the current checkout; a Git remote with `-n NAME create --from`),
  the files (shared checkout; nothing shared, `push`/`fetch`; extra `DEVVM_MOUNTS`), the
  guest (six short names, or a URL / an OCI reference). A reader who stops after line 31
  knows only the backends. This weighs more because `devvm setup` proposes agent machines
  as the default (Enter is yes on a first run), so the first command a reader meets after
  setup is about a variant the first screen never names.
- Source: devvm:472-475, 499-511 (setup's question, Enter = yes); devvm:4444-4448
  (`create` refused, names `--no-agent`); devvm:1493-1503 (help, `create --from`,
  `--agent`); product-statement.md:42-44 (rows "Kind of machine", "Where the project comes
  from", "How the files get in").
- Corrected wording (one bullet added to the first screen's list): "- A machine can also
  be made from a Git remote instead of a checkout, and as an *agent machine* that shares
  nothing with the workstation and holds none of your keys, identity or Claude token
  ([Agent machines](#agent-machines)); `devvm setup` offers that as the default."

### F2 The first screen promises damage kept out of reach; the default undoes part of it

- Quoted: README.md:5-7 "It lets a coding agent ... work freely in that machine, with what
  could do more damage than its user is willing to absorb kept out of reach".
- What is wrong: in the default (an ordinary VM, checkout shared read-write), the checkout,
  its `.git` included (for a linked worktree the main repository's git directory too), is
  writable from the machine; hooks and `.devvm/` files changed there run on the
  workstation. The draft says so itself, but only at README.md:158-161. `spares.md` counts
  this as "goal undone" for devvm's default (P3). The first screen states the protection
  without the limit.
- Source: defaults.env:63-67; devvm:1992-2004 (`plan_mounts` shares `REPO_ROOT` and the
  git common dir); devvm:1004 and 1459 (`.devvm/config.env` and `commands.sh` of the
  checkout are sourced on the host); spares.md:155, 190 (P3).
- Corrected wording: "... with your keys, tokens and the rest of your files out of reach.
  The checkout it works in stays writable, hooks included, unless the machine is made
  without it ([what it can reach](#what-the-machine-can-reach-and-what-it-cannot))."

### F3 `devvm cp`: links leading out do arrive

- Quoted: README.md:259-261 "ownership, setuid bits and links leading out do not arrive,
  and it stops at a link in the destination."
- What is wrong: out of a VM, a link with an absolute target is kept as a link on the host
  (not followed), and a relative link that leads out of what was copied but stays inside
  the destination folder is kept too; both are listed as "kept as links that lead out of
  what was copied". Only a relative link that leads out of the folder the copy goes into
  stops the copy (nothing is written). Ownership and setuid/setgid bits: correct
  (`--no-same-owner --no-same-permissions`).
- Source: devvm:5710-5731 (`cp_links`: `/*) echo "kept: ..."`; `refused` only for a
  relative target outside the destination); devvm:5925-5937, 5982.
- Corrected wording: "Owner and setuid bits do not arrive; a relative link that leads out
  of the destination folder stops the copy, and other links arrive as links, not followed,
  and are listed. It stops at a link in the destination."

### F4 "no command removes that key": not for agent machines

- Quoted: README.md:143-145 "`destroy` keeps ... the machine's host key in the pool, so
  that a machine made again under that name keeps its identity; no command removes that
  key."
- What is wrong: holds for an ordinary machine only. `destroy` of an agent machine removes
  its host key, and `create --agent` replaces an existing key; the help says so ("an agent
  machine's host key goes too").
- Source: devvm:5263-5266 (VM), 4343-4344 (container); devvm:4270-4273, 4575-4580; help
  line of `destroy`.
- Corrected wording: "... keeps the base image and, for an ordinary machine, its host key
  in the pool, so that a machine made again under that name keeps its identity; no command
  removes that key. An agent machine's key goes with it."

### F5 The command block is not what `devvm --help` prints

- Quoted: README.md:243 "`devvm` without arguments, or `devvm --help`, prints every command
  with its options:" followed by a block of grouped lines (README.md:245-257).
- What is wrong: the help lists each command on its own line with its options and long
  explanations (about 100 lines); the block is a summary in other words, and shows no
  options. Without arguments, `devvm` prints the help and exits with status 1 (devvm:6580).
  The help also lists the project's own commands (`.devvm/commands.sh`), which the block
  does not say.
- Source: `./devvm --help` (run); devvm:6580.
- Corrected wording: "`devvm --help` (or `devvm` alone) prints every command with its
  options, and the project's own commands; in short:"

### F6 Token file: not only `site.env`

- Quoted: README.md:152-153 "It gets a Claude Code token only if `site.env` names a token
  file (`DEVVM_CLAUDE_TOKEN_FILE`)".
- What is wrong: for an ordinary machine, `setup-dev` reads `DEVVM_CLAUDE_TOKEN_FILE` as
  every other setting: from `site.env`, a project's `.devvm/config.env`, or the
  environment (later wins). Only the agent machine's path reads the `site.env` line
  separately (`SITE_CLAUDE_TOKEN_FILE`), and refuses it. Also, the token is sent only when
  `claude` is among the parts.
- Source: devvm:875-878, 1004 (order of sourcing); devvm:1049; devvm:6516-6533.
- Corrected wording: "It gets a Claude Code token only if `DEVVM_CLAUDE_TOKEN_FILE` names
  a token file (meant for `site.env`) when `setup-dev` installs Claude Code". See also Q1.

### F7 "On an Ubuntu 24.04 host": the condition is the host's QEMU, not the release

- Quoted: README.md:56-57 "(on an Ubuntu 24.04 host it names the commands that take it
  instead)".
- What is wrong: `create` leaves the VM without "clean" and names `stop`, `snapshot clean`,
  `start` wherever QEMU refuses a live snapshot of a running VM with a shared folder
  (error text "vhost-user"), found on Ubuntu 24.04; not on every 24.04 host for every VM
  (an unshared machine is not affected), and not limited to that release (22.04 untried,
  old README).
- Source: devvm:4859-4884 (`snapshot_take`), 4888-4899; upstream/main:README.md (Ubuntu
  24.04, "22.04 not tried").
- Corrected wording: "(where the host's QEMU cannot snapshot a running VM with a shared
  folder, as on Ubuntu 24.04, it says so and names the commands that take it)".

### F8 X11 and local commands are off always, not "by default"

- Quoted: README.md:49-50 "forwarding of the ssh agent, X11 and local commands is off by
  default"; README.md:149 "By default no ssh agent, X11 or local command is forwarded";
  README.md:151 "`devvm ssh -A` is refused unless `DEVVM_SSH_FORWARD_AGENT=1` stands in
  `site.env`."
- What is wrong: X11 and local commands are refused with "no setting of devvm allows it";
  only agent forwarding has a setting, and into an agent machine it is refused whatever
  the setting.
- Source: devvm:1857-1864, 1865-1868; help line of `ssh`.
- Corrected wording: "No X11 or local command is ever forwarded, and no ssh agent unless
  `DEVVM_SSH_FORWARD_AGENT=1` stands in `site.env`; into an agent machine, never."

### F9 Comparison "from the tools' own documentation": partly from devvm's code

- Quoted: README.md:60 "This comparison was made on paper, from the tools' own
  documentation"; README.md:55 "By hand: plan a snapshot, whose revert can fail."
- What is wrong: two of the by-hand facts rest on devvm's code comments, not on the other
  tools' documentation: the snapshot that cannot be reverted with the cloud-init CD left
  in (spares A11, devvm:4747-4749) and libvirt's virtiofsd as root (spares A7,
  devvm:2206-2212). Draft-notes.md:58-60 records the first.
- Source: spares.md:60, 64; draft-notes.md:58-60.
- Corrected wording: "This comparison was made on paper, from the tools' own documentation
  and, where it was silent, from devvm's own notes on them; nothing was timed."

### F10 By-hand sentences that hold for libvirt by hand only

The section names the general tools together ("libvirt by hand or through its graphical
manager, a development container, a container by hand", README.md:35-37); several "By
hand" lines hold for some of them only, and say not which.

- README.md:43-44 "By hand: set up a user and a key in the machine, then find its
  address." Holds for libvirt (spares A6, A8, D5). A devcontainer or a container is entered
  with `devcontainer exec` / `podman start -ai` (spares S3, B4, C5). Corrected: "With
  libvirt by hand: set up a user and a key in the machine, then find its address."
- README.md:45-46 "a shared folder needs settings on both sides, and files can show
  another owner inside than outside." Holds for virtiofs (spares A9, D4-D5) and for Podman
  without `--userns=keep-id` (C2); a devcontainer bind-mounts by default (S4). Corrected:
  "For a VM by hand, a shared folder needs settings on both sides ...".
- README.md:48 "By hand this is left to the user's own ssh configuration." Holds for
  libvirt (spares S6, row A); for a devcontainer the risk named is rootful Docker and the
  editor's forwarding (not read). Corrected: "With libvirt by hand, this is left to ...".
- README.md:51-52 "The general tools list machines by id or for every user of the host".
  Rootless Podman lists the person's own containers only (spares S8, row C, and
  spares.md:110). Also devvm's own `ls` lists every libvirt VM of the system connection,
  every user's (devvm:5466-5485; spares.md:163-165), so the contrast should rest on the
  default target and the question. Corrected: "libvirt and Docker list every user's
  machines, Docker by id, and remove whichever is named without a question. devvm's
  `ls` lists them too, but marks this checkout's; its commands act on that one unless
  `-n NAME` names another, and `destroy` asks first."
- README.md:41-42 "with no default offered" for cores, memory and disk: holds for
  virt-install; containers run unlimited unless set (spares S2). Corrected: "... and, for
  a VM, choose cores, memory and disk, with no default offered".

### F11 Readers who "know git, a shell and ssh", on a "Linux workstation": no line in why.md

- Quoted: README.md:9-10 "It is for people who let a coding agent work directly on their
  Linux workstation, have become uneasy about it, and know git, a shell and ssh."
- What is wrong: "let a coding agent work directly ... uneasy" rests on W33 `[answered]`
  and W1/W6 `[answered]`. "know git, a shell and ssh" has no line in `why.md`; it is the
  profile of `spares.md:29-34`, marked there "not on record; from the brief". "Linux" rests
  on W38 `[derived]` only. W24/W35 `[answered]` say the readers are "novice users" "not
  ready to become a containerization and virtualization expert", which the sentence does
  not contradict but does not carry either.
- Source: why.md:113-116, 148-153, 163-165; spares.md:29-34.
- Corrected wording: keep the clause only once the owner confirms the readers (an open
  point of the brief); until then "It is for people who let a coding agent work directly
  on their workstation and have become uneasy about it, without wanting to become experts
  in virtual machines or containers." (W33, W24).

### F12 `setup` without libvirt: stops only where no container tool is installed

- Quoted: README.md:99-100 "Where the packages are missing, it stops, prints the lines
  above and writes nothing."
- What is wrong: on a host with Podman or Docker, setup goes on without libvirt, offers
  the pool `~/.local/state/devvm` and ends with `devvm create --backend podman|docker`.
  It prints the line of this host's family, not "the lines above".
- Source: devvm:459-467, 573-590.
- Corrected wording: "Where libvirt's packages are missing and neither Podman nor Docker
  is installed, it stops, prints this host's install line and writes nothing; with Podman
  or Docker it goes on for machines in containers."

### F13 Messages and settings cite README passages that moved to `docs/`

- Quoted: README.md:229-233 (the bold line "Shared folders are served as you", which no
  longer says anything of AppArmor), and README.md:214-221 ("Machines in containers").
- What is wrong: devvm's messages send the reader to README "Shared folders are served as
  you" for the AppArmor rule (devvm:2386-2387, 2401-2402; defaults.env:25-28) and to README
  "Machines in containers" for the FORWARD policy of Docker machines (devvm:4164-4165).
  Neither is in the new README; both are in `docs/shared-folders.md:119ff` and
  `docs/containers.md:84-88`. The README links those files at the end of each section, so
  a reader gets there in two steps. On an Ubuntu 26.04 host, the host of the e2e CI, the
  AppArmor stop is one of "the stops a first user meets" (README.md:62-63 names only
  packages, group and pool; tests.yml "AppArmor rule for devvm's sockets").
- Corrected wording (README.md:63): "the stops a first user meets (missing packages, a
  missing group, the folder for the disks, on some hosts an AppArmor rule) each print the
  command that fixes them." And under "Shared folders are served as you", one sentence:
  "On hosts whose AppArmor mediates unix sockets, `create` stops once and prints the
  rule to add ([docs/shared-folders.md](docs/shared-folders.md))." The other way round is
  to change the code's references to `docs/` (Q4).

### F14 Writable shares and Docker in variant-neutral sentences

- README.md:46-47 "devvm shares the checkout, also that of a linked worktree, and gives
  the machine's user the ids of the workstation's." With the usual Docker, `create`
  refuses a writable shared checkout (devvm:4190-4204, 2191-2203). Corrected: add "(with
  Docker only where it maps ids; see below)".
- README.md:155-157 "The machine gets the checkout (...), the folders that `DEVVM_MOUNTS`
  names, and nothing else of the home folder." An agent machine gets no folder at all,
  and a machine from a remote none of the checkout (devvm:1061-1067, 4450). Corrected:
  "An ordinary machine gets ...; an agent machine, nothing."
- README.md:231-232 "Elsewhere `create`, `start` and `reset` warn about writable shared
  folders." The warning is given on `qemu:///system` only (devvm:2219-2220); a Docker
  machine is refused at `create` and warned about at `start` only if made before that
  rule (devvm:2970-2986). Corrected: "Otherwise, for a VM, `create`, `start` and `reset`
  warn about writable shared folders; a Docker machine with one is refused (see
  [Machines in containers](#machines-in-containers))."

### F15 "Not for hosts other than Linux on x86-64": a fact of the images, not of the code

- Quoted: README.md:75 "A Linux host on x86-64."; README.md:167-168 "and not for hosts
  other than Linux on x86-64."
- What is wrong: the six short names are amd64/x86_64 cloud images and the install lines
  name `qemu-system-x86`; the script has no check of the architecture (no `uname -m`,
  `x86_64` or `aarch64` in `devvm`), and the containers' base images (`oci=` in `images`)
  are multi-architecture tags. So it holds for VMs from the table; for containers it is
  untested, not excluded.
- Source: images:18-23; devvm:63-73; `grep -n 'uname -m\|x86_64\|amd64\|aarch64' devvm`
  (no hit).
- Corrected wording: "made and tested for Linux on x86-64 (the guests' images are
  x86-64 builds)". See Q2.

### F16 Smaller points

- README.md:42 "16 GB memory": `create` shows and asks "16384 MB" (defaults.env:12,
  devvm:1663-1672). Write "16 384 MB (16 GB)" or leave it; the reader sees MB.
- README.md:42 "80 GB disk" in a sentence valid for both backends: a container has no
  disk size (devvm:4215). "(a VM also 80 GB disk)".
- README.md:175 "Inside | `sudo` without a password ... | `sudo`": the container's user
  gets the same cloud-init user, `sudo: ALL=(ALL) NOPASSWD:ALL` (cloud-init/user-data.tmpl:19;
  devvm:4262-4290). Write "`sudo` without a password" in both columns, or only "Docker and
  Docker Compose | no Docker".
- README.md:176 "A clean state | snapshots, `reset`, `save`": `save` keeps the running
  state, it is no clean state. "snapshots and `reset`; `save` keeps the state over a
  reboot".
- README.md:178 "The host needs | ... | Podman or Docker": rootless Podman needs entries
  in `/etc/subuid` and `/etc/subgid`, Docker the group `docker` (README.md:217; old
  README "Prerequisites"; tests.yml step "Podman and Docker"). "Podman (subordinate ids)
  or Docker (the group `docker`)".
- README.md:201 heading "A VM from a remote" and "makes a machine": a container can be
  made from a remote too (`create --from ... --backend B`, help). The heading is cited by
  the help ("See "A VM from a remote" in the README"), so keep it; the text is right.
- README.md:119 `create` "downloads the image": for a container it builds devvm's image
  on the distribution's (container/Containerfile:1-14). Minor; the sentence is in the VM
  walk-through.
- README.md:290 heading "Help, and how devvm is developed" holds one line on the tracker;
  the development is under the next heading. "## Help".

## Part 2: the variants, from the code, and the product statement

My list from the code (before reading `product-statement.md`):

| Axis | Values | Where |
|---|---|---|
| Backend | libvirt VM (default); Podman container; Docker container | defaults.env:30-33; help `create --backend` |
| GPU | containers only (`--gpu`, NVIDIA Container Toolkit); refused for VMs | devvm:4402-4406, 4109-4125 |
| Kind | ordinary; agent machine (`--agent`, from a remote only; setup can make it the default) | devvm:4436-4449, 499-511 |
| Source | the current checkout; a Git remote (`-n NAME create --from`), also for ordinary machines | help; devvm:1061-1065 |
| Files | checkout shared read-write; unshared (`DEVVM_SHARE_WORKSPACE=0`, push/fetch); `DEVVM_MOUNTS` folders (ro/rw) and volumes | defaults.env:63-79 |
| Guest | six short names; a cloud image URL (VM) or OCI reference (container) | images:18-23; help `--image` |
| Machine name | per branch (default); kept across branches with `devvm use` | help `use` |
| Who serves shared folders (VM) | devvm's own virtiofsd as the user, or libvirt's as root with a warning | devvm:2240-2266 |
| Docker id mapping | usual Docker: writable shares refused; rootless or userns-remap Docker: allowed | devvm:2159-2170 |

Compared with product-statement.md:

- Agree: backend (with GPU), kind, source, files, guest, size, parts of `setup-dev`, host.
- In my list, not in the statement as variants: `devvm use` (one machine across
  branches; the statement has it only as "unless another is named", P4); Docker with id
  mapping (rootless or `userns-remap`), where writable shares are allowed
  (devvm:2159-2170). Both are settings rather than first-screen choices; the README covers
  the second only as "with the usual Docker install" (README.md:218), which is accurate.
- In the statement, not borne out by the code: P5 lists `test` among the commands "for a
  VM also"; `create`'s own last lines offer `devvm test --no-reset` for a container and
  for a machine from a remote (devvm:3197-3204). The README's command list ("run the
  project's tests, for a VM from the snapshot "clean"", README.md:252) is correct.
- The statement's "Host" row ("Linux, x86-64") rests on the images only; see F15.
- The statement says (product-statement.md:85) that agent machines and `create --from` are
  "a variant named in the statement"; the first screen still does not name them (F1).

## Part 3: why-sentences and their lines in why.md

| README | Rests on | Marker | Verdict |
|---|---|---|---|
| 5-7 "work freely ... more damage than its user is willing to absorb kept out of reach" | W13, W19 | `[answered]` | motive carried; the mechanism claim is F2 |
| 5 "or one's own tests and services" | W22 (first commit), W3 | `[record]`, `[answered]` | carried |
| 7 "without becoming an expert in virtual machines or containers first" | W24 | `[answered]` | carried |
| 9-10 "for people who let a coding agent work directly ... uneasy" | W33, W1, W6 | `[answered]` | carried |
| 9-10 "Linux workstation", "know git, a shell and ssh" | W38; none | `[derived]`; none | finding F11 |
| 66-67 "general tools ask their user to know first what to want" | W7 | `[answered]` | carried |
| 67-68 "an agent has to be surrounded by barriers before it can be left to work unwatched" | W13 | `[answered]` | carried |
| 68-69 "It began as a script for a VM that works, with the repository, its dependencies, Claude Code and the commands for the VM's life" | W17 | `[answered]` | carried ("Claude" in the quote; "Claude Code" is a fair reading) |
| 180-181 "A container fits where memory is short ..., a GPU is to be shared, or libvirt cannot be installed" | W40 | `[answered]` | carried; W40's third reason is "people without special groups or root privileges", which holds for Podman only (W25, Q4 of why.md); "libvirt cannot be installed" is a reading of it |
| 174 "Kernel: its own / the host's" | W39 | `[answered]` | carried |
| 297-298 "Most commits ... co-author line of a coding agent" | `git log upstream/main`: 111 of 121 with `Co-Authored-By` | (count, not a motive) | verified |

## Part 4: sentences about doing without devvm, and their rows in spares.md

| README | Row in spares.md | Source given there | Verdict |
|---|---|---|---|
| 12-13 the agent on the workstation, keys and tokens in reach, steps watched | E (spares.md:137-140) | reasoning, no page | carried; "watched" from W13 |
| 13-15 deciding system, login, repository, reach by hand | S1, S3, S4, S6 | pages listed per row | carried |
| 39-41 choose an image, verify, choose cores, memory, disk, no default | S1, S2; A4, A5, A7 | cloud.debian.org, debian.org/CD/verify, `man virt-install`, `man qemu-img` | "no default" for VMs only (F10) |
| 43-44 user and key, then address | S3; A6, A8 | cloud-init docs, `man virsh` | libvirt only (F10) |
| 45-46 settings on both sides, other owner | S4; A9, D4 | kbase virtiofs | VM by hand only (F10) |
| 48 left to the ssh configuration | S6, row A | reasoning | libvirt only (F10) |
| 51-52 listed by id or for every user, removed without a question | S8, S12; A12, B5 | `man virsh`, `devcontainer --help` | Podman by hand lists only one's own (F10) |
| 55 plan a snapshot, whose revert can fail | S10; A11 | `man virsh`, kbase virtiofs; the revert failure from devvm:4747-4749 | source is devvm's code (F9) |
| 60-61 on paper; each way by hand needed reading outside | indicator table, "Lookup ... outside" | counts A 3, B 2, C 1, D 3 | carried; "documentation" partly devvm's code (F9) |
| 61-64 with devvm the rest is in output, help, README; stops print the fix | V1-V5, P6; devvm podman "lookup in the product's documentation" | devvm code lines | carried; AppArmor stop missing from the list (F13) |

## Part 5: what was checked and found correct

- Commands, options and paths: `install.sh` lines and behaviour (install.sh:6-7, 38-48);
  the install lines per family (devvm:63-73), the Rocky socket line (devvm:139-145),
  `usermod -aG libvirt`; `~/.config/devvm/site.env`; the pool proposal and the
  `sudo install -d -o USER POOL` stop (devvm:459, 541-545); "Make VMs agent machines by
  default?" with Enter = yes on a first run, and `create` naming `--no-agent`
  (devvm:472-511, 4444-4448); `devvm create --no-agent`, `--image`, `--backend`, `--gpu`,
  `--from`, `--agent`, `-n NAME`; `DEVVM_SHARE_WORKSPACE=0 devvm create` (the code's own
  hint, devvm:4193); `devvm setup-dev --parts git,claude` (help); `devvm images` output
  (run: the six names as listed); `/workspaces/<folder>` (defaults.env:68).
- The output sketch of `create` (README.md:122-127): the lines are those of `next_steps`
  and `clean_said` (devvm:3170-3197, 4901-4906), shortened as marked; the name follows the
  rule `<repository>-<branch>` (`./devvm --help` shows `devvm-why-c`).
- Size 8 / 16384 MB / 80 GB with origins, Enter keeps, `[Y/n]` (defaults.env:11-13,
  devvm:1653-1702); site caps not raisable by a project (devvm:999-1006).
- Pinned images with sha256 (images:18-23); containers by the tag (`oci=`).
- Host key made on the host before the first connection and checked strictly
  (devvm:1413-1421, 4581-4584, 1782-1784); `ssh -G` check against the user's configuration
  (devvm:1829-1891).
- Git name and email copied at `create` and by `setup-dev` for ordinary machines, not for
  agent machines (devvm:3031-3038, 6514-6515).
- `destroy` asks first, for VMs and containers (devvm:5245-5247, 4325-4327); `reset`
  lists unpushed work and asks, and is refused for containers (devvm:5035-5045); `reset`
  does not revert shared folders.
- `devvm ls` lists every machine, `*` marks this checkout's (devvm:5453-5485).
- Served-as-you conditions: `qemu:///system`, devvm not as root, a virtiofsd with
  `--translate-uid` and the migration options (1.13 by the code's comment)
  (devvm:2250-2266); refusal of device nodes and root-owned files as described
  (devvm:2228-2236).
- Docker: writable shares refused where ids are not mapped (devvm:2149-2203); Podman
  rootless with `--userns=keep-id`, sshd on 127.0.0.1 (devvm:4235-4247); same memory and
  core limits for containers (devvm:4215, 4234); no Docker inside a container
  (devvm:4220-4228); Docker and Compose in every VM family (devvm:1354-1361); `--gpu`
  needs the NVIDIA Container Toolkit (devvm:4109-4125).
- No network limit in the code (no rule of devvm restricts outbound traffic; the only
  `iptables` use reads the FORWARD policy, devvm:4161-4165).
- `push`/`fetch` into `refs/remotes/<machine>/*` (devvm:5670); `provision.sh`,
  `commands.sh`, `DEVVM_TEST_COMMAND`, `devvm init` (devvm:701-713, defaults.env:94-97).
- `devvm update` (pull on a branch, nothing at a fixed checkout) and `--version`
  (devvm:783-821).
- CI: unit tests and lint on pull requests; e2e with real VMs and containers on
  `ubuntu-26.04` (tests.yml:5-7, 62-140); `tests/run.sh` default suites
  private, lint, unit (tests/run.sh:24). MIT licence (LICENSE:1).
- Links: every link into `docs/` leads to an existing file; the anchor
  `docs/configuration.md#the-guests-image` matches "### The guest's image" (line 53) and
  `docs/remote-and-agent-machines.md#agent-machines` matches "## Agent machines" (line 79).
  Internal anchors `#a-first-machine`, `#machines-in-containers`, `#agent-machines`,
  `#sharing-the-checkout-or-not`, `#create-log-in-set-up-claude-code` match headings of the
  draft. `LICENSE`, `design/requirements.md`, `design/spec.md` exist.
- Headings the code cites ("Machines in containers", "Agent machines", "A VM from a
  remote", "Development with Claude Code", "The guest's image", "Shared folders",
  "Prerequisites" for install.sh:47) all exist in the draft (content gap: F13).
- Nothing only specified or proposed reads as built: the GPU for VMs is said "not built"
  (devvm:4402-4406); every other feature named exists in the code.
- The old opening and "Usage": what is still true is in the draft, in `docs/usage.md`,
  `docs/prerequisites.md`, `docs/configuration.md`, or in `draft-notes.md` as dropped.
  The old "`devvm --help` outside a git repository fails" is false now (run from a folder
  outside a repository: status 0, "Project: none"), as draft-notes.md:38 says. Not listed
  in draft-notes.md but still in `docs/`: the `~/.profile` PATH note and running devvm
  with `sudo` (docs/prerequisites.md). Not said anywhere in the draft or the notes: that
  the help lists the project's own commands (F5).

## Part 6: what could not be checked

- Whether CI passed on the commit; whether `https://github.com/modama-rdm/devvm/issues`
  exists (no web access allowed).
- Behaviour on real hosts: that `/var/lib/libvirt/images` is not writable by users on every
  host; the Ubuntu 24.04 snapshot refusal; the AppArmor stop on Ubuntu 26.04. Taken from
  the code and its comments only; no machine was made.
- Whether `devvm ssh` lands in the repository's folder in every variant (read from the
  profile line, devvm:3029-3030, not run).
- The general tools' behaviour (spares.md is on paper; I checked the README against its
  rows, not the rows against the tools).

## Part 7: questions about the code

- **Q1** A project's `.devvm/config.env` and the environment can set
  `DEVVM_CLAUDE_TOKEN_FILE` for an ordinary machine (devvm:1004, 6516-6533), while
  defaults.env:81-83 calls it an opt-in "in site.env". Should an ordinary machine read it
  from `site.env` only, as `DEVVM_SSH_FORWARD_AGENT` is (devvm:1027)? `.devvm/` is trusted
  code anyway, but a project file naming any file of the user that `setup-dev` then sends
  into the machine is a quiet channel.
- **Q2** There is no check of the host's architecture. Is a container on an arm64 host
  meant to be refused, or only untried?
- **Q3** `devvm cp` keeps absolute links from the VM as links on the host
  (devvm:5719). Intended (the help says only "it stops at a link in the destination")?
- **Q4** Messages and defaults.env:25-28 cite README "Shared folders are served as you"
  for the AppArmor rule, and README "Machines in containers" for Docker's FORWARD policy
  (devvm:2386, 2401, 4164-4165); that text is now in `docs/`. Point the messages to
  `docs/shared-folders.md` and `docs/containers.md`, or keep one line in the README?
- **Q5** The snapshot refusal is recognised by the text "vhost-user" in libvirt's error
  (devvm:4870); a change of that message would turn it into a failure of `create`.

## Part 8: true but perhaps irrelevant to the readers (suggestions)

- README.md:297-298 "Most commits in the history carry the co-author line of a coding
  agent": true (111 of 121); of interest to someone judging the project, not to a first
  user; it could move to `docs/developing.md`.
- README.md:286-288 `--version` "whether it is a release": "release" means the `stable`
  ref that Werkstatt's update tool uses; a reader of this README does not know that branch.
- README.md:143-145 "no command removes that key": a detail of the pool, in the first
  steps; it could go to `docs/usage.md` with F4's correction.
- README.md:281-282 `design/requirements.md` "why devvm is built as it is": its Demand is
  an agent's reconstruction from the old README and names the purpose the product
  statement replaces (product-statement.md:82-83); a reader sent there for the "why" meets
  the older purpose.
- README.md:290-292 the heading "Help, and how devvm is developed" over one line: merge
  with "Developing devvm" or rename (F16).
