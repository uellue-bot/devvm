# Fact check of the new README (step 11)

Not reviewed by a person. Written by a sub-agent in the agent machine `werkstatt-dev`, on
branch `why-b`, 2026-12-18. The text checked is `README.md` at commit 4b081ea; "old" is
`git show f9c3479:README.md`. Line numbers `README:n` are those of 4b081ea; `devvm:n` are
those of the script at the same commit.

## For people: the result in short

- **Sequence of `devvm setup` is wrong in step 3** (F1): setup asks all three questions
  before it finds that the folder cannot be made; the text says it stops at once.
- **"If you skip this step, `devvm setup` stops"** (F2) does not hold on a computer with
  Podman or Docker, nor when only the group is missing.
- **`reset` asks only when it found unpushed work** (F3); the text says it always asks.
- **"each person's own settings … still apply"** (F4): a project's `config.env` overrides
  the person's `site.env`, except the limits.
- **The opening's list of what an agent reaches** (F5) leaves out the network and, in a
  worktree, the main repository's git folder.
- **The owner's words "too general and actually too capable"** became "general and very
  capable" (F6): the complaint was lost.
- **The first screen** names VM or container and the shared checkout, but not agent
  machines, the unshared and from-a-remote ways, or the other systems (section 1).
- Smaller points F7 to F20 below; questions about the code in section 3.

Everything below is the part for agents.

## 1. Variants, the first screen, and the product statement

**Variants, from the code** (not from a text):

| Axis | Values | Source |
|---|---|---|
| Backend | `libvirt` (default), `podman`, `docker`; fixed for the machine's life | `defaults.env:30-33`; `devvm:4423-4466`; `./devvm --help` |
| GPU | none; `--gpu` (containers only, refused for libvirt) | `devvm:4403`, `4118-4131`, `4466` |
| Guest | `debian:13` (default), `ubuntu:22.04/24.04/26.04`, `rocky:9/10`; a cloud image URL (VM only); an OCI reference (container only) | `images:18-23`; `devvm:4036-4051` |
| How the work gets in | shared checkout (default); `DEVVM_SHARE_WORKSPACE=0` with `push`/`fetch`; `create --from REMOTE` | `defaults.env:63-67`; `devvm:1989-2004`, `5602-5612` |
| Role | ordinary; agent machine (`--agent`, or `DEVVM_AGENT_DEFAULT=1`), from a remote only | `devvm:4437-4449` |
| `setup-dev` parts | all six by default; `--parts` | `devvm:6355`, `6471-6537` |
| Host | Debian, Ubuntu, el families get install hints; others none | `devvm:54-79` |

**The first screen** (`README:1-28`, before "## What it takes without devvm") tells a
reader who stops there: a VM by default (libvirt/KVM, Debian 13, one per branch, the
repository's folder shared) or a Podman or Docker container with one option, which can
use NVIDIA GPUs. It does **not** tell them: agent machines; working without a shared
checkout (`push`/`fetch`) or from a remote; that other systems than Debian 13 can be
chosen; that `setup-dev` installs more than Claude Code. Against the brief's test ("a
reader who stops there knows which variants exist") this is a finding (F15).

**Compared with `product-statement.md`:**

- With "The statement after the round" (`product-statement.md:9`):
  - The statement says "with Debian 13 **and Docker**"; the README says "a Debian 13
    system of its own" and leaves Docker out of the first screen (Docker inside is in the
    table at `README:233`).
  - The statement says "one per branch **or worktree**"; the README "one per branch".
  - The statement's life-cycle list has "start, stop, **snapshot**, reset, list and
    remove"; the README's "start, stop, list, reset and remove" drops snapshot.
  - The README adds "on a Linux computer" to the "for whom" sentence; the statement has
    no such restriction (it is a fact of the code, `README:308`, not a difference of
    substance).
  - Both the statement and the first screen leave out the role (agent machine) and the
    two other ways the work gets in; the statement says so itself ("Not in the
    statement", `product-statement.md:15`). The difference to the code's list is
    therefore in both, not only in the README.
- With the variants table (`product-statement.md:27-34`): my list agrees on backend,
  guest (with the correction at `product-statement.md:51`), how the work gets in, role,
  `setup-dev` parts and host. Two differences in the other direction:
  - The statement's host row names supported hosts (Debian 13, Ubuntu 22.04 to 26.04,
    Rocky 9 and 10); the code knows host *families*, not releases (`devvm:54-63`), and
    only Ubuntu 22.04 is singled out (`devvm:68-69`). The README names no supported host
    list (deliberate, `draft-notes.md`, "Ubuntu 22.04 as a host").
  - GPU: the statement keeps it inside the backend row; the code makes it a separate
    option with its own prerequisite (NVIDIA Container Toolkit, `devvm:4113-4131`). Not
    a difference in substance.

## 2. Findings

Each: the quoted line, what is wrong, the source, a corrected wording.

**F1. Order of `devvm setup`.** `README:105-108`: "*The folder for the machines' disks.*
It offers `/var/lib/libvirt/images/devvm`, which your account cannot create. Press Enter;
setup stops, has written nothing, and prints a line starting with `sudo install -d` …
Run that line, then `devvm setup` again."
Setup asks the folder (`devvm:482`), the key (`devvm:494`) and the agent question
(`devvm:503`) first, and tries to make the folder only afterwards (`devvm:540-545`). The
reader answers all three questions, then setup stops; on the second run, since nothing
was written, it is again a first run and Enter again means yes at the agent question
(`devvm:474-475`).
Corrected: "*The folder for the machines' disks.* It offers
`/var/lib/libvirt/images/devvm`, which your account cannot create. Press Enter, and
answer the two questions below; setup then stops, has written nothing, and prints a line
starting with `sudo install -d` that creates the folder. Run that line, then
`devvm setup` again and give the same three answers, `n` included."

**F2. "If you skip this step, `devvm setup` stops and prints the same lines."**
(`README:89-90`.) Holds only where the packages are missing *and* neither Podman nor
Docker is installed (`devvm:458-467`). With Podman or Docker installed, setup goes on and
offers a folder for containers (`devvm:459-461`). With the packages installed but the
group missing, setup does not stop; it writes `site.env` and prints the group line at
the end (`devvm:578-584`). The `ssh-keygen` line comes only when no key is found, and
setup stops only after Enter at the key question (`devvm:487-497`, `494-498`).
Corrected: "If the packages are missing, `devvm setup` stops and prints the install line
and the group line, unless Podman or Docker is installed (see the end of this section);
a missing group or key it names when it comes to it."

**F3. `reset` asks only when it lists something.** `README:164`: "lists unpushed work
first and asks"; `README:200`: "after listing changed files and commits … and asking".
`cmd_reset` asks only when the list is not empty (`devvm:5052-5056`); with nothing
unpushed it reverts without a question. (The help says the same as the README, see Q2.)
Corrected (`README:164`): "return the machine to "clean"; if work in it is not pushed,
lists it first and asks". (`README:200`): "after listing changed files and commits in the
machine that are on no server, and asking, if there are any".

**F4. Precedence of settings.** `README:316-317`: "Colleagues' machines then start from
the same definition; each person's own settings and environment still apply."
`site.env` is read before the project's `config.env` (`devvm:875-878`, then
`devvm:1001-1004`; `defaults.env:1-3`: "a project's .devvm/config.env overrides both"),
so the project overrides the person's settings. Exceptions: the limits
(`defaults.env:15-16`), and lines read from `site.env` only (`DEVVM_SSH_FORWARD_AGENT`,
`defaults.env:22-24`; `DEVVM_CONTAINER_TOOLS`, `defaults.env:35-40`). The environment
does override the project.
Corrected: "Colleagues' machines then start from the same definition; it overrides a
person's own settings, except their limits (below) and a few lines only `site.env` can
set, and the environment of a command overrides it."

**F5. What the agent reaches, in the opening.** `README:15-17`: "In a devvm machine it
reaches the machine's own disk and, by default, one folder of the workstation, the
repository it works on, and none of the workstation's private keys or logins."
In a git worktree the main repository's git directory is shared as a second folder,
writable (`devvm:1996-2004`; the README says so at `README:280`). The network is not
named here, though nothing limits it (`README:283`; no firewall code in `devvm` for VMs,
`grep -n iptables devvm` finds only the Docker FORWARD check at `devvm:4161-4165`). The
sentence reads as a complete list.
Corrected: "In a devvm machine it reaches the machine's own disk, the network and, by
default, the repository it works on (in a git worktree also the main repository's git
folder), and none of the workstation's private keys or logins."

**F6. The owner's finding, softened.** `README:63-64`: "these tools are general and very
capable". `why.md:160` (A8, `[answered]` `[stand-in]`): "I found these tools too general
and actually too capable". Without "too" the sentence is praise, not the reason devvm
exists.
Corrected: "The author's finding was that these tools are too general and too capable
for the purpose: one has to know …".

**F7. "the tools' own documentation does not name".** `README:51` (column "A virtual
machine by hand"): "Packages and access rights that the tools' own documentation does not
name." `spares.md` S12 and L1, L2: "no source found" on the pages read; the count read a
small set of pages (`spares.md:58-79`) and says its counts of outside lookups are a lower
bound (`spares.md:387-390`). It does not establish that the documentation does not name
them.
Corrected: "Packages and access rights, which the pages of the tools read for this
comparison do not name."

**F8. GPU shared with other users, untraced.** `README:234`: "`--gpu` gives them to the
container, and other users of the computer keep them too".
The first half is code (`devvm:4118-4131`: `--gpus all`, or `--device
nvidia.com/gpu=all`). That other users keep the GPUs is not stated in code, `spec.md`
(`spec.md:1248-1249` names only the options) or `requirements.md:179-181`; it is the
author's motive (`why.md:176`, A14, "keep sharing it with users"), which the README
repeats as the author's reason at `README:240`.
Corrected: "`--gpu` gives them to the container (all of them; the computer keeps using
them)" only if a source is found; otherwise "`--gpu` gives them to the container" and
leave the sharing to the author's reasons below the table.

**F9. Machines of other people, libvirt only.** `README:285-288`: "On a computer where
colleagues use the same libvirt, `devvm ls` lists their machines too, `-n NAME` acts on
any of them …".
The same holds with Docker: `container_names` lists every container labelled
`devvm.machine=1` on the daemon, not only the person's (`devvm:239-241`); rootless Podman
lists only the person's own.
Corrected: "On a computer where colleagues use the same libvirt or the same Docker, …".

**F10. "the agent's own credentials", untraced.** `README:271-272`: "it runs the set-up
that the person's settings name, which is where the agent's own credentials come from."
devvm runs the enrolment named by `DEVVM_ENROL_*` or `--enrol-*` (`devvm:6124-6160`); what
the enrolment installs is not in devvm's code or specification. The one credential devvm
passes is a Claude token named with `--claude-token-file` (`./devvm --help`,
"setup-dev … on an agent machine"; `devvm:6127-6131`; `docs/agent-machines.md:129-144`).
Corrected: "In an agent machine `setup-dev` installs nothing of its own: it runs the
set-up that the person's settings name, and passes a Claude token only if named with
`--claude-token-file`."

**F11. "devvm not run as root".** `README:294-295`: "This needs virtiofsd … in version
1.13 or later and devvm not run as root."
The check is on the invoking user (`devvm:2262`, `id -u "$USER_NAME"`), and under `sudo`
`USER_NAME` is the person who ran `sudo` (`devvm:14-17`). `sudo devvm` therefore still
serves the folder as the person; only root's own account does not.
Corrected: "… and devvm run from the person's account (also with `sudo`), not from
root's own."

**F12. `reset` in the opening without its scope.** `README:5-6`: "a few more start, stop,
list, reset and remove machines". `reset` holds for VMs only (`devvm:5037`); the
sentence is outside any variant section and does not say so. Minor; the scope follows at
`README:49` and `README:200`.
Corrected: "… start, stop, list, reset (virtual machines) and remove machines …", or
leave `reset` to the table.

**F13. "the virtualisation that comes with Linux".** `README:7-8`: "run by libvirt/KVM
(the virtualisation that comes with Linux)". KVM is part of the Linux kernel; libvirt and
QEMU are packages that step 1 installs (`README:78`; `devvm:149-166`).
Corrected: "run by libvirt and KVM (Linux's own virtualisation, with packages installed
once)".

**F14. Agent forwarding, narrower than the code.** `README:299-300`: "every program of
the machine's user could use the person's keys through it." The code's own warning says
"every process in the VM can use your keys" (`devvm:1870`, `1881`), which includes root.
Corrected: "every program in the machine could use the person's keys through it."

**F15. First screen does not name all variants.** See section 1. Suggested addition
after `README:9`: "A machine can also be made without the shared folder, from a
repository on a server, or as an *agent machine* that gets nothing of the person's;
another system than Debian 13 is one option ([Which kind of
machine](#which-kind-of-machine))."

**F16. The confirmation after the sizes.** `README:124-126`: "asks for each value: Enter
keeps it, a number changes it." After the three values `create` asks "Make NAME with …?
[Y/n]" (`devvm:1702-1706`); anything but Enter or `y` makes nothing. Minor.
Corrected: add "then asks once more; Enter makes the machine."

**F17. Containers without rights: the author's doubt dropped.** `README:240-241`: "or
where the person has no special group or root rights." A14 (`why.md:176`) adds "I'm not
sure how far that actually works", and Podman itself has to be installed with
administrator rights, with entries in `/etc/subuid` and `/etc/subgid`
(`docs/install.md`, "Prerequisites", the moved old text at old `README:56`).
Corrected: "… or where the person has no special group or root rights once Podman is
installed (the author is not sure how far that goes)."

**F18. GPU with "one option".** `README:8-9`: "with one option it is a Podman or Docker
container instead, which can use the computer's NVIDIA GPUs." The GPU needs a second
option, `--gpu`, and the NVIDIA Container Toolkit on the computer (`devvm:4113-4131`).
Corrected: "… which, with `--gpu`, can use the computer's NVIDIA GPUs."

**F19. "a few minutes" and the Docker refusal missing from the basic case.** Not a false
sentence, an omission in "Getting started": on a workstation where Docker is installed
and the person is not in its group, `devvm create` of a VM refuses ("Docker did not
answer, so devvm cannot check that it has no machine named …; nothing was made"), with
two ways on (`devvm:3926-3941`; `defaults.env:35-40`). The message names the fix, so
the reader is not stuck. Suggested sentence after `README:132`: "If Docker is installed
and you are not in its group, `create` stops and names the line that leaves Docker out."

**F20. Not every command is shown under its scope in the opening's sentence on names.**
`README:18-19`: "names each machine after its repository and branch". A machine made
from a remote or as an agent machine is named with `-n NAME` (`./devvm --help`, "create
--from … with -n VM"). The sentence is in the opening, outside a variant section.
Corrected: "and names each machine made in a checkout after its repository and branch."

## 3. Questions about the code itself

- **Q1.** `cmd_setup` asks for the pool folder first but tries to make it after the
  agent question (`devvm:482`, `540-545`). A person answers three questions, then learns
  that the first answer cannot be used, and on the second run is asked the agent question
  again with Enter meaning yes, since nothing was written. Would a check right after the
  folder's answer (or keeping the answers) be wanted?
- **Q2.** The help says `reset` "first lists what is unpushed … and asks, unless -y";
  `cmd_reset` asks only when the list is not empty (`devvm:5052-5056`). Which is meant?
- **Q3.** `create`'s refusal for `DEVVM_AGENT_DEFAULT=1` names `devvm create --no-agent`
  (`devvm:4447`), without `--backend` on a host where setup offered a container
  (`spares.md`, "What changes with `--backend podman`", already noted there).
- **Q4.** `setup` on a host without libvirt but with Podman *or* Docker takes the
  container path without asking (`devvm:459-461`). A person who skipped the packages by
  mistake gets a container pool in `~/.local/state/devvm` and a hint for `create
  --backend …`, not the install line. Intended?

## 4. For which variants each sentence about what devvm does holds

Sentences outside sections named after one variant ("Getting started" is named the
basic case, a VM, and is left out; tables with a "Which machines" column are scoped).

| Line | Sentence (short) | Holds for | Says so? |
|---|---|---|---|
| 3-6 | one command makes, a second installs Claude Code, a few more start, stop, list, reset, remove | all; `reset` VMs only; `setup-dev` installs Claude Code in ordinary machines only | no (F12) |
| 6-9 | default VM, Debian 13, one per branch, folder shared; option container with GPUs | as said | yes; GPU needs `--gpu` (F18) |
| 15-17 | reaches own disk, one folder, no keys or logins | ordinary machines with the default share; agent machines: no folder | "by default" yes; worktree, network no (F5) |
| 18-19 | names each machine after repository and branch | machines made in a checkout | no (F20) |
| 43 col. devvm | dated build, checksum | VM; containers: publisher's tag | yes |
| 44 col. devvm | `devvm ssh`; `create` returns when ready; host key | all (`--no-wait` aside) | under the column heading "devvm with its default" |
| 45 col. devvm | shared at `/workspaces`, same user id | VM and rootless Podman; Docker refuses writable | heading "default" |
| 47 col. devvm | served as the person or devvm warns | VM (`devvm:2219-2227`, `2255-2266`); containers map or refuse (`devvm:2140-2200`) | heading "default" |
| 49 col. devvm | snapshot, `reset` | VMs | yes |
| 50 col. devvm | `destroy` removes disk, snapshots, volumes | all; containers have no snapshots | partly |
| 51 col. devvm | packages and group; rootless Podman no group | as said | yes |
| 179-181 | `ls` lists all machines | all | yes |
| 189-192 | name after repository and branch; `-n` | machines made in a checkout | no (as F20) |
| 205-206 | container refuses `save`, `snapshot`, `reset` | containers | yes |
| 208-212 | one machine per branch; `devvm use` | machines in a checkout | implicit |
| 216-218 | `devvm ip`, `ssh -L` | all; for Podman `ip` prints `127.0.0.1:PORT` (help) | no; harmless |
| 245-251 | short names; checksum for VM; container image updated | as said | yes |
| 258-260 | three ways the work gets in | VM and container; writable share refused on ordinary Docker | the container table says it |
| 277-282 | shared checkout | default share, all backends | "With the default" yes |
| 283-284 | network not limited | all | implicit |
| 285-288 | machines of other people | libvirt and Docker | libvirt only (F9) |
| 289-290 | container shares kernel | containers | yes |
| 291-297 | served as root on some systems | VMs | implicit (names virtiofsd) |
| 298-300 | `ssh -A` refused | all; agent machines always | yes |
| 301-303 | `.devvm/` runs unasked in a checkout | all | yes |
| 304-305 | what `reset` does not list | VMs | implicit (`reset`) |
| 313-318 | `.devvm/` definition | all | yes; precedence wrong (F4) |
| 320-323 | `devvm test` | VM with reset; container `--no-reset`; machine from a remote also `--no-reset` only (`devvm:6088-6091`) | containers yes; remote no |
| 325-328 | limits | all (containers: no disk size) | not needed |

## 5. Sentences on why devvm exists, its author's aims, whom it is for

| Line | Sentence (short) | Line of `why.md` | Marker | Note |
|---|---|---|---|---|
| 3-4 | "gets an isolated machine up … with little to set up" | A10 (`why.md:165`) | `[answered]` `[stand-in]` | "least amount of fuss" |
| 11-12 | for people who work with coding agents, not virtualisation or container experts | A12 (`why.md:170`) | `[answered]` `[stand-in]` | "on a Linux computer" is a product fact, not a motive |
| 61 | began as a script that brought up a VM for one project | A11 (`why.md:166`); W1 (`why.md:93`) | `[answered]` `[stand-in]`; `[record]` | |
| 61-63 | ran agents on the workstation, then a devcontainer, then looked at VMs by hand | A1, A2, A3, A9 (`why.md:150-152`, `161`) | `[answered]` `[stand-in]` | |
| 63-65 | tools general and capable; one has to know … | A8 (`why.md:160`) | `[answered]` `[stand-in]` | wording softened (F6) |
| 65 | that knowledge fixed in a tool for one purpose | A15 (`why.md:181`), A10 | `[answered]` `[stand-in]` | |
| 66-67 | a path easy enough that colleagues take it | A11, A1 (`why.md:150`, `166`) | `[answered]` `[stand-in]` | |
| 238-241 | the author's reasons for VM and container | A14 (`why.md:176`) | `[answered]` `[stand-in]` | the doubt dropped (F17) |
| 241-242 | the list for containers not yet complete | A14 | `[answered]` `[stand-in]` | |
| 302-303 | devvm is for repositories one trusts | none in `why.md`; `design/requirements.md:268` ("[README]"); old `README:1164` | — | a usage limit, not a motive; source is the old text, carried over |

No motive without an `[answered]`, `[relayed]` or `[record]` line was found; the last row
is a limit of use with its source in the requirements.

## 6. Sentences on what a reader would do without devvm

| Line | Sentence (short) | Row of `spares.md` | Source of the row |
|---|---|---|---|
| 14 | agent on the workstation reaches every file its user can edit | Way 1, N1/N2; S7 | `code.claude.com/docs/en/sandboxing` |
| 17-18 | by hand: choose a system, compose options, find how to log in | L3, L7, L6/L8/L9; S1, S2, S4 | `cloud.debian.org/images/cloud/`; `virt-install --help`, `man virt-install`; `virsh help` |
| 42 | where the machine comes from (three ways) | S1 | Claude Code's and VS Code's pages; `virt-install --help` |
| 43 | which system | S2 | D5; `cloud.debian.org` |
| 44 | how to get in | S4 | D7; L6, L8, L9 |
| 45 | repository in, files mine | S5 | Claude Code's devcontainer page; `libvirt.org/kbase/virtiofs.html` |
| 46 | how the agent gets in | S6 | D5, D9 (Claude Code's devcontainer page); L12 |
| 47 | what the agent reaches | S7 | sandboxing page; D3 (`docs.docker.com/engine/install/linux-postinstall/`); L11 with `devvm:2206-2211` (devvm's own finding, not the pages) |
| 48 | what runs, which is mine | S8 | `why.md` A5; `virsh help` |
| 49 | back to clean | S10 | Claude Code's page; `virsh help` |
| 50 | get rid of it | S11 | `why.md` A5 (no page read); `virsh help undefine` |
| 51 | install and rights first | S12 | Docker's install page; for libvirt by hand "no source found" (F7) |
| 53-57 | five ideas, seven lookups, five values; devvm none, one, none | Way 3 indicator table (`spares.md:206-218`); devvm table (`spares.md:260-272`) | counted on paper; numbers agree |
| 191-192 | nobody has to pick their machine out of a list of ids | S8 | `why.md` A5, A6 |

All found. The numbers at `README:54-56` agree with `spares.md` (concepts 5, outside
lookups 7, values 5; devvm 0, 1 in the product's documentation, 0). The README does not
pass on that the devvm way's count had 3 recoveries and 2 decisions without default
(`spares.md:262`, `268`); "none" there refers only to the three named indicators, which
is correct.

## 7. Built, not only specified; what the old text told its readers

- Nothing only specified reads as built. Checked: shares served as the person (code
  `devvm:2241-2266`), agent machines (`devvm:4437-4449`, `6124`), trust question for a
  remote (`devvm:3573-3622`), container refusals (`devvm:1603-1607`, `4794`, `5037`,
  `5358`, `6086`), `--gpu` (`devvm:4113-4131`; tested with stand-ins only,
  `tests/unit/containers.sh:1321-1367`, no GPU in `tests/e2e/`, as the README says).
- The old opening (old `README:1-19`) fact by fact: `draft-notes.md` accounts for all 13
  facts; I agree with its table, with one correction: fact 11 is narrower in the new text
  as said, but the opening sentence now omits the network (F5).
- The old first steps (Prerequisites, Installation, Usage): moved to `docs/` as they
  were. Checked for `docs/install.md`: `diff` of old `README:21-86` against
  `docs/install.md` shows only the changed link to `containers.md` and two blank lines.
- Dropped from the README and present only in `docs/`: the `~/.profile` note (log in
  again after the first install, old `README:73-76`); the passphrase and `ssh-add` note
  (old `README:180-181`); the nftables/Docker forward rule (old `README:37-44`); the
  Podman `subuid`/`subgid` entries (old `README:56`). Not dropped on purpose in
  `draft-notes.md`, but in `docs/`, which the brief allows. The `~/.profile` note matters
  in step 2: `install.sh` tells the reader to add a PATH line (`install.sh:43-44`), where
  on Debian and Ubuntu logging in again suffices.

## 8. Checked and found correct

Command: `./devvm --help` (exit 0). Code lines as cited.

- Install line and Ubuntu 22.04 exception (`devvm:66-74`); `usermod` line
  (`devvm:39-41`); `ssh-keygen -t ed25519` (`devvm:491`); `~/.ssh/id_*.pub` pattern
  (`devvm:484`).
- Clone URL and `install.sh` (`install.sh:6-7`, `13`, `38`, `41-45`): links into
  `~/.local/bin`, no root needed, prints the PATH line.
- Setup: writes `~/.config/devvm/site.env`; offers `/var/lib/libvirt/images/devvm`;
  "Needs ~100 GB per VM"; prints `sudo install -d -o USER POOL`; prompt "Make VMs agent
  machines by default? [Y/n]"; Enter yes on a first run; run again to change
  (`devvm:458-590`). Without libvirt and with Podman or Docker: pool
  `~/.local/state/devvm`, ends with `create --backend TOOL` (`devvm:459-461`, `568-590`).
- `create` refuses with `DEVVM_AGENT_DEFAULT=1` and names `--no-agent`
  (`devvm:4444-4448`); sizes 8, 16384, 80 (`defaults.env:11-13`); Enter keeps, a number
  changes (`devvm:1681-1697`); no look at the host's memory (`grep` for `MemTotal`,
  `nproc`, `/proc/meminfo`: none); shares printed writable or read-only
  (`devvm:2079-2084`); "usually a few minutes" (`devvm:4727`); ready line
  (`devvm:3172`, `4901-4906`); Ubuntu 24.04 snapshot with three commands
  (`devvm:4866-4884`, `4894`).
- `setup-dev`: copies git name and e-mail, default parts and their list, `--parts
  git,claude` means only those, says the set first (`devvm:6355`, `6449-6537`; help).
- Token file in `site.env`, usable by anything in the machine (`defaults.env:89-92`).
- `reset`: own disk only; lists repositories at the first level of the VM user's home
  only (`devvm:4920`); `snapshot dev` / `reset dev` (`devvm:6548-6549`).
- `destroy`: asks, removes disk and snapshots, prints a line; keeps base image and host
  key (`devvm:5246-5270`; help); containers with volumes (`devvm:4322-4347`).
- `ls` header (`devvm:5521`); `*` mark; every machine of all backends.
- Names: `<repository>-<branch>` (`defaults.env:5-9`; `devvm:727-731`); `-n`; `use`,
  `use --clear` (help).
- Container refusals in one line with the way on (`devvm:1603-1607` and callers).
- Container table: no Docker inside (`devvm:4220-4229`); GPU refused for VMs
  (`devvm:4403`, `4466`); writable share with rootless Podman, refused on ordinary Docker
  (`devvm:2140-2200`).
- Images: short names (`images:18-23`), dated builds and sha256, container images are
  publisher tags (`images:4-13`); `devvm images`.
- Unshared: `push`, `fetch` as `<machine>/*`; `DEVVM_MOUNTS` still applies
  (`devvm:2005-2068`); from a remote: shows remote, commit, files, asks
  (`devvm:3573-3622`).
- Agent machine: no share, no forwarded agent, no git identity, no shared token
  (`devvm:2041-2047`, `1865-1866`, `3176-3184`, `6127-6131`); public key in
  (`cloud-init/user-data.tmpl:20-21`).
- Account inside with the person's uid; host key made on the workstation and checked
  (`cloud-init/user-data.tmpl:14-15`; `devvm:4582-4584`, `1421`).
- virtiofsd served as the person with 1.13+; warning at `create` and `start`
  (`devvm:2219-2227`, `2255-2266`, `2971-2975`, `4525`).
- `ssh -A` refusal and agent machines (`devvm:1863-1881`).
- `.devvm/commands.sh` sourced without a question in a checkout (`devvm:1455-1459`);
  `provision.sh` (`devvm:3110-3124`); `devvm init` writes `config.env` (`devvm:701-724`).
- `devvm test` (`devvm:6064-6110`): reset to "clean", `DEVVM_TEST_COMMAND`, status; in a
  container `--no-reset` only.
- Limits in `site.env` (`defaults.env:15-19`; `devvm:1640-1645`).
- No `devcontainer.json` read (`grep -n devcontainer devvm`: only conventions at
  `devvm:1966-1969`, `3029-3031`).
- `LICENSE`: MIT. Unit and end-to-end tests exist (`tests/unit/`, `tests/e2e/`).
- Links: every `docs/` file linked exists and holds the heading its link names;
  anchors derived from the headings (`grep -n '^#' docs/*.md`): `#prerequisites`,
  `#installation`, `#upgrading-from-the-version-in-the-data-management-system-repository`,
  `#configuration`, `#the-guests-image`, `#project-configuration`, `#usage`,
  `#vm-names-one-per-branch-or-worktree-by-default`, `#long-lived-vms`,
  `#copying-files`, `#test-runs`, `#shared-folders` (with "Shared folders are served as
  you" at `docs/shared-folders.md:94`),
  `#without-a-shared-checkout-push-and-fetch`. README-internal anchors
  `#getting-started`, `#which-kind-of-machine`, `#what-devvm-does-not-protect` match
  headings. `design/research/benefits-readme/spares.md` exists.
- The `ls` sketch is marked as one, uses an address from the documentation range.

## 9. Not checked

- No machine or container was made; every behaviour is read from the code, not run.
  `tests/run.sh unit` was not run.
- Anchors were derived from headings, not followed in a rendered page on GitHub.
- The GitHub issues link (`README:360-361`): the URL was not fetched; that the project
  takes questions there has no source in the repository (`draft-notes.md`, "Help").
- That a non-default `DEVVM_LIBVIRT_URI` (another computer) does not work
  (`README:309`): the default is local (`defaults.env:42`); how far a remote URI fails
  was not traced.
- That the GPUs stay usable by other users with `--gpu` (F8): no source found; not
  testable here.
- Ubuntu 24.04's virtiofsd version (1.10) is from the code's comment (`devvm:2250-2251`),
  not checked on a host.

## 10. True, but possibly not for these readers (suggestions)

- `README:53-59`, the count and the link into `design/research/`: a first reader cannot
  use "five ideas … five values to carry" without the research file; one sentence ("By
  hand, the task needs ideas, lookups and values that devvm takes over; the count is in
  …") would do.
- `README:330-354`, "Where the rest is": the table repeats the document names linked
  above; useful for devvm's messages only until they point to `docs/` (a known open
  point).
- `README:356` repeats `README:220` ("`devvm --help` … every command").
- `README:363-364`, "one Bash script with unit tests and end-to-end tests": for people
  who develop devvm, not for the reader of the first steps; the link alone suffices.
- `README:307-308`, "not an implementation of the devcontainer specification": the
  README says elsewhere that the reader has never used a devcontainer; the sentence
  answers a question this reader does not ask.
