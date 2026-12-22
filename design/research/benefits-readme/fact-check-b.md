# Fact check of the README draft (step 11)

**For people.** The draft `README.md` of the worktree (commit f0dfd3b, 2026-12-18) was checked
against the code. Not reviewed by a person. Most of it holds. Nine findings need a change of
wording (F1 to F9), six are smaller (F10 to F15). The three that matter most:

- **F1** The first screen names only one of the axes of variants (VM, Podman, Docker). A reader
  who stops there does not learn of agent machines, of a machine made from a Git remote, or of a
  machine without a shared checkout; yet `devvm setup` makes agent machines the default at Enter.
- **F2** "It began as a script for a VM ... with ... Claude Code": the first commit has no Claude
  Code. The source line says what the author wanted, not what the first script was.
- **F3** `devvm cp`: "links leading out do not arrive" is wrong for absolute links, which arrive
  as links.

**For agents.** Everything below. `README.md:N` is the draft's line; `devvm:N` the script at
the same commit. Commands run: `./devvm --help`, `./devvm images`, `git log`, `git show`,
`grep`, `sed -n` in the worktree; nothing was created, started or tested.

## The variants, listed from the code first

| Axis | Values, default first | Source |
|---|---|---|
| Backend | libvirt VM; Podman container; Docker container | `defaults.env:33`; `devvm:3894-3907` |
| Kind | ordinary; agent machine (`--agent`, only with `--from`; `DEVVM_AGENT_DEFAULT=1` in `site.env` makes it the default) | `devvm:4432-4449`, `devvm:1031` |
| Origin | the checkout of the current folder; a Git remote (`-n NAME create --from REMOTE`), also with `--backend` | `devvm:4410-4412`; help |
| Files | checkout shared read-write; `DEVVM_SHARE_WORKSPACE=0` with `push`/`fetch`; further folders (also read-only) and volumes by `DEVVM_MOUNTS` | `defaults.env:67-79`; `devvm:1989-2003` |
| Guest | `debian:13`; `ubuntu:22.04`, `24.04`, `26.04`; `rocky:9`, `rocky:10`; VM: a cloud image's URL with sha256; container: an OCI reference | `images:18-23`; `devvm:4033-4046` |
| GPU | none; `--gpu` (containers only, refused for libvirt) | `devvm:4403-4406`, `devvm:4108-4132` |
| Who serves a VM's shared folders | devvm as the user (system connection, virtiofsd with the needed options, not root); else libvirt, with a warning | `devvm:2255-2266`, `devvm:2219-2226` |
| Whether a container may share writable | rootless Podman: yes; Docker without id mapping, or Podman as root: refused | `devvm:2159-2174`, `devvm:4200-4206` |
| Size | 8 cores, 16384 MB, 80 GB (a container: no disk size); caps `DEVVM_MAX_*` | `defaults.env:11-19`; `devvm:4215` |
| Parts of `setup-dev` | git, screenshots, claude, kaizen, mattpocock, openspec; an agent machine: the site's enrolment instead | `guest/setup-dev.sh:17`; `devvm:6491-6500` |
| Host | Debian, Ubuntu, Rocky families for messages; no check of the architecture in the code | `devvm:54-62` |

**Against `product-statement.md`:**

- The statement has every axis above except the two conditions of the host (who serves the
  shared folders: named in its last paragraph; whether a container may share writable: not in
  the table, only "Docker's daemon runs as root" under "What it is not"). The second decides
  whether `devvm create --backend docker` works in a checkout at all with the defaults.
- P5 and the table's backend row list `test` among what only a VM has. The code runs `test` in
  a container with `--no-reset` and refuses it only with a reset (`devvm:6085-6087`).
- P3 says `create` "downloads a pinned system image". For a container the image is built on
  the distribution's tag, which is not pinned (`images:10-11`). The README says this correctly
  under "The guest's image".
- The backend row says a container takes "less RAM". The code sets the same memory limit for
  both (`devvm:4234`: `--memory "${DEVVM_RAM_MB}m"`); the README words it as a use, correctly.
- The statement names "Linux, x86-64" as host from the images' builds. The code has no check of
  the architecture; `design/requirements.md:346` has it as "the current state, not a
  requirement".
- The count of 27 top-level commands agrees with `./devvm --help`.

## Findings

### F1 The first screen names one axis of variants only

- Quoted: `README.md:3-4` "by default a virtual machine (run by libvirt), or a container run
  by Podman or Docker" and the four bullets `README.md:17-24`, each "By default ...".
- Wrong: before the second heading (`README.md:33`) the reader learns the backends. Agent
  machines, a machine from a remote and a machine without a shared checkout are not named;
  "By default" hints that something else exists without saying what. The agent machine matters
  for the first reader: at `devvm setup` Enter makes it the default (`devvm:472-475`,
  `devvm:499-511`), and `devvm create` in a checkout then makes nothing (`devvm:4444-4448`).
  The code block of the first screen (`README.md:27`, "devvm create # in a checkout: make the
  machine ...") fails after that answer.
- Source: `product-statement.md:42-44` (rows Kind, Origin, Files); `devvm:4432-4449`.
- Corrected wording, one line after the bullets: "Besides this default, a machine can be made
  without a shared folder (commits go in and out by `devvm push` and `fetch`), from a Git
  remote instead of a checkout, or as an agent machine, which holds nothing of its user; with
  another Debian, Ubuntu or Rocky release as its system."

### F2 "It began as a script ... with ... Claude Code"

- Quoted: `README.md:68-69` "It began as a script for a VM that works, with the repository,
  its dependencies, Claude Code and the commands for the VM's life."
- Wrong: `why.md:86-89` (W17, `[answered]`) has two statements: what was wanted ("some VM that
  works", the repository and its dependencies, Claude, tools for the life cycle) and how it
  began ("a script to bring up a VM that can run" one project). The sentence gives the wish as
  the beginning. The first commit (e11fd57: `devvm.sh`, 162 lines; `git show e11fd57`) makes
  "a Debian 13 VM with Docker ... to run the deploy/ services and Docker-based tests"; the word
  "claude" occurs in it only in the trailer.
- Corrected wording: "It began as a script that brought up a VM for one project's services and
  tests; what its author wanted was a VM that works, with the repository, its dependencies,
  Claude Code and the commands for the VM's life."

### F3 `devvm cp` and links

- Quoted: `README.md:259-261` "ownership, setuid bits and links leading out do not arrive, and
  it stops at a link in the destination."
- Wrong: ownership and mode bits are not taken (`devvm:5873-5874`, `--no-same-owner
  --no-same-permissions`), and a link in the destination stops the copy (`devvm:5956-5959`).
  But links are treated in three ways (`devvm:5700-5731`): a relative link whose target lies
  outside the folder the copy goes into stops the whole copy, nothing is written; an absolute
  link, and a relative one that leads out of what was copied but stays in that folder, are
  kept as links and listed ("kept as links that lead out of what was copied (not followed)",
  `devvm:5981-5985`). So absolute links leading out do arrive.
- Corrected wording: "ownership and setuid bits do not arrive; a relative link that leads out
  of the folder the copy goes into stops the copy, any other link arrives as a link and is not
  followed; and the copy stops at a link in the destination."

### F4 The Claude Code token: "only if `site.env` names a token file"

- Quoted: `README.md:152-154` "It gets a Claude Code token only if `site.env` names a token
  file (`DEVVM_CLAUDE_TOKEN_FILE`)".
- Wrong in two ways. The setting is not one of the lines read from `site.env` alone
  (`devvm:1027-1031` list those: `DEVVM_SSH_FORWARD_AGENT`, `DEVVM_AGENT_ACCOUNT`,
  `DEVVM_AGENT_DEFAULT`, the `DEVVM_ENROL_*` lines): for an ordinary machine `setup-dev` reads
  the ordinary variable (`devvm:6521-6534`), which a project's `.devvm/config.env` or the
  environment can set as well (`devvm:1001-1006`). And the token goes in only when
  `devvm setup-dev` runs with the part `claude` (`devvm:6516-6520`), not at `create`.
- Corrected wording: "It gets a Claude Code token only if `DEVVM_CLAUDE_TOKEN_FILE` names a
  token file (meant for `site.env`; a project's `config.env` or the environment can set it
  too) and `devvm setup-dev` installs Claude Code".

### F5 "The general tools list machines by id or for every user of the host"

- Quoted: `README.md:51-52` "The general tools list machines by id or for every user of the
  host, and remove whichever is named without a question."
- Wrong for one of the three tools the section's first lines name (`README.md:36-37`, "a
  container by hand"): `spares.md:110` "Rootless Podman lists and acts on the person's own
  containers only", and row S8 (`spares.md:244`) "C: rootless, own only". The second half
  (removal without a question) has rows A12, B5 and C6 behind it.
- Source: `spares.md:65`, `spares.md:88`, `spares.md:110`, `spares.md:244`, `spares.md:248`;
  their sources are `man virsh` and `devcontainer --help`; Docker's pages were not fetched.
- Corrected wording: "libvirt's system connection and Docker list every user's machines,
  Docker by id; every general tool removes whichever is named without a question."

### F6 "know git, a shell and ssh" has no line of the why behind it

- Quoted: `README.md:9-10` "It is for people who let a coding agent work directly on their
  Linux workstation, have become uneasy about it, and know git, a shell and ssh."
- The first two parts rest on `why.md:148-153` (W33, `[answered]`) and `why.md:40-42` (W6,
  `[answered]`). The third rests on no line of `why.md`; it is the profile of `spares.md:29-34`,
  which says of itself "not on record; from the brief". W24 and W35 (`[answered]`) say "novice
  users", "without needing to read up on virtualization".
- Corrected wording: either end the sentence at "have become uneasy about it", or put the
  third part under "Prerequisites" as what the steps assume ("The steps assume git, a shell
  and an ssh key"), which the code supports (`devvm:488-498`: setup needs a public key).

### F7 "not for hosts other than Linux on x86-64" rests on a derived line

- Quoted: `README.md:167-168` "devvm is no editor integration (the way in is ssh), and not for
  hosts other than Linux on x86-64."
- For whom devvm is not: `why.md:163-165` (W38) says "nothing found in first-hand words", marked
  `[derived]`; Q5 of `why.md:216` is open. As a fact about the product it holds as the current
  state: `images:18-23` name amd64 and x86_64 builds only, `design/requirements.md:346` "Host:
  Linux x86_64 (the current state, not a requirement) [owner, 2026-11-04]". The code does not
  check the architecture.
- Corrected wording: "devvm is no editor integration (the way in is ssh). It has been built and
  tried on Linux on x86-64 only."

### F8 "asks once whether it is trusted", "shows the remote's `.devvm/` folder"

- Quoted: `README.md:202-204` "Before anything is made, devvm shows the remote's `.devvm/`
  folder, which runs on the workstation, and asks once whether it is trusted".
- Imprecise: devvm lists the files of `.devvm/` with their sizes and prints the `git diff`
  command that shows their content (`devvm:3620-3622`); it does not print the content of a new
  definition. It asks again when the folder changed, then with the difference (`devvm:3605-3618`;
  help: "again when it changed"). A remote without `.devvm/` is not asked about
  (`devvm:3584-3585`).
- Corrected wording: "Before anything is made, devvm lists the files of the remote's `.devvm/`
  folder, which runs on the workstation, with the command that shows them, and asks whether it
  is trusted; it asks again only when the folder changed".

### F9 `reset`: "after listing unpushed work in the VM and asking"

- Quoted: `README.md:57-58` "`devvm reset` returns to it after listing unpushed work in the VM
  and asking."
- Imprecise: the question comes only when something unpushed was found (`devvm:5051-5056`);
  otherwise `reset` reverts at once.
- Corrected wording: "`devvm reset` returns to it; where the VM holds unpushed work, it lists
  it and asks first."

### Smaller

- **F10** `README.md:99-100` "Where the packages are missing, it stops, prints the lines above
  and writes nothing." Not on a host with Podman or Docker installed: there setup says that
  libvirt is "needed only for VMs" and goes on (`devvm:461-464`). On Rocky the `systemctl
  start` line is not among what the stop prints (`devvm:149-162`); it comes at the end of a
  complete setup when libvirt does not answer (`devvm:577-581`). Corrected: "Where the packages
  are missing and neither Podman nor Docker is installed, it stops, prints the install line of
  this host and writes nothing."
- **F11** `README.md:143-145` "the machine's host key in the pool ... no command removes that
  key." Holds for an ordinary machine. `destroy` removes an agent machine's host key
  (`devvm:5266`; help: "an agent machine's host key goes too"). The section is about an
  ordinary machine but does not say so here. Corrected: "... no command removes that key (an
  agent machine's goes with it)."
- **F12** `README.md:143` "`devvm prune` deletes unused ones": only those not downloaded or
  used in the last 7 days (`devvm:5555`, `devvm:5583-5584`). Corrected: "deletes those unused
  for a week".
- **F13** `README.md:17` "By default the machine runs a pinned Debian 13". Pinned holds for a
  VM (`images:18`); with `--backend podman` the default guest is `docker.io/library/debian:13`
  by its tag. `README.md:39-42` and `README.md:195-196` say it correctly. The first screen's
  sentence does not say "VM". Corrected: "By default the machine runs Debian 13, for a VM a
  pinned build".
- **F14** `README.md:41-42` "shows the size (8 cores, 16 GB memory, 80 GB disk by default)".
  The output says "16384 MB" (`devvm:1672`, `defaults.env:12`), and a container has no disk
  size (`devvm:4215`, `devvm:4218`). Corrected: "(8 cores, 16384 MB memory and, for a VM,
  80 GB disk by default)".
- **F15** `README.md:60` "This comparison was made on paper, from the tools' own
  documentation". Two of its points come from comments in devvm's own code, as `spares.md`
  says itself: that libvirt runs virtiofsd as root (`spares.md:60`) and that a snapshot's
  revert can fail with the cloud-init CD left in (`spares.md:64`), which is what
  `README.md:55` "plan a snapshot, whose revert can fail" rests on. Corrected: "from the
  tools' own documentation and, in two places, from what devvm's code records about them".

## Questions about the code itself

- **Q1** `DEVVM_CLAUDE_TOKEN_FILE` can be set by a project's `config.env` (F4), while
  `defaults.env:81-84` calls it "Opt-in, in site.env". A project's file is trusted code anyway,
  but is it meant that a project can name the file of the token to send?
- **Q2** No check of the host's architecture exists. On another architecture, `create` for
  libvirt would download an amd64 image and fail at boot. Is a message wanted?
- **Q3** `docker_forward_check` (`devvm:4159-4167`) and other messages point to "README,
  \"Machines in containers\"" for the FORWARD policy; the README's section of that name now
  holds only a link to `docs/containers.md`. The pointer still leads there in two steps.
- **Q4** `docs/configuration.md:59` links `[images](images)`, which from `docs/` leads to
  `docs/images`; the file is `images` in the repository's root. Outside the brief (a link
  inside `docs/`), seen while checking the headings.
- **Q5** The help says "All commands act on the VM of this checkout" for containers too; the
  README says "machine". Not a defect of the README.

## Sentences about the product outside sections named after one variant: for which variants

| Lines | Sentence (short) | Holds for | Says so? |
|---|---|---|---|
| 3-7 | one command, VM or container; agent works freely, damage out of reach | all | yes |
| 17-18 | pinned Debian 13; `devvm ssh` logs in, in the repository's folder | pinned: VM; login: all | "pinned" no (F13) |
| 19-20 | checkout shared, no other folder | ordinary machine from a checkout; with Docker as usually installed, `create` refuses this default (`devvm:4200-4206`) | "By default" only; the Docker case is said at 218-220 |
| 21-22 | no connection hands over ssh keys | all (an agent machine also against `DEVVM_SSH_FORWARD_AGENT=1`, `devvm:1865-1867`) | yes |
| 23-24 | named after project and branch; `ls` marks it | machines made in a checkout; one from a remote is named with `-n` | no |
| 27 | `devvm create` makes the machine, shares the checkout | not after "agent machines by default" (F1) | no |
| 39-42 | `debian:13`, dated build, size shown | says VM for the build; disk: VM only (F14) | partly |
| 43-44 | `devvm ssh`, host key made before | all (`devvm:1413-1420`, `devvm:4274-4276`) | n/a |
| 45-47 | shares the checkout, linked worktree, ids of the workstation's user | shared machines; ids: all (`cloud-init/user-data.tmpl:10-15`, `devvm:4247`) | no |
| 48-50 | forwarding off, also against the user's configuration | all | n/a |
| 51-54 | acts on this checkout's machine; `destroy` asks | all | n/a |
| 55-58 | snapshot "clean", `reset`; containers have none | VM; says so | yes |
| 62-64 | stops print the fixing command | checked for the VM path (`devvm:149-162`, `devvm:541-545`) and for a missing container tool (`devvm:4021`) | no |
| 118-120 | `create` shows size, lists folders, downloads, waits | VM (a container: builds an image, no disk) | section says "For the default, a VM" at 75 |
| 123-127 | output sketch | VM with snapshot taken; a container says "is ready, a Podman container (no snapshots)" (`devvm:3174`) | "from the code's messages, shortened" |
| 129-132 | `setup-dev` parts | ordinary machines, both backends | 237 says "an ordinary machine" |
| 135-139 | `ls`, `stop`, `start`, `reset`, `destroy` | `reset`: VM, said | yes |
| 142-145 | `reset` not the shared folders; host key kept | VM; ordinary (F11) | partly |
| 149-151 | Keys | all | n/a |
| 152-154 | Credentials | ordinary, said (F4) | yes |
| 155-157 | Files | shared ordinary machine | no; 161 links the unshared way |
| 158-161 | shared checkout writable, hooks run on the workstation | shared machines (VM, rootless Podman) | yes, by its bold lead |
| 162-163 | network not limited | all; inbound differs per backend (`devvm:4234-4243`), not claimed | n/a |
| 164-165 | `.devvm/` is code | all | n/a |
| 225-227 | Shared folders: read-write at `/workspaces/<folder>`; `DEVVM_MOUNTS` | ordinary machines; an agent machine refuses a bind mount (`devvm:2042-2047`) | "By default" |
| 229-232 | served as you | VM, said; "Elsewhere" means other VMs on the system connection (a session libvirt serves as the user and does not warn, `devvm:2220`) | partly: "Elsewhere" reads wider than the code |
| 247-257 | the command list | marks "(VM)" and "(agent machine)"; `test` needs `--no-reset` for a container | mostly |
| 259-261 | `cp` | all (F3) | n/a |
| 265-270 | `.devvm/`, `DEVVM_TEST_COMMAND`, `DEVVM_MAX_*` | all; `DEVVM_MAX_DISK_GB` VM only; the caps count from `site.env` or the environment (`devvm:1631`) | n/a |
| 286-288 | `update`, `--version` | all | n/a |

One correction follows from the row 229-232: "Elsewhere `create`, `start` and `reset` warn about
writable shared folders" holds on the system connection where devvm does not serve the folders
(`devvm:2220`, `devvm:4525`, `devvm:5094`, `devvm:5320`); on `qemu:///session` nothing warns,
because libvirt serves as the user there. Wording: "Where devvm cannot do so on the system
connection, `create`, `start` and `reset` warn ...".

## Sentences of why, for whom: the line of `why.md` behind each

| README | Sentence (short) | Line | Marker |
|---|---|---|---|
| 5-7 | lets an agent, or one's own tests and services, work freely; damage out of reach; no expert first | W19 (`why.md:93`), W13 (`why.md:69`), W24 (`why.md:113`); tests and services: W22 (`why.md:103`) | answered; W22 record |
| 9-10 | for people who let an agent work on their workstation and became uneasy | W33 (`why.md:148`), W6 (`why.md:40`) | answered |
| 10 | "and know git, a shell and ssh" | none (F6) | - |
| 12-13 | keys, tokens and files in reach, steps have to be watched | W13, W14 (`why.md:74`) | answered |
| 66-68 | tools ask their user to know first what to want; barriers before unwatched work | W7 (`why.md:46`), W13 | answered |
| 68-69 | "It began as a script ..." | W17 (`why.md:86`), misread (F2) | answered |
| 167-168 | not for other hosts | W38 (`why.md:163`) | derived (F7) |
| 180-181 | a container where memory is short, a GPU shared, libvirt not installable | W40 (`why.md:173`) | answered |
| 208-209 | an agent under an account of its own | W42 (`why.md:178`) | answered |
| 259 | "A machine lives as long as wished" | W26 (`why.md:121`) | record |

## Sentences about doing without the product: the row of `spares.md`

| README | Sentence (short) | Row | Row's source |
|---|---|---|---|
| 12-13 | the agent runs as its user | E (`spares.md:137-140`) | the session's statement, no page |
| 13-14 | by hand: system, login, repository, reach | S1, S3, S4, S6 (`spares.md:237-242`) | see each below |
| 39-40 | choose an image, verify, choose cores, memory, disk, no default | A4, A5, A7; S1, S2 | cloud.debian.org, debian.org/CD/verify, `man virt-install`, `man qemu-img`. Holds for libvirt by hand; B takes the example image (`spares.md:85`) |
| 43-44 | set up a user and a key, find the address | A6, A8; S3 | cloud-init tutorial, `man virsh`. libvirt by hand only; B and C log in with the tool (`spares.md:87`, `spares.md:107`) |
| 45-46 | settings on both sides; another owner inside | A7, A9; S4; C2 | libvirt.org/kbase/virtiofs.html, `man podman-run`; the owner case "found outside" |
| 48 | left to the user's own ssh configuration | S6, A (`spares.md:242`) | no page named |
| 51-52 | list by id or for every user; remove without a question | A12, B5, C6; S8, S12 | `man virsh`, `devcontainer --help`; Docker's pages not fetched (F5) |
| 55 | plan a snapshot, whose revert can fail | A11; S10 | `man virsh`, the virtiofs page, and a comment in devvm's code (F15) |
| 60-61 | on paper; each way needed reading outside the tool's documentation | `spares.md:3`; indicator row "Lookup" (`spares.md:206`): outside 3, 2, 1, 3 | the count itself |
| 61-64 | with devvm, what remains is in its output, help and this file | `spares.md:206` (devvm: 1, the product's text), V2, V3, V5 | `devvm:149-162`, `devvm:541-545`, `devvm:4444-4448`, confirmed |
| 102-105 | a user usually cannot create the pool folder | V3 (`spares.md:152`) | one machine's `stat`; "usually" rests on that one host and on the code having a stop for it |

## Checked and found correct

- **Links:** every link into `docs/` leads to a file that exists; the two with a fragment lead
  to headings that exist (`docs/configuration.md:53` "The guest's image",
  `docs/remote-and-agent-machines.md:79` "Agent machines"). The anchors inside the README
  (`#a-first-machine`, `#agent-machines`, `#machines-in-containers`,
  `#sharing-the-checkout-or-not`, `#create-log-in-set-up-claude-code`) match headings.
  `design/requirements.md`, `design/spec.md` and `LICENSE` (MIT) exist. All 19 headings of the
  old README are in `docs/`.
- **Section names that the code cites** exist in the README: "Machines in containers", "A VM
  from a remote", "Agent machines", "The guest's image", "Shared folders", "Shared folders are
  served as you" (bold line), "Development with Claude Code", "Developing devvm".
- **Install and setup:** the clone and `install.sh` lines (`install.sh:6-7`), no root, the link
  into `~/.local/bin`, the PATH hint (`install.sh:33-45`); the three package lines and the
  Rocky `systemctl` line (`devvm:65-75`, `devvm:141`); `usermod -aG libvirt` (`devvm:40`); the
  pool proposal and the `sudo install -d` stop (`devvm:459`, `devvm:541-545`); the question
  "Make VMs agent machines by default?", Enter as yes on a first run (`devvm:472-475`,
  `devvm:499-511`); the refusal that names `devvm create --no-agent` (`devvm:4444-4448`).
- **create:** size with origins and Enter (`devvm:1653-1708`); provisioning failure fails
  `create` (`devvm:4740-4741`); the output sketch's three lines as in `next_steps`
  (`devvm:3170-3197`); the sha256 check (`devvm:1328-1332`); snapshot "clean" and the Ubuntu
  24.04 case (`devvm:4866-4884`, `devvm:4889-4898`).
- **ssh:** the three options first (`devvm:1420`), the check with `ssh -G` on every connection
  and the refusals (`devvm:1838-1890`), `-A` only with the line in `site.env` alone
  (`devvm:1027`), the host key made on the workstation (`devvm:1413-1416`).
- **Files:** the linked worktree's git directory (`devvm:1993-2003`), git name and email at
  `create` (`devvm:3031-3037`), the uid and gid (`cloud-init/user-data.tmpl:10-15`).
- **Containers:** same memory limit (`devvm:4234`); rootless Podman (`devvm:4247`); Docker's
  group message (`devvm:3952-3953`); the refusal of a writable shared folder and the two ways
  on (`devvm:2190-2204`); no Docker inside (`devvm:4219-4229`); `sudo` (`container/Containerfile:17`
  and the shared `user-data.tmpl:19`); `snapshot`, `reset`, `save` refused (`devvm:4794`,
  `devvm:5037`, `devvm:5358`); `--gpu` and the toolkit (`devvm:4108-4132`), refused for libvirt
  (`devvm:4403-4406`); Docker and Compose in a VM for all three families (`defaults.env:52-54`,
  `devvm:1358`).
- **Agent machines and remotes:** shares nothing (`devvm:4450`, `devvm:2042-2047`), no git
  identity (`devvm:3034`), no shared token (`devvm:6129-6131`), the enrolment
  (`devvm:6491-6500`), the clone in the machine (`devvm:4645-4654`).
- **Other:** `push`, `fetch` (help; `devvm:5602-5612`); `DEVVM_MAX_*` not raised by a project
  (`devvm:1000-1006`); `devvm init` (`devvm:701-722`); `update` at a tag, `--version`
  (`devvm:783-818`); `./devvm images` prints the six names; the command list has every command
  of the help except `help`; `tests/run.sh` defaults and `e2e` (`tests/run.sh:3-11`); CI on
  pull requests, the `e2e` job on `ubuntu-26.04` (`.github/workflows/tests.yml:5-7`,
  `.github/workflows/tests.yml:64`); 111 of 121 commits of `upstream/main` carry a
  `Co-Authored-By` line (`git log upstream/main -i --grep='^Co-Authored-By'`).
- **Nothing only specified reads as built:** the one unbuilt item the README touches, a GPU for
  a VM, is given as "not built".
- **The old opening and "Usage":** what the draft leaves out is listed in `draft-notes.md:8-45`
  and is in `docs/usage.md` or `docs/prerequisites.md`. Two things of the old "Usage" are in
  neither list nor README but are in `docs/usage.md`: that `start` waits until SSH answers and
  `stop` until the machine is off, and that `devvm` without arguments also lists the project's
  commands.

## Not checked

- Whether any command does what its code says: nothing was run but help and `images`.
- The tracker's URL (`README.md:292`) and the clone URL: no web access was used.
- The content of the documents under `docs/` (the brief excludes it), beyond files and headings.
- The pages `spares.md` cites: they were not read again.
- Whether CI passes; only the workflow file was read.
- "virtiofsd 1.13 or later" (`README.md:230`): the code tests for three options in virtiofsd's
  help and names the version only in a comment (`devvm:2248-2262`); the version in which they
  appeared was not looked up.
- "which other users keep using" (`README.md:177`): the code passes `--gpus all` or the CDI
  device (`devvm:4121`, `devvm:4130`); that this leaves the GPUs usable by others is the tools'
  behaviour, not devvm's code.
- "Podman runs it as the user, without root rights or a special group" beyond the code's
  `--userns=keep-id` and its rootless check: the subordinate ids that rootless Podman needs on
  the host (the CI adds them, `.github/workflows/tests.yml:102`) are not mentioned and were not
  tried.

## True, but perhaps not for these readers (suggestions)

- `README.md:86-87` "its tests with real machines run in CI on an Ubuntu 26.04 host": a fact
  for a contributor; the first reader needs "which hosts", which the sentence before gives.
- `README.md:129-130` the names of the kaizen plugin, Matt Pocock's skills and OpenSpec: the
  reader needs to know that more than Claude Code is installed and how to leave it out; the
  names are in the help.
- `README.md:143-145` the host key kept in the pool, and that no command removes it: a detail
  of the pool for a reader making a first machine.
- `README.md:180-181` "(a use, not a measurement: devvm sets the same memory limit for both)":
  an aside about the text's own evidence inside a table's summary.
- `README.md:229-232` virtiofsd's version and "libvirt's system connection" in the README: the
  reader who knows no virtualisation gets terms the first screen promised to spare; the bold
  line and the link would carry it.
- `README.md:297-298` "Most commits in the history carry the co-author line of a coding agent":
  true (111 of 121), under "Developing devvm"; whether it serves the reader there is the
  owner's call.
- `README.md:290-294` the heading "Help, and how devvm is developed" holds only the tracker's
  line, and the next heading is "Developing devvm": one of the two promises what the other
  gives.
