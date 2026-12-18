# Fact check of the README draft

Written by an agent on 2026-12-18, at `faf1875` of branch `why-pilot`; **not reviewed
by a person**.

**For people.** The draft's commands, options, paths and links are right: all of them
were found in the help or the code, and all 16 anchors into `docs/reference.md` exist.
What is wrong lies in a few unconditional sentences, most of them on the first screen
and in "Getting started". 24 findings; the five gravest:

- **B-01** The first screen names one of seven kinds of variant (virtual machine or
  container). Agent machines, machines from a remote, machines without the shared
  checkout and the guests other than Debian are not there.
- **B-02** "The agent's root rights end at the machine" does not hold on Ubuntu 22.04
  and 24.04 with the default shared checkout; the README says so itself, 160 lines on.
- **B-03** "no login forwards an SSH agent" (first screen) and "No connection forwards
  an SSH agent" (table) do not hold where `site.env` allows `devvm ssh -A`.
- **B-04** On Ubuntu 24.04, which step 1 lists beside Debian 13, `create` leaves the
  machine without "clean"; steps 4 and 6 and the table say it is saved.
- **B-05** On Ubuntu 26.04, also in step 1, `create` stops once and asks for two
  `sudo` commands (an AppArmor rule); the README says devvm "needs no `sudo`
  afterwards", and the program's message names a README section that does not exist.

**For agents.** Sources are `file:line` of the worktree; `devvm:N` is the script,
`README:N` the draft. Run: `./devvm --help` (exit 0), `./devvm images`,
`./devvm images debian:13`, `./devvm --version`, `./devvm version`, `devvm` without
arguments outside a repository, `tests/run.sh unit` (ends "All passed"; 661 passed, 0
failed, 0 skipped, summed from the files' lines). No machine was made. No web page was
fetched.

## 1. The variants, from the code, and the product statement

Listed from `devvm`, `defaults.env`, `images` and `container/` before the first screen
was read:

| Axis | Values, default first | Where |
|---|---|---|
| Backend | `libvirt` (VM); `podman`, `docker` (container) | `defaults.env:33`, `devvm:3894-3906` |
| Kind | ordinary; agent machine (from a remote only) | `devvm:4433-4448`, `devvm:3494-3499` |
| Source of the project | the checkout of the current folder; a Git remote (`--from`) | `devvm:3463` |
| Checkout in the machine | shared at `/workspaces/<folder>`; not shared (`DEVVM_SHARE_WORKSPACE=0`, always for a remote and an agent machine) | `defaults.env:67`, `devvm:1061-1067` |
| Guest | `debian:13`; `ubuntu:22.04`, `24.04`, `26.04`, `rocky:9`, `rocky:10`; a URL with checksum (VM); an OCI reference (container) | `images:18-23`, `devvm:1226-1296`, `devvm:4033-4066` |
| GPU | none; `--gpu` (containers only) | `devvm:4403-4406`, `devvm:4108-4132` |
| Parts of `setup-dev` | all six; any subset (ordinary machines) | `devvm:6355`, `defaults.env:86-92` |
| Host, found | Debian, Ubuntu, Rocky families; x86_64 | `devvm:54-75` |

Compared with `product-statement.md`: the same axes and values. Three things the code
branches on that the statement does not list, none of them missing from its values:

- **The libvirt that is used**, `qemu:///system` (default) or `qemu:///session`
  (`defaults.env:42`): devvm serves shared folders itself, warns and checks the pool
  only on `qemu:///system` (`devvm:2219-2221`, `devvm:2255-2262`, `devvm:4491`).
- **Who runs devvm**: the user, or root or `sudo` (`devvm:15-23`). As root devvm does
  not serve shared folders as the user (`devvm:2259`), and Podman is then not rootless
  (`devvm:2167-2172`). The statement says "without root for daily use" and no more.
- **Whether Docker maps user ids** (rootless or `userns-remap`): decides whether a
  Docker machine may have a writable shared folder at all (`devvm:2159-2166`,
  `devvm:4200-4206`). The statement's row "Host" names two things found at run time,
  not this one.

In the other direction nothing: every value of the statement was found in the code.

## 2. Findings

Each: the quoted line, what is wrong, the source, a corrected wording. Ordered by
weight within each group.

### First screen

**B-01** `README:3-7` "The machine is a virtual machine by default, or a container run
by Podman or Docker. It has the project's dependencies installed and the checkout
shared into it, a second command adds Claude Code, and by default it holds none of the
workstation's credentials."
A reader who stops before the first `##` knows the backend axis only. Not named: the
agent machine, the machine from a Git remote, the machine without the shared checkout,
the guests (not even Debian), the GPU, the parts of `setup-dev`. "the checkout shared
into it" and "a second command adds Claude Code" read as always so; they hold for an
ordinary machine of a checkout with the default settings (see section 5).
Source: section 1 above; `product-statement.md:53-64`.
Corrected: after the first paragraph, one sentence such as "It runs Debian 13 by
default, or Ubuntu or Rocky. By default the checkout is shared into it; a machine can
also be made without the shared checkout, from a Git remote without any checkout, or as
an agent machine that gets nothing of its owner's. See [Which machine
when](#which-machine-when)."; and in the paragraph: "by default the checkout is shared
into it".

**B-02** `README:18` "**The agent's root rights end at the machine.**"
Unconditional. With the default shared checkout, root in a virtual machine can leave a
setuid-root program in the checkout where libvirt serves the folder as root: hosts
whose `virtiofsd` lacks `--translate-uid` (before 1.13; Ubuntu 22.04 and 24.04), and
devvm run as root. The README says so at `README:174-177`; the first screen does not.
Source: `devvm:2203-2227`, `devvm:2255-2262`; `design/requirements.md:286-300`,
`design/requirements.md:376-379`.
Corrected: "**The agent's root rights end at the machine**, with two exceptions named
under [What devvm does not protect](#what-devvm-does-not-protect-and-does-not-do): the
shared checkout, and shared folders on older hosts."

**B-03** `README:18-19` "no login forwards an SSH agent"; `README:46` "No connection
forwards an SSH agent."
Holds by default only. With `DEVVM_SSH_FORWARD_AGENT=1` in `site.env`, `devvm ssh -A`
forwards the agent into an ordinary machine, with a warning. `README:172-173` says so;
these two places do not.
Source: `devvm:1862-1882`, `defaults.env:21-23`.
Corrected: "by default no login forwards an SSH agent"; in the table "No connection
forwards an SSH agent unless the workstation's `site.env` allows `devvm ssh -A`."

### Getting started

**B-04** `README:116-117` "saves the state \"clean\" and prints the next commands";
`README:41` "In a virtual machine, `create` saves the state \"clean\""; `README:135`
"`devvm reset` returns to \"clean\""; `README:316-318` (`devvm test` returns the machine
to "clean").
Not on a host whose QEMU cannot take a live snapshot of a machine with a shared folder:
there `create` ends with "is ready, but without the snapshot \"clean\"", and `reset`
and `test` then fail with "No snapshot \"clean\"". The code names Ubuntu 24.04, which
step 1 (`README:62`) lists on one line with Debian 13. `draft-notes.md:22` records the
omission as made on purpose and as a question for the hand-over.
Source: `devvm:4859-4899` (`snapshot_take`, `create_snapshot_clean`), `devvm:5042`.
Corrected: in step 1, "Ubuntu 24.04: `create` cannot save \"clean\" while the machine
runs with the shared checkout, and says which three commands save it:
`devvm stop`, `devvm snapshot clean`, `devvm start`."; in the table, "`create` saves
the state \"clean\" (on Ubuntu 24.04 see Getting started)".

**B-05** `README:66-67` "Then `sudo usermod -aG libvirt $USER`, and log in again. With
this group devvm needs no `sudo` afterwards."
On a host whose AppArmor mediates unix sockets and confines QEMU, `create`, `start`
and `reset` stop once with "Cannot serve the shared folders of NAME" and print two
`sudo` commands that add a rule; the reference names Ubuntu 26.04, which step 1 lists.
The message ends "(README, \"Shared folders are served as you\")"; the README has no
such section, and in the reference it is a bold paragraph without an anchor.
`draft-notes.md:29` moved "the AppArmor rule" to the reference on purpose; that the
path of "Getting started" meets it on Ubuntu 26.04 is not noted there.
Source: `devvm:2375-2403`, `defaults.env:25-28`.
Corrected: in step 1, "Ubuntu 26.04: the first `create` stops and prints two `sudo`
commands that let QEMU reach the shared folders; run them, then `create` again
([reference](docs/reference.md#shared-folders))."; and "With this group devvm needs no
`sudo` for its daily commands."

**B-06** `README:82-83` "If a program from step 1 is missing, it prints the line to
paste and stops with nothing written."
Only where neither Podman nor Docker is installed. With one of them installed, setup
says "they are needed only for VMs, not for machines in containers", goes on, offers
the folder `~/.local/state/devvm` instead of `/var/lib/libvirt/images/devvm`, and ends
with "Next: … devvm create --backend podman". A reader on a workstation with Docker
who forgot step 1 gets a container set-up without being told that the path left the
one described.
Source: `devvm:459-468`, `devvm:571-576`.
Corrected: "If a program from step 1 is missing and neither Podman nor Docker is
installed, it prints the line to paste and stops with nothing written; with one of
them installed it goes on and sets up for machines in containers."

**B-07** `README:126-128` "The five further parts are your git name and e-mail, …";
`README:305` "`devvm setup-dev --parts git            # only the git identity`";
`README:154` "The git identity alone, or Claude Code without the plugins".
The workstation's git name and e-mail are written into every ordinary machine already
at `create` (the first-boot script runs `git config --global user.name/user.email`);
the part `git` of `setup-dev` writes them again. Leaving the part out does not keep
them out of the machine, which the wording suggests.
Source: `devvm:3031-3041`; `guest/setup-dev.sh:28-29`.
Corrected: "`create` puts your git name and e-mail into an ordinary machine;
`setup-dev`'s part `git` sets them again from the workstation (after a change)."

### What the machine does, and what it does not protect

**B-08** `README:200` "`reset` first lists what is unpushed in the machine's own
repositories and asks"; `README:41` "`devvm reset` lists unpushed work in the machine
and asks, then returns to it."
It asks only when the list is not empty (something unpushed was found, or devvm could
not look into the machine). With nothing found it reverts at once, without a question,
although everything else that changed in the machine is lost too. The repositories
looked at are those directly in the machine user's home folder and their worktrees.
Source: `devvm:5051-5056`, `devvm:4983-5033`, `devvm:4908-4916`.
Corrected: "`reset` looks for unpushed work in the repositories of the machine's home
folder; if it finds any, or cannot look, it lists it and asks first."

**B-09** `README:171-173` "With a Claude token passed by `setup-dev`, … Where
`site.env` allows `devvm ssh -A`, that login forwards the SSH agent. An agent machine
gets neither."
An agent machine gets a Claude token when one is named for it:
`setup-dev --claude-token-file FILE`. It does not get the shared one of
`DEVVM_CLAUDE_TOKEN_FILE`. `README:289-290` says "no shared Claude token", which is
right; this sentence is wider. Recorded in `draft-notes.md:145-147`.
Source: `devvm:6121`, `devvm:6129-6132`; help, second `setup-dev` entry.
Corrected: "An agent machine gets no forwarded agent, and a Claude token only when one
is named for it with `setup-dev --claude-token-file`."

**B-10** `README:163-165` "**The network is not limited.** … What a Podman container
reached in a trial is in the reference."
True for what a machine reaches. Not said: who reaches a Docker machine. `create
--backend docker` warns that hosts of the LAN reach every port of the machine unless
the host's FORWARD policy is DROP, and its message ends "(README, \"Machines in
containers\")"; neither that section nor this one says it. `draft-notes.md:34` moved
"the network per tool" to the reference.
Source: `devvm:4159-4167`.
Corrected: add "With Docker, hosts of the LAN that route to the workstation can reach
a machine's ports unless the host's FORWARD policy is DROP; `create` warns
([reference](docs/reference.md#machines-in-containers))."

**B-11** `README:174-177` "Where the host's `virtiofsd` is older than 1.13 (Ubuntu
22.04 and 24.04)".
Two more cases have the same effect: devvm run as root or with `sudo`, and a machine
made before devvm served the folders, until its next start from off. `draft-notes.md:50-52`
records the first as left out. The code tests for the options `--translate-uid`,
`--migration-on-error` and `--readonly`, not for a version; "1.13" is its comment's.
Source: `devvm:2249-2266`; `design/requirements.md:299-300`.
Corrected: "(Ubuntu 22.04 and 24.04), or devvm is run as root,".

**B-12** `README:197` "`devvm ip               # the machine's address, where its ports
are reached`".
For a Podman container it prints `127.0.0.1:PORT`, the published port of its sshd;
no other port of the machine is reached there. For a Docker machine it prints
`ADDRESS:22`.
Source: `devvm:4240-4244`, `devvm:3974-3984`; help, `ip`.
Corrected: "the machine's address (a virtual machine's ports are reached there; for a
container, its SSH port)".

**B-13** `README:319-320` "`devvm test --no-reset ARGS` runs in the machine as it is,
and is the only form for a container."
It is also the only form for a machine made from a remote.
Source: `devvm:6088-6092`.
Corrected: "… and is the only form for a container and for a machine made from a
remote."

**B-14** `README:253-257` "This makes a machine from a Git remote without a checkout on
the workstation"; `README:151` "`-n NAME create --from REMOTE`".
Where `site.env` has `DEVVM_AGENT_DEFAULT=1` (Enter at setup's third question on a
first run), this command makes an agent machine; an ordinary one then needs
`--no-agent`. The README says what Enter does to `create` in a checkout (`README:92-93`),
not what it does here.
Source: `devvm:3494-3499`; help, "DEVVM_AGENT_DEFAULT=1 in site.env makes it the
default".
Corrected: add "Where agent machines are the default (`devvm setup`), add
`--no-agent` for an ordinary one."

**B-15** `README:325-330` "read from four places, later ones winning: … `DEVVM_MAX_*`
… a project cannot raise it."
More settings than the limits are outside that order: `DEVVM_SSH_FORWARD_AGENT`,
`DEVVM_AGENT_DEFAULT`, `DEVVM_AGENT_ACCOUNT` and `DEVVM_ENROL_*` count from `site.env`
only, `DEVVM_CONTAINER_TOOLS` from `site.env` or the environment. That a project's file
cannot switch on agent forwarding matters to the reader this text is for.
Source: `devvm:1017-1051`, `devvm:889`.
Corrected: add "What widens a machine's reach (`devvm ssh -A`, the agent default, the
enrolment) is read from `site.env` alone."

**B-16** `README:277-279` "Docker needs the group `docker`, and devvm refuses a
writable shared folder with it unless Docker maps user ids".
Rootless Docker, one of the two cases in which devvm allows the folder, needs no group
`docker`. The sentence does not say what "maps user ids" is.
Source: `devvm:2159-2166`, `devvm:3948-3959`.
Corrected: "Docker's daemon answers the group `docker`; devvm refuses a writable shared
folder with Docker unless it is rootless Docker or runs with `userns-remap`".

**B-17** `README:359-361` "its output names `werkstatt-update`, a command of another
tool".
Only where the clone holds `refs/werkstatt-update/release` or `origin/stable`; without
them the line reads "whether it is a release is not known: the clone holds no stable
of origin". Here it did name it (`./devvm --version`). Recorded in
`draft-notes.md:143-144`.
Source: `devvm:801-817`.
Corrected: "its output may name `werkstatt-update`, …".

**B-18** `README:280-281` "`--gpu` needs the NVIDIA Container Toolkit and is covered by
tests with stand-ins only."
Right for the test suite (`tests/unit/containers.sh:1321`, "by stub"). The
specification also records a run on a real host with a GPU that found a defect since
fixed ("GPU runbook on the principal's host, 2026-12-14"). Read alone, the sentence
says it was never tried with a GPU.
Source: `design/spec.md:1188-1189`; `devvm:4094-4099` (comment of `container_user_data`).
Corrected: "`--gpu` needs the NVIDIA Container Toolkit; devvm's tests cover it with
stand-ins only." What the run covered could not be checked (section 6).

### Program messages that point into the README

**B-19** Not one sentence: five messages and one comment send the reader to the README
for matter that is now only in `docs/reference.md`.

| Where | Says | In the README? |
|---|---|---|
| `devvm:2386`, `devvm:2401`, `defaults.env:27` | README, "Shared folders are served as you" | No such section; a bold paragraph in the reference |
| `devvm:4164-4165` | README, "Machines in containers" (FORWARD policy) | Section exists, the matter is not in it (B-10) |
| `devvm:1511` (help, `cp`) | "stops at a link in the destination (README)" | `README:241` says only "checked before anything is written" |
| `devvm:6152` | README, "Agent machines" (which enrolment lines are missing) | Section names `DEVVM_ENROL_*`, not the four lines |
| `install.sh:47` | "see the prerequisites in …/README.md" | Yes, "Getting started", step 1 |

Corrected: either one sentence each in the README, or the messages name
`docs/reference.md` (a change to the code: section 3, question 1).

### Why, for whom, and the other ways

**B-20** `README:29-30` "…, without first learning the tools underneath."
Rests on W8 (`why.md:190-193`, `[answered] [stand-in]`) by reading: W8 says the tools
were "too general and actually too capable: I need to know and understand what I want
from them". No line says the author did not want to learn them first; W14 says that of
the colleague, not of the author. `draft-notes.md:65` marks it "to check".
Corrected: "…, and found the tools underneath too general to use safely without
knowing them well."

**B-21** `README:153` "Another distribution | The system the project targets".
No line of `why.md` behind it. `design/requirements.md:358-361` quotes the owner on
supporting the distributions as guests, without a reason. A motive without an
`[answered]` or `[record]` line.
Corrected: "The distribution wanted in the machine" (a description, no motive), or a
question to the person.

**B-22** `README:49-50` "The steps of the other ways were taken from their own
documentation and help; none of them was run."
The devvm column was not run either: `spares.md:256` "The output quoted in each step
is read from the code; none of it was seen running", `draft-notes.md:121-123`. The
sentence reads as if only the other ways were on paper.
Corrected: "The steps of the other ways were taken from their documentation and help,
devvm's from its code; none of this was run for the comparison."

**B-23** `README:40` "A container made by hand with Docker: root in it writes root's
files into the checkout."
`spares.md` row C3 has it as one side of a decision: "run as root in the container
(root rights) or as your uid (files keep their owner)". True for the task of
`README:35-36` (root rights wanted); the cell does not say that it follows from that.
Source: `spares.md:186` (docs.docker.com, userns-remap, fetched 2026-12-18).
Corrected: "…: root in it, which the task asks for, writes root's files into the
checkout."

**B-24** `README:44` "`virt-install` returns before the first boot has finished".
`spares.md` row B6 has this for the command line with `--noautoconsole`
("Only that the domain started, not that cloud-init finished"). Without that option
`virt-install` stays at the console. A small condition left out.
Source: `spares.md:145`, `spares.md:171` (`man virt-install`).
Corrected: "`virt-install`, run without its console, returns before …".

## 3. Questions about the code itself

- **1** Should the messages of B-19 name `docs/reference.md` once the README is
  replaced? Five messages and one comment are affected.
- **2** `devvm:590` setup ends "Next: in a git checkout of your project, run: devvm
  create" also after yes at the agent question, and that command then refuses
  (`devvm:4443-4448`). The README works around it (`README:91-93`). Should setup's hint
  follow the answer?
- **3** `devvm:5053` `reset` asks nothing when no unpushed work is found, though its
  own line says "Everything else that changed in the VM since the snapshot is lost as
  well" (`devvm:4977`). Intended?
- **4** `devvm:714` `init` writes "# Debian packages installed in the VM"; the names
  are the guest's own (`defaults.env:51`), and the guest may be Ubuntu or Rocky.
- **5** `devvm:2` the script's first comment, and the help throughout, say "VM" for
  what may be a container; `CLAUDE.md:3` likewise (`product-statement.md:105`).
- **6** `install.sh:46-47` prints "virt-install not found" to a reader who installs
  for containers only (`spares.md`, step F1).
- **7** `design/spec.md:1437-1440` lists as not tried: Ubuntu 26.04's `virtiofsd`
  version, and Rocky 9 and 10 with folders served by devvm; yet the same paragraph
  decides the AppArmor rule "on Ubuntu 26.04", which only arises when devvm serves the
  folders. Which holds?
- **8** `.githooks/pre-push:3` says "about 20 seconds"; `draft-notes.md:41` records a
  measured 42 s.
- **9** `docs/reference.md:3-5` says "each README section links to its part here".
  Five README sections have no such link ("Without devvm, and with it", "Which machine
  when", "What devvm does not protect", "Getting started" beyond prerequisites,
  "Licence"), and the reference's "Upgrading from the version in the data management
  system repository" is linked from nowhere in the README.

## 4. Checked and found correct

Against `./devvm --help` and the code, unless another source is named.

- **Links:** the 16 anchors into `docs/reference.md` (17 links) each match a heading
  (`docs/reference.md:11,52,78,127,158,203,365,424,488,577,651,805,968,1074,1109,1174`);
  the five anchors within the README match its headings; `LICENSE` exists and is MIT.
- **Step 1:** both `apt` lines and the Ubuntu 22.04 case (`devvm:65-75`); the `usermod`
  line (`devvm:40-42`); "Ubuntu 22.04 … unit tests only"
  (`design/requirements.md:355`).
- **Step 2:** the three install commands (`install.sh:6-7`); `install.sh` links into
  `~/.local/bin`, calls neither `sudo` nor a package manager, names a missing `PATH`
  entry (`install.sh:33-45`); `site.env` (`devvm:173`); "about 100 GB" (`devvm:481`);
  the stop with `sudo install -d -o USER …` (`devvm:541-545`); the question's wording
  and Enter = yes on a first run (`devvm:473-475`, `devvm:502`); the refusal that names
  `devvm create --no-agent` (`devvm:4443-4448`). "It asks three things" holds with the
  answer `n`; after yes a fourth question follows (`devvm:513-518`).
- **Step 3:** `init` writes `.devvm/config.env` (`devvm:701-724`); the
  `DEVVM_PACKAGES` line (`defaults.env:54-56`); packages installed by the first boot
  only (`devvm:3072-3083`).
- **Step 4:** the default size (`defaults.env:11-13`); origin of each value, Enter
  keeps, a last Enter confirms (`devvm:1653-1708`); shares said, download, waiting
  said, next commands (`devvm:4496-4498`, `devvm:1320`, `devvm:4715-4737`,
  `devvm:3170-3214`).
- **Step 5:** six parts (`devvm:6355`); `--parts git,claude`, `--parts git`,
  `--parts -openspec` (`devvm:6367-6437`); it prints the set first (`devvm:6453-6470`,
  `devvm:6511`); `devvm ssh` starts in the checkout (`devvm:1794-1810`).
- **Step 6 and "Usage":** every command and comment of both blocks; `snapshot` `-l`,
  `-u`, `-d` (`devvm:4791-4860`); `destroy` asks and removes machine, disk, snapshots
  and saved state (`devvm:5237-5270`); `prune` and 7 days (`devvm:5555-5591`); `ls`
  and `*` (`devvm:5453-5540`); `status` (`devvm:5124-5235`); `save`, `snapshot`,
  `reset` refused for containers with the way named (`devvm:1599-1607`, `devvm:4794`,
  `devvm:5037`, `devvm:5357`); `devvm` without arguments prints the usage (it exits 1).
- **Machine names:** `<repository>-<branch>` (`devvm:734`, `devvm:1070-1074`); `use`
  (`devvm:5418-5451`); `-n` (`devvm:737-745`).
- **Shared folders:** `/workspaces/<folder>`, writable (`devvm:1992-1995`); the main
  repository's git directory for a linked worktree (`devvm:1996-2006`); read-only
  folders and volumes in `DEVVM_MOUNTS`, fixed at `create` (`devvm:2007-2076`,
  `devvm:2144-2146`); served as the user where `virtiofsd` can (`devvm:2229-2266`);
  `create`, `start`, `reset` warn elsewhere (`devvm:4517`, `devvm:5311`, `devvm:5097`).
- **Push, fetch, cp:** `devvm:5614-5679`; `cp` by `docker cp`'s rules, home folder
  for a relative path, the two examples parse as written (`devvm:749-754`,
  `devvm:6013-6062`); checked before written, size not limited (`design/spec.md:1428`).
- **From a remote:** the files listed, the question, asked again after a change,
  `--trust-unread-definition`, `--commit`, `--work`, `--branch`
  (`devvm:3463-3660`); cloned in the machine without credentials (`devvm:4645-4656`).
- **Containers:** the commands that work; no libvirt needed (`devvm:831-840`); Docker
  left out and said (`devvm:4221-4230`); no check of `/etc/subuid` (`grep subuid devvm`
  finds nothing); the refusal of a writable folder with Docker (`devvm:4200-4206`);
  "as good as root" (`devvm:3953`); shares the host's kernel
  (`design/requirements.md:177-178`).
- **Agent machines:** shares nothing (`devvm:1067`, `devvm:2044-2049`); no `-A`
  (`devvm:1864-1866`); no git identity (`devvm:3034`); the shared token not used
  (`devvm:6129-6132`); the mark outside the machine, read before any project file, a
  failed read stops (`devvm:176-225`, `devvm:968-975`); enrolment instead of devvm's
  installs (`devvm:6491-6499`); `add-work` (`devvm:3722-3742`).
- **Configuration:** the four places and their order (`devvm:855-880`,
  `devvm:985-992`); the limits, restored after the project's file (`devvm:984-991`,
  `devvm:1632-1648`); none by default (`defaults.env:17-19`); six image names
  (`./devvm images`); dated build with checksum, a differing download not used
  (`images:5-6`, `devvm:1329-1334`); a container's image as its publisher updates it
  (`images:12-13`).
- **Project configuration:** `provision.sh` once, after the packages
  (`devvm:3108-3112`); `project_cmd_NAME` (`devvm:6579-6585`); `.devvm/` runs on the
  workstation unasked (`devvm:985-988`, `devvm:1455-1459`;
  `design/requirements.md:267-268`).
- **Versions:** `update`, `version`, a fixed tag (`devvm:783-796`); `--version`
  without the network (`devvm:797-817`).
- **Developing:** the three `tests/run.sh` lines (`tests/run.sh:24-27`,
  `tests/lint.sh:5`); the hook (`.githooks/pre-push`); CI on pull requests
  (`.github/workflows/tests.yml:5-7`).
- **Not built:** `--gpu` refused for libvirt with the container way named
  (`devvm:4403-4406`); Linux x86_64 only (`design/requirements.md:346`); no
  `devcontainer.json` read (`git grep devcontainer.json -- devvm` finds nothing).
- **Nothing proposed reads as built:** every command and option the README names is
  in the help or the code; the open points of `design/spec.md:1425-1445` are not
  stated as built.
- **The old text:** `docs/reference.md` from line 11 equals `upstream/main:README.md`
  from line 21 but for three corrected passages (`diff`: the `[Y/n]` at `create`, help
  outside a repository, `shellcheck`). The old opening's facts are in the README or
  dropped with a reason in `draft-notes.md:19-20`. Nothing else was found missing.

### The motives and their lines

| README | Rests on | Marker |
|---|---|---|
| `:9-11` whom it is for | W17, W14 | `[answered] [stand-in]` |
| `:13-16` the ways before | W1, W2, W3; what a command can use: `spares.md:219-234` | `[answered] [stand-in]`; another tool's documentation |
| `:20` "a machine that works" | W10, W11 | `[answered] [stand-in]` |
| `:22` "names, not ids" | W12, W7, W22 | `[answered] [stand-in]` |
| `:29-30` what the author wanted | W5, W10; the last clause: B-20 | `[answered] [stand-in]` |
| `:31-33` why for others | W9, W13, W16 ("pretty much everyone" became "most people", "very easy" became "very short") | `[answered] [stand-in]` |
| `:55-56`, `:149` containers for those without the rights | W15, W20 | `[answered] [stand-in]` |
| `:149` GPUs | W11 | `[answered] [stand-in]` |
| `:150`, `:289` an agent that works and pushes by itself | `why.md:102-106` | `[record]` |
| `:152` "tests a fixed commit" | `why.md:102-106` | `[record]` |
| `:154` the git identity alone | `why.md:90-93` | `[record]`, a user's words |
| `:153` "the system the project targets" | none: B-21 | |

### The other ways and their rows

| README, table row | Row of `spares.md` | Its source |
|---|---|---|
| checkout, VM by hand | B6, B9 | `man virt-install`; libvirt kbase/virtiofs |
| checkout, container by hand | C3 | docs.docker.com, userns-remap (B-23) |
| clean state, VM | B11, B12 | `man virsh`; kbase/snapshots |
| clean state, container | C7 | `--help` only |
| image | B3 | cloud.debian.org |
| user and key | B5 | cloud-init documentation |
| ready and where | B6, B7 | `man virt-install`, `man virsh` (B-24) |
| Docker, devcontainer | A4 | containers.dev; VS Code documentation |
| Docker, container | C4 | `man podman-run`; VS Code documentation |
| credentials, devcontainer | A, "What is in reach" | VS Code, sharing-git-credentials |
| credentials, workstation | D | code.claude.com, security |
| removal, devcontainer | A7 | `devcontainer up --help`; VS Code documentation |
| removal, VM | B13 | `man virsh` |
| `README:13-14`, first screen | D | code.claude.com, security |

## 5. For which variants each sentence holds

Sentences about what devvm does, outside "A VM from a remote", "Machines in
containers" and "Agent machines". "Says so" means the sentence or its heading names
the limit.

| README | Holds for | Says so? |
|---|---|---|
| `:5-6` dependencies installed | all | n/a |
| `:6` checkout shared into it | ordinary machine of a checkout, shared; not from a remote, not an agent machine, not Docker without id mapping | No (B-01) |
| `:6-7` a second command adds Claude Code | ordinary machines; an agent machine runs the enrolment | No (B-01) |
| `:7` none of the credentials by default | all | Yes |
| `:18` it has `sudo` there | all (`cloud-init/user-data.tmpl:19`) | n/a |
| `:18` root rights end at the machine | see B-02 | No |
| `:19` no login forwards an agent | default; agent machines always | No (B-03) |
| `:22-23` named after project and branch | machines of a checkout; a remote's is named with `-n` | No; `README:253` shows it |
| `:40` shared at `/workspaces/<folder>` | as `:6` | No |
| `:40` root's files belong to the user | VM, recent host | Yes |
| `:41` "clean", `reset` | VM; not Ubuntu 24.04 (B-04) | "In a virtual machine": yes; the host: no |
| `:42` Debian 13; checksum | all; VM | Yes |
| `:43` ids, `sudo`, key | all | n/a |
| `:44` waits; `ssh` needs no address | all | n/a |
| `:45` Docker | VM yes, container no | Yes |
| `:46` no agent forwarded; token | B-03; ordinary machines (B-09) | No |
| `:47` `destroy`, `prune` | all | n/a |
| `:54-140` Getting started | VM, ordinary, checkout, shared, Debian or Ubuntu host | Yes, `:54-56`; not the two Ubuntu cases (B-04, B-05) |
| `:158-162` shared checkout in reach | shared machines | Yes |
| `:163` network not limited | all (B-10 for Docker) | Yes |
| `:169-170` `.devvm/` is code | machines of a checkout; a remote's asks | Yes |
| `:174-177` older hosts | VM | Yes |
| `:184-198` Usage block | `save`, `snapshot`, `reset`: VM only; `ip`: B-12 | Yes, `:201-202` |
| `:206-209` Machine names | machines of a checkout | No |
| `:213-217` Shared folders, paragraph 1 | shared machines, VM and container | "volumes on the machine's own disk": VM; a container's are the tool's volumes (`devvm:2088-2089`). No |
| `:219-221` served as the user | VM | Yes |
| `:226-234` push and fetch | unshared machines of a checkout; not from a remote (`devvm:5602-5612`) | Heading yes; the remote: no |
| `:240-241` `cp` | all | n/a |
| `:299-312` setup-dev, token | ordinary machines | No; `README:292-294` says it for agent machines |
| `:316-320` Test runs | VM with reset; container and remote without (B-13) | Partly |
| `:325-330` Configuration | all; limits: a container has no disk limit applied (`devvm:4215`) | n/a |
| `:335-340` image | VM and container | Yes |
| `:345-352` Project configuration | machines of a checkout; a remote's from its stored definition | No |

## 6. What could not be checked

- **Nothing was run with a machine.** No output of `setup`, `create`, `setup-dev`,
  `reset` or `destroy` was seen; all of it is read from the code.
- **The other tools.** The column "Without devvm" was checked against `spares.md`
  only; its web sources were not fetched (the brief allows none), and `spares.md` ran
  none of the steps.
- **Versions on hosts.** That Ubuntu 22.04 and 24.04 have a `virtiofsd` before 1.13,
  and that Debian 13 and Ubuntu 26.04 have a later one, is from comments and
  `design/requirements.md:299`; `design/spec.md:1440` lists Ubuntu 26.04's version as
  not tried (section 3, question 7). That only Ubuntu 26.04 meets the AppArmor stop is
  the reference's word; the code tests the host, not its name.
- **Rocky hosts with shared folders served by devvm:** not tried per
  `design/spec.md:1437-1439`; the README sends Rocky readers to the reference.
- **Podman's needs.** `/etc/subuid` and `/etc/subgid` as Podman's requirement, and
  whether `pasta` must be installed besides the package `podman` (`spares.md:319-321`):
  Podman's documentation, not fetched.
- **The GPU run** of 2026-12-14 (`design/spec.md:1188`): what it covered.
- **GitHub's anchors** were derived by its rule from the headings, not seen rendered.
- **`why.md`'s answers** came from a stand-in; every `[answered]` in section 4 is
  `[answered] [stand-in]`.
- **"about 100 GB per machine"** is setup's own text (`devvm:481`); the default disk is
  80 GB (`defaults.env:13`), and no measurement was found.
- **"files the workstation runs later (git hooks, a Makefile, `.devvm/`) can be
  changed there"** (`README:160-161`): follows from the writable share with `.git`
  (`defaults.env:63-67`); no specification line says it in these words.

## 7. True, but perhaps not for these readers

Suggestions only. The reader is the one of `README:9-11`.

- `README:359-361` "its output names `werkstatt-update`, a command of another tool,
  which devvm does not need": explains a word the reader meets only if they run
  `--version`; the reference has it.
- `README:291-292` "The mark that says so is kept outside the machine and read before
  any project file; a mark that cannot be read stops the command": a mechanism, where
  the reader needs the effect, which the sentence before it gives.
- `README:260-261` "`--commit`, `--work` and `--branch` choose the definition and the
  repository to work on separately": not understandable without the reference, which
  is linked in the same line.
- `README:363-374` "Developing devvm": for contributors, not for the colleague who
  wants a machine; a link to the reference would carry it.
- `README:126-127` and `README:299-301` list the five further parts twice.
- `README:64-65` "It is covered by devvm's unit tests only, not tried with virtual
  machines": true and useful to the one reader on Ubuntu 22.04; "not tried with
  virtual machines" alone says it.
- `README:201-202` "`save`, `snapshot` and `reset` exist for virtual machines only":
  said again at `README:271` and in the table of "Which machine when".
- `README:219-220` "(the program that serves the folders)": the only place the reader
  needs the name `virtiofsd` is the warning devvm prints; the gloss could go with it
  under "What devvm does not protect".
