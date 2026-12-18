# What devvm spares (step 7): one task, four ways, counted on paper

Not reviewed by a person. Written by a sub-agent (Fable 5.2) in the agent machine
`werkstatt-dev`, on branch `why-b`, 2026-12-18. **Everything here is counted on paper**: no
machine or container was made, started or removed; only help texts, manual pages, code and
documentation pages were read.

## For people: the result in short

- **The task:** a coding agent (Claude Code) works on my git repository in a machine apart
  from my workstation. End: "I am in a shell inside a new machine, my repository is there,
  Claude Code is installed there, and I can start it." Goal: whatever the agent does there
  cannot damage my workstation or other people's things on it.
- **Levels by the rule of `load-indicators.md`** (from extraneous events only): nothing at
  all: *heavy* (the goal is given up); a devcontainer: *heavy*; libvirt by hand: *heavy*;
  devvm with a libvirt VM: *moderate*; devvm with `--backend podman`: *moderate*. The level
  and the kinds of event carry; a single count does not (two testers of one way differed by
  up to a factor of three in single counts, `load-indicators.md`, "Reporting").
- **What devvm removes most** (table S below): composing the machine from an image and a
  dozen options (S1, S2), finding the machine's address, user and key to get in (S4), getting
  the repository in with files owned by the same user (S5), and telling one's own machine
  from others' by a readable name (S8).
- **What devvm adds** (list E below): three stops on the way that each name their fix (E1
  packages named when `setup` stops, E2 the offered folder cannot be made, E3 the offered
  answer "agent machines by default" makes the next `create` refuse), one question about a
  term before the task needs it (E3), sizes offered without a look at the host (E5), more
  installed than Claude Code (E6), and a warning about the writable shared checkout that
  stands only in the README (E4).
- **Weak spots of this count:** the counter knows the field, so lookups and missing concepts
  are under-counted (a lower bound); the README was not read by instruction, so the devvm
  way is counted from what devvm prints; several steps of the ways without devvm have no
  source in the allowed pages and are marked "no source found".

Everything below is the part for agents: profile, sources, steps, tables.

## Before counting

**Profile** (`readers.md`, "After the round"; the owner's words by a stand-in): a colleague
who runs a coding agent directly on the workstation today, "got uncomfortable after realizing
what could happen, but is also not ready to become a containerization and virtualization
expert"; a novice with little Docker knowledge. Knows git as a user, a shell well enough to
follow commands from a text, `sudo apt install` when told the line; has a Linux workstation
(Debian or Ubuntu, possibly shared), a git repository, an SSH key or can make one when told
how. Has never used libvirt, `virsh`, `virt-install`, cloud-init, a devcontainer
configuration, a folder shared into a virtual machine, or a snapshot. Does not know the
words libvirt, KVM, cloud-init, cloud image, qcow2, virtiofs, storage pool, rootless
container.

**Taken as prepared and not counted, in every way:** the workstation with hardware
virtualisation, git, `curl`, an SSH key pair, a Claude account, Claude Code on the
workstation (the person uses it today), an editor (VS Code, for the devcontainer way). The
sign-in to Claude Code in the new machine is intrinsic and the same in all ways; it is not
listed again.

**Marks:** *intrinsic* (the task asks it) or *extraneous* (the tool, the text or the way
causes it); counts are written `total [extraneous]`.

**Sources read** (all on 2026-12-18):

- Run here: `virt-install --help`, `virt-install --cloud-init=?`, `man virt-install`
  (virt-install 5.0.0), `virsh help` and `virsh help <command>` (libvirt 11.3.0),
  `devcontainer --help`, `devcontainer up --help`, `devcontainer exec --help` (0.93.0),
  `./devvm --help` in `/home/dev/devvm/.worktrees/why-b`, `ls -ld /var/lib/libvirt/images`.
- Web pages (tools' own documentation): `code.claude.com/docs/en/devcontainer`,
  `…/sandboxing`, `…/permissions`, `…/setup`; `code.visualstudio.com/docs/devcontainers/tutorial`
  and `…/containers`; `containers.dev/implementors/json_reference/`;
  `docs.docker.com/engine/install/debian/` and `…/linux-postinstall/`;
  `libvirt.org/uri.html`, `libvirt.org/auth.html`, `libvirt.org/kbase/virtiofs.html`;
  `docs.cloud-init.io/en/latest/reference/examples.html` and `…/tutorial/qemu.html`
  (reached by a redirect from `cloudinit.readthedocs.io`); `cloud.debian.org/images/cloud/`.
  Each page was read through a fetch that summarises: quotes below are as the fetch gave
  them, and line numbers do not exist for them.
- devvm: `devvm` (the lines cited), `install.sh`, `defaults.env`, `images`,
  `guest/setup-dev.sh`, `cloud-init/user-data.tmpl`, `cloud-init/meta-data.tmpl`,
  `inventory.md` rows I1 to I171. **`README.md` was not read.**
- Not read, and marked where a step would need them: `docs.openstack.org` (named by
  `man virt-install` for the login name of a cloud image), `github.com/devcontainers/cli`
  and `github.com/anthropics/devcontainer-features` (named by Claude Code's page), any
  Debian or Ubuntu page on libvirt's packages and groups. No fetch was denied.

---

## Way 1: nothing at all (the agent on the workstation, as today)

On paper. The end is reached in name only ("a shell, my repository, Claude Code"), in no
new machine, and the goal is given up.

| # | Step | Source | Knows what to do? | Knows it worked? |
|---|---|---|---|---|
| N1 | In the repository on the workstation: `claude` | `code.claude.com/docs/en/setup` ("open a terminal in the project you want to work in and start Claude Code") | yes | yes for the start; nothing at this step says what is in reach |
| N2 | Answer each question "may I run this command / change this file" while working | `code.claude.com/docs/en/permissions` (table: Bash commands need approval "except a built-in set of read-only commands"; file changes need approval) | no: each is a decision about a command the person may not understand, and nothing proposes an answer | no: once approved, the command runs with the person's rights and there is no undo |
| N3 | Optional: turn on the built-in limits with `/sandbox` (on Linux "install two packages first") | `code.claude.com/docs/en/sandboxing` | only if the person finds the page | misleading as a remedy: the page itself says "Bash sandboxing isn't a security boundary" and sends to "a container or virtual machine" |

What is then within the agent's reach, from Claude Code's own pages: "By default, these
commands can change any file you can edit and connect to any website or server you can
reach" (`…/sandboxing`); with the limits on, commands still "can read most of your files,
including many credentials" (same page); hooks and local MCP servers run "with the same
access you have" (same page). On a shared workstation that includes what colleagues left
readable or writable; the owner's own example is a model "using my colleague's Conda
environment" (`why.md`, A4). What the person's groups add (for example `docker` or
`libvirt`): no source read.

| Indicator | Count | Events (step, cause) |
|---|---|---|
| Decision without a default | 1 [1] | N2: approve or refuse, repeated at every command; cause: the only protection is the person's own judgment per command |
| Concept the step needs | 0 | |
| Lookup | 1 [1] | N3: that built-in limits exist and what they are worth; found in the product's documentation |
| Value to carry | 0 | |
| Hidden dependency | 0 | |
| Feedback missing or misleading | 1 [1] | N1: nothing at the start shows what the agent can reach |
| Recovery | 0 | |
| Irreversible step | 1 [1] | N2: an approved command acts on the workstation; no dry run, no undo |
| Something of others in reach | 1 [1] | N2: everything the person's account can reach on a shared workstation (`why.md`, A4) |
| Goal undone | 1 [1] | N1: the end is reached without any separation; Claude Code's page warns (noted), the person today does not read it on the way |
| Left behind | 0 | |

Plain numbers: commands typed 1; administrator rights 0 (2 packages for `/sandbox`);
documents opened 0 to 2. **Level: heavy** (goal undone). The level and the kinds of event
carry; a single count does not.

---

## Way 2: a devcontainer

On paper. The path with VS Code, as Claude Code's own page walks it ("The steps below use VS
Code as an example"). Extra prepared: none.

| # | Step | Source | Knows what to do? | Knows it worked? |
|---|---|---|---|---|
| D0 | Find out that this way exists and what it needs: an editor that supports dev containers, Docker, a configuration file | `code.claude.com/docs/en/devcontainer` (intro and the tip "New to dev containers? The VS Code Dev Containers tutorial walks through installing Docker, the extension, and opening your first container") | lookup, product's documentation (intrinsic: the task is to install Claude Code) | n/a |
| D1 | Decide which Docker to install: the tutorial says "Docker Desktop, or an alternative"; the requirements page says for Linux "Docker CE/EE 18.06+ and Docker Compose 1.21+. (The Ubuntu snap package is not supported.)" | `code.visualstudio.com/docs/devcontainers/tutorial`, `…/containers` | no: a decision, two pages of one product name two things | n/a |
| D2 | Install Docker Engine: uninstall conflicting packages, set up Docker's apt repository, install the packages, `sudo docker run hello-world` (8 command blocks on the page) | `docs.docker.com/engine/install/debian/` | yes, by copying; lookup in another product's documentation | yes (`hello-world`) |
| D3 | `sudo usermod -aG docker $USER`, then log out and in | `…/containers` ("Add your user to the docker group by using a terminal to run: sudo usermod -aG docker $USER") | yes | no: the VS Code page gives the line without a word on what it grants; Docker's page says "The docker group grants root-level privileges to the user" (`docs.docker.com/engine/install/linux-postinstall/`) |
| D4 | Install the extension "Dev Containers" in VS Code | tutorial | yes | yes |
| D5 | Write `.devcontainer/devcontainer.json` in the repository with an `image` and the Claude Code feature; "Replace the image line with your project's base image" | `code.claude.com/docs/en/devcontainer`, step 1; the file's about 42 properties: `containers.dev/implementors/json_reference/` | partly: the example can be copied; what an image is and which one fits the project is not said | no feedback until D6 |
| D6 | Command Palette (`F1`): "Dev Containers: Open Folder in Container..." (or "Rebuild Container"); confirm that the folder is trusted | `…/containers`; `code.claude.com/docs/en/devcontainer`, step 2 | yes | yes: the editor reconnects; a failed Node.js install is named with its fix on Claude Code's page |
| D7 | Terminal > New Terminal (now inside the container), `claude`, sign in | tutorial; `code.claude.com/docs/en/devcontainer`, step 3 | yes | yes. End reached |
| D8 | Decide what the agent may do there: `--dangerously-skip-permissions` or not, an outbound firewall or not | `code.claude.com/docs/en/devcontainer`, "Run without permission prompts", "Restrict network egress" | no: a decision the page leaves open | n/a |
| D9 | Keep the sign-in across rebuilds: a named volume at `~/.claude` **and** `CLAUDE_CONFIG_DIR` set to the same path | same page, "Persist authentication and settings across rebuilds" | only after the first rebuild lost the sign-in | the page names the symptom |
| D10 | See what runs, stop, remove: the editor's Remote Explorer ("right-click on a running container, and select Stop Container"); closing VS Code stops the container | `…/containers`, "Managing containers" | lookup; from a shell there is no such command: `devcontainer --help` lists `up`, `set-up`, `build`, `run-user-commands`, `read-configuration`, `outdated`, `upgrade`, `features`, `templates`, `exec`, nothing that lists, stops or removes | no source found: how to remove the images and volumes that remain; the owner: "I needed `docker ps` to figure out what was running, docker commands to shut down stuff and prune" (`why.md`, A5) |

What the documentation says of the goal: "Claude can still modify any file in the
bind-mounted workspace, which appears directly on your host, and reach anything the
container's network policy allows"; "Only use dev containers when developing with trusted
repositories, and monitor Claude's activities" (`code.claude.com/docs/en/devcontainer`). The
warning is noted; the decision it leaves is D8. The membership in the group `docker` (D3)
is on the path without a warning.

Without VS Code (a workstation reached through a shell): `devcontainer up
--workspace-folder .` and `devcontainer exec --workspace-folder . bash`
(`devcontainer up --help`, `devcontainer exec --help`); no source found: how to install that
command (the page links to a repository that was not read); stopping and removing then goes
through Docker's own commands (another product's manual).

| Indicator | Count | Events (step, cause) |
|---|---|---|
| Decision without a default | 2 [2] | D1 which Docker (two pages disagree); D8 permissions and firewall (left open by the page) |
| Concept the step needs | 2 [2] | D5 image (which one, from where); D8 "bind-mounted workspace" (needed to judge what stays in reach) |
| Lookup | 4 [3] | D0 Claude Code's page (intrinsic); D1 VS Code's pages; D2 Docker's install page; D10 how to see, stop and remove. All in the tools' own documentation, of three products; outside: 0 found, 1 not found (images and volumes that remain) |
| Value to carry | 0 | |
| Hidden dependency | 2 [2] | D3 the group counts only after a new login; D9 the volume works only together with `CLAUDE_CONFIG_DIR` (the page links the two, but only under "persist") |
| Feedback missing or misleading | 1 [1] | D3: nothing on the path says what the group grants |
| Recovery | 0 (2 named as possible by the pages: Node.js install, sign-in with a `localhost` error; fix named on the page) | |
| Irreversible step | 0 | |
| Something of others in reach | 1 [1] | D3/D10: with the group, every container on a shared workstation, told apart by ids (`why.md`, A5, A6: "afraid to accidentally misidentify a container and kill an active service"); no page read marks one's own |
| Goal undone | 1 [1] | D3: "root-level privileges" on the workstation for the account the agent's host side runs as, given on the way to the isolation, without a word in the page that gives the line |
| Left behind | 1 [1] | D10: images and volumes after the container is removed (`why.md`, A5; no documentation page read for it) |

Plain numbers: commands typed about 8 (Docker's blocks, `hello-world`, `usermod`, `claude`),
plus 3 actions in the editor; administrator rights at least 4; documents opened 5 (Claude
Code's page, VS Code's tutorial and requirements page, Docker's install and post-install
pages); 1 file written by hand. **Level: heavy** (concepts the steps need; goal undone at
D3). The level and the kinds of event carry; a single count does not.

---

## Way 3: libvirt by hand

On paper. A virtual machine from Debian's cloud image, made with `virt-install`, managed
with `virsh`, the repository shared into it. The short path was taken wherever two exist
(the key through `--cloud-init clouduser-ssh-key=` instead of a user-data file written by
hand).

| # | Step | Source | Knows what to do? | Knows it worked? |
|---|---|---|---|---|
| L0 | Find out which tools to use at all (`virt-install`, `virsh`, a cloud image, cloud-init) | no source found in any page read: the owner's own way was "what my colleague did" (`why.md`, A3) | no: outside, asked someone | n/a |
| L1 | Install the tools | no source found: the package names for Debian or Ubuntu are on none of the pages read | no: outside | `virt-install --version` |
| L2 | Decide which libvirt to talk to and get access to it: "qemu:///system connects to a system mode daemon", "qemu:///session connects to a session mode daemon"; with polkit the default is to "authenticate using the user's password" | `libvirt.org/uri.html`, `libvirt.org/auth.html`; no source found: which of the two to take, and the group that gives access without a password on Debian (the page's example names `wheel` and a rule file) | no: a decision, a concept (two daemons), a lookup outside | no |
| L3 | Choose the image: release folders by code name (`trixie/`, `bookworm/`, ...), variants `azure`, `ec2`, `generic`, `genericcloud`, `nocloud`, several file formats | `cloud.debian.org/images/cloud/` | no: two decisions (variant; which file), a concept (what a cloud image is and that it has no login) | n/a |
| L4 | Download it, check it against `SHA512SUMS`, decide where it lies | same page (names the checksum file); no source found: the command to check, and that the folder must be reachable by the user QEMU runs as (that this fails is known from devvm's own comment, `devvm:4494-4495`: "not at virt-install's 'Permission denied' after it") | no: a decision without a default (the manual's example path is `/home/user/VMs/`), a lookup outside | no: the failure comes at L7 |
| L5 | Give the machine a disk larger than the image | no source found (neither `man virt-install` nor the image's page says how to enlarge an imported image) | no: outside | no |
| L6 | Let the first start put the public key in: `--cloud-init clouduser-ssh-key=PATH` | `man virt-install`, "--cloud-init" ("distro cloud images, which have locked login accounts by default"; "The account name is different per distro cloud image. Some common ones are documented here: https://docs.openstack.org/...") | lookup in the manual; the account name is outside (another product's manual, not read) | no |
| L7 | Compose the command: `virt-install --connect ... --name ... --memory ... --vcpus ... --osinfo ... --disk ... --import --cloud-init ... --network ... --graphics none --noautoconsole` | `virt-install --help` (each option); `man virt-install`, example "Create a VM around an existing debian9 disk image" (`--import --memory 512 --disk ... --osinfo debian9`); "Use '--osinfo list' to see a full list" | no: the size is a decision (the example's 512 is made for something else), the name is the person's (intrinsic), `--osinfo` a lookup in the help | partly: without `--noautoconsole` the terminal attaches to the machine's console; a "Permission denied" from L4 has to be understood and repaired |
| L8 | Find the machine's address: `virsh domifaddr NAME` or `virsh net-dhcp-leases NETWORK` | `virsh help domifaddr`, `virsh help net-dhcp-leases` | lookup in the help; needs the machine's name and the idea that the machine gets an address from libvirt's network | yes, once an address shows |
| L9 | `ssh USER@ADDRESS`; answer the question about the unknown host key; wait until the first set-up has finished (`cloud-init status --wait`) | `ssh`: the person knows it; `docs.cloud-init.io/en/latest/tutorial/qemu.html` (the status command) | partly: carries the user name (L6) and the address (L8) | no: nothing says when the machine is ready, and the host key cannot be checked against anything |
| L10 | Decide how the repository gets in: clone inside (then a credential must go into the machine) or share the folder | no page read compares the two | no: a decision | n/a |
| L11 | Share the folder: `--filesystem /source/on/host,/target/point/in/guest` "will not be automatically mounted"; libvirt's page asks for a `<memoryBacking>` element and a `<filesystem>` element in the machine's XML and, inside, `mount -t virtiofs mount_tag /mnt/mount/path`; it "does not give a virt-install command line" | `man virt-install`, "--filesystem"; `virt-install --help` (`--memorybacking`); `libvirt.org/kbase/virtiofs.html` | no: two concepts (the machine's XML definition; shared memory for the share), and the machine of L7 has to be made again or its definition edited | no: files in the share belong to another user id unless the account inside has the host user's id (no source found); who the share's server runs as is not said on the page for the system daemon |
| L12 | Install Claude Code inside: `curl -fsSL https://claude.ai/install.sh \| bash`, `claude --version` | `code.claude.com/docs/en/setup` | yes (intrinsic lookup) | yes |
| L13 | `ssh USER@ADDRESS`, `cd` to the mounted folder, `claude` | as L9, L11 | yes, carrying user, address, path | yes. End reached |
| L14 | Later: see what runs (`virsh list --all`), stop (`virsh shutdown`; `virsh destroy` is "destroy (stop) a domain"), go back (`virsh snapshot-create-as`, `virsh snapshot-revert`), remove (`virsh undefine NAME --remove-all-storage`, "use with caution") | `virsh help` and `virsh help undefine` | lookup in the help | partly: `list` on the system daemon shows every user's machines without a mark; the image copy and the `known_hosts` entry stay |

Of the goal: with the share served by the system daemon, "root in a VM can leave a
setuid-root program or a device node in a writable shared folder" (devvm's own finding,
`devvm:2206-2211`); nothing in the pages read for L11 says so.

| Indicator | Count | Events (step, cause) |
|---|---|---|
| Decision without a default | 7 [6] | L2 system or session; L3 variant; L3 file; L4 where it lies; L7 size; L10 how the repository gets in; L7 the name (intrinsic) |
| Concept the step needs | 5 [5] | L2 two libvirt daemons; L3 cloud image and its first set-up; L8 libvirt's network gives the address; L11 the machine's XML definition; L11 shared memory for a shared folder |
| Lookup | 18 [17] | in the tools' own help and documentation, 10: L2 (two pages), L3, L6, L7 (`--import` example, `--osinfo list`), L8, L9, L11 (manual, libvirt's page); outside, 7: L0 which tools (asked someone), L1 packages, L2 access, L4 check command and folder rights, L5 disk size, L6 account name; intrinsic, 1: L12 |
| Value to carry | 5 [5] | the machine's name (L7 to L8, L14), the image's path (L4 to L7), the account name (L6 to L9, L13), the address (L8 to L9, L13), the share's tag (L11, host to guest) |
| Hidden dependency | 3 [3] | L2/L7/L8: `virt-install` and `virsh` must name the same daemon; L4/L7: the image's folder and QEMU's user; L11: the account's id inside and the owner of the files outside |
| Feedback missing or misleading | 3 [3] | L9 nothing says when the machine is ready; L9 the host key question cannot be checked; L14 `destroy` means stop |
| Recovery | 2 [2] | L7 "Permission denied" on the image (fix had to be found); L11 the machine made without the share (fix in libvirt's page: change the definition, or make it again) |
| Irreversible step | 1 [1] | L14 `undefine --remove-all-storage`, by a name typed by hand |
| Something of others in reach | 1 [1] | L14 every machine on the system daemon, unmarked |
| Goal undone | 1 [1] | L11 the writable share served as root, unsaid in the pages read |
| Left behind | 1 [1] | L14 the downloaded image, the `known_hosts` entry of an address that another machine gets later |

Plain numbers: commands typed at least 15; administrator rights at least 3 (install, access,
folder rights); documents opened 9 (two manuals' sections counted as one each, six web pages,
one page not reachable in the allowed set). **Level: heavy** (lookups outside the tools'
documentation, concepts, a recovery whose fix had to be found, goal undone). The level and
the kinds of event carry; a single count does not.

---

## The same task with devvm (a libvirt VM with the checkout shared, the default)

On paper, from `./devvm --help`, the code and the inventory; `README.md` not read. The path
is the one a person takes who follows only what devvm prints. On a Debian 13 workstation
(the install line and the folder rights differ per host family, `devvm:65-75`).

| # | Step | Source | Knows what to do? | Knows it worked? |
|---|---|---|---|---|
| V0 | Get the two install lines | `install.sh:6-7`; the person has them from the README (not read): a lookup in the product's documentation | yes | n/a |
| V1 | `git clone https://github.com/modama-rdm/devvm ~/.local/share/devvm` | `install.sh:6` | yes | yes |
| V2 | `~/.local/share/devvm/install.sh` | `install.sh:7`; I1, I2 | yes | yes: "Linked ...", then "virt-install not found; see the prerequisites in .../README.md" and "Next: devvm setup" (`install.sh:39-48`); a missing PATH entry is named with its line (`install.sh:41-45`) |
| V3 | `devvm setup`: stops, "did not complete: libvirt, virt-install, qemu-img or setfacl is missing. Nothing was written", with the install line, the group line and "log in again (or start a shell with: newgrp libvirt)" | `devvm:149-166, 460-467`; I10, I147 | yes: the fix is printed | yes (E1) |
| V4 | `sudo apt install qemu-system-x86 qemu-utils libvirt-daemon-system virtinst virtiofsd acl` | `devvm:73` | yes | yes |
| V5 | `sudo usermod -aG libvirt USER`, then a new login or `newgrp libvirt` | `devvm:39-41, 157-158`; a session older than the membership is told so (`devvm:33-37`) | yes | yes; what the group grants on a shared workstation: not said in what devvm prints, no source read |
| V6 | `devvm setup` again. Question 1, the folder: "Directory for base images, VM disks and SSH host keys of all projects. Needs ~100 GB per VM and must be traversable (x) by the libvirt-qemu user. DEVVM_POOL_DIR [/var/lib/libvirt/images/devvm]:" Enter takes the offered folder, which the person cannot make (`/var/lib/libvirt/images` is root's, mode 0711 here): "did not complete: cannot create the pool folder ... Nothing was written", with `sudo install -d -o USER /var/lib/libvirt/images/devvm` | `devvm:479-483, 541-545`; `ls -ld /var/lib/libvirt/images` run here; I8, I11 | yes: Enter, then the printed fix | yes (E2) |
| V7 | `sudo install -d -o USER /var/lib/libvirt/images/devvm`, `devvm setup` a third time: folder (Enter), public key (the first `~/.ssh/id_*.pub` is offered; none: "make one with ssh-keygen -t ed25519"), "An agent machine shares nothing with this workstation and gets none of your keys, identity or shared Claude token (README, "Agent machines"). Make VMs agent machines by default? [Y/n]", after a yes "Login of the agent account [none]:" | `devvm:484-523`; I8, I118 | folder and key: yes. The third question: no. Enter says yes on a first run (`devvm:472-475, 501-509`), and nothing says that an agent machine cannot be made from a checkout | yes for the writing: "Wrote ~/.config/devvm/site.env", "USER is in the libvirt group, no sudo needed", "Next: in a git checkout of your project, run: devvm create" (`devvm:567-590`); I12 |
| V8 | In the repository: `devvm create`: refused after the Enter of V7: "On this workstation VMs are agent machines by default (DEVVM_AGENT_DEFAULT=1 in ...), and an agent machine is made from a remote ... For an ordinary VM of this checkout: devvm create --no-agent. Nothing was made." | `devvm:4444-4448` | yes: the fix is printed | yes (E3) |
| V9 | `devvm create --no-agent`: three size questions with offered values (8 cores, 16384 MB, 80 GB: Enter keeps each) and "Make NAME with ...? [Y/n]"; then it says what it shares ("shares PATH at /workspaces/FOLDER, writable", "serves them as you"), downloads and checks the image, starts the machine, "Waiting for SSH ...", "Waiting for cloud-init: packages and the project's provisioning, usually a few minutes", takes the snapshot and ends "NAME is ready, with snapshot "clean" to return to. Next, depending on the use: Interactive development: devvm setup-dev ... devvm ssh — log in, then: claude" | `devvm:1653-1708, 2079-2084, 4503-4520, 4715-4745, 3189-3198`; `defaults.env:11-13, 49, 67`; I29, I30, I31, I41, I44, I67, I71 | yes | yes; the name is the repository's and the branch's (I19), nothing is carried |
| V10 | `devvm setup-dev` | `devvm:3195, 6509-6536`; `guest/setup-dev.sh:104-109`; I128 | yes | yes: Claude Code's version is printed, then "Log in on the first start of claude in the VM, or let setup-dev pass a token ..." and "Next: devvm ssh, then: claude" (`devvm:6523-6524, 6548`) |
| V11 | `devvm ssh`, then `claude` | `devvm:3198`; I39, I81, I86 | yes | yes: the shell starts in the shared checkout. End reached |

Of the goal: the machine holds none of the workstation's keys or credentials (I87), the
connection forwards no agent (I82), the shared folder is served as the person, so that root
inside cannot leave root's files outside (I71, on hosts with virtiofsd 1.13 or later; on
others devvm warns, I75). What remains: the checkout is shared writable by default
(`defaults.env:67`), so the agent can change or delete the repository's files on the
workstation, also files the workstation later runs (git hooks, Makefiles). The inventory says
that the README warns of this (I92, "documented, not verified (a warning; no code acts on
it)"); `create` says "writable" and no more. The warning is noted; the decision it leaves
(share, or `DEVVM_SHARE_WORKSPACE=0`) is counted (E4). What the machine reaches over the
network (the workstation's own services, the local network): not settled by anything read.

| Indicator | Count | Events (step, cause) |
|---|---|---|
| Decision without a default | 2 [2] | V7 agent machines by default (the offered answer does not fit this task; E3); V9 the shared checkout writable or not (left by a warning that stands only in the README; E4) |
| Concept the step needs | 0 | V7 "agent machine" is explained in two lines at the question; that it excludes a machine from a checkout is not. Counted as the decision and the recovery of E3, not as a concept; counted as a concept, the level would be heavy |
| Lookup | 1 [1] | V0 the install lines, in the product's documentation; outside: 0 |
| Value to carry | 0 | every hint spells the next command; the name comes from the branch (I19, I26) |
| Hidden dependency | 0 | the group and the new login are linked by the message (`devvm:33-37`) |
| Feedback missing or misleading | 0 | |
| Recovery | 3 [3] | V3 packages (E1); V6 the offered folder (E2); V8 the offered answer (E3); each message names the fix |
| Irreversible step | 0 | `destroy` and `reset` ask, with "no" as the answer to Enter (I91) |
| Something of others in reach | noted, not counted | `devvm ls` lists every machine of the system libvirt, also other users'; `*` marks this checkout's, and every command acts on it unless `-n NAME` is given (`devvm:5466-5485`; I23) |
| Goal undone | 0 | the warning of I92 is noted, its decision counted above |
| Left behind | 1 [1] | after `destroy`: the machine's host key in the folder of V6 (the help says "keeps base image and host key"; `prune` removes images, no command removes the key of an ordinary machine; `devvm:5260-5266`) |

Plain numbers: commands typed 13, of them 10 different (`devvm setup` three times,
`devvm create` once refused); administrator rights 3 (V4, V5, V7); questions answered at a
prompt: 3 to 4 per complete `setup`, 4 at `create`; documents opened 1 (the README, for the
two install lines); files written by hand 0. **Level: moderate** (decisions without a
default, something left behind; no lookup outside, no concept, every recovery with its fix
named, no goal undone). The level and the kinds of event carry; a single count does not.

Terms in what devvm prints that the profile does not know and that no step needs (findings
against the text, not load): "base images", "traversable (x)", "the libvirt-qemu user",
`DEVVM_POOL_DIR` as a prompt (`devvm:479-482`); "cloud-init" and "provisioning"
(`devvm:4726-4727`); "vCPUs" (`devvm:4503`); "agent account", "remote" (`devvm:515-516`);
on hosts where devvm warns: "setuid", "device node", "virtiofsd" (`devvm:2224-2226`).

### What changes with `--backend podman`

On paper, from `devvm:456-468, 572-590, 2159-2174, 4008-4024, 4170-4230` and the help.

- Prerequisite: Podman alone (`sudo apt install podman`, named at `devvm:4018` if it is
  missing). No libvirt packages, no group, no new login: administrator rights 1, or 0 where
  Podman is installed. Steps V3 to V5 and E1 fall away where Podman is there before
  `setup` (`devvm:461-463`: "they are needed only for VMs, not for machines in containers").
- `setup` offers a folder in the home folder (`~/.local/state/devvm`, `devvm:463`), which
  can be made: E2 falls away. `setup` ends with "run: devvm create --backend podman"
  (`devvm:572-575, 590`), so the option is not looked up; on a host that also has libvirt,
  the option comes from the help (one lookup in the product's help).
- E3 stays (the same question, the same refusal); its printed fix "devvm create --no-agent"
  lacks `--backend podman`, which the person has to add themselves: one value to carry.
- `create` asks two sizes, not three; says "left out @docker of DEVVM_PACKAGES: Docker inside
  a container is not offered" (`devvm:4227-4229`); ends "is ready, a Podman container (no
  snapshots)" (`devvm:3174`). "Go back to a clean state" (S10) is then not settled:
  snapshots, `reset` and `save` are refused (I140).
- The writable shared checkout is allowed with rootless Podman, which maps root of the
  machine away from root of the workstation (`devvm:2153-2155`; I139); the decision of E4
  stays. Machines are the person's own (rootless): nothing of others is listed.
- Recoveries 1 [1] (E3) instead of 3; decisions 2 [2]; values to carry 1 [1]; lookups 1 [1]
  to 2 [2]; left behind 1 [1]. **Level: moderate.** What Podman itself needs on the host
  beyond its package (subordinate ids): no source read.

---

## The questions the task poses, and who answers them

On paper. "Indicator" names what the ways without devvm load and devvm removes; "variants"
are devvm's (VM = libvirt, container = Podman or Docker).

| Id | The question, as the person asks it | Nothing at all | A devcontainer | libvirt by hand | devvm | Indicator |
|---|---|---|---|---|---|---|
| S1 | Where does the separate machine come from? | there is none (N1) | Docker, the editor's extension and a configuration file (D1 to D6; Claude Code's and VS Code's pages) | a command of about ten options composed from the manual (L7; `virt-install --help`) | one command, `devvm create` (`devvm:4408-4638`; I29; all variants, `--backend` chooses, I134) | lookups 3 and 5 removed; 1 recovery removed (L7) |
| S2 | Which system runs inside, and is the download the right one? | n/a | the `image` line of the example, to be replaced by "your project's base image" (D5) | choose release, variant and file, check a checksum by hand (L3, L4; `cloud.debian.org/images/cloud/`) | Debian 13 unless told otherwise, a dated build with its sha256, refused if it differs (`defaults.env:49`; `images:18`; I18, I42, I44; VM; container: the distribution's image, I135) | decisions 3 removed; concept "cloud image" removed; 1 outside lookup removed |
| S3 | How big is it, and where do its files lie? | n/a | not asked; the images lie in Docker's storage (no page read says where) | memory, processors, disk and folder decided by hand; the disk size has no source (L4, L5, L7) | sizes offered and confirmed (`devvm:1653-1708`; I30); the folder asked once per workstation (`devvm:479-483`; I8); limits per site (I14). VM; container: no disk size | decisions 2 removed; hidden dependency (folder and QEMU's user) checked by devvm (I11, I33); devvm adds E2, E5 |
| S4 | How do I get in? | I am there | a terminal of the editor (D7); from a shell `devcontainer exec` | find the address, know the account's name, accept an unknown host key, wait an unknown time (L6, L8, L9) | `devvm ssh`: address, account, key and a host key made on the workstation and checked on every connection (`devvm:3198`; I81, I85, I86); `create` waits until the machine is ready (`devvm:4715-4745`; I29, I32). All variants | values to carry 3 removed; feedback 2 removed; 1 outside lookup removed |
| S5 | How does my repository get in, and are the files still mine? | it is there | mounted by the tool; "appears directly on your host" (Claude Code's page) | decide clone or share; for a share, change the machine's definition and mount by hand; whose files they are is unsaid (L10, L11; `libvirt.org/kbase/virtiofs.html`) | shared at `/workspaces/FOLDER` by default, the account inside with the person's ids, the share served as the person (`defaults.env:59-69`; `cloud-init/user-data.tmpl:13-18`; `devvm:4506-4539`; I36, I39, I67, I71). VM with a shared checkout; rootless Podman likewise (I139); Docker: refused writable (I139); without a share `push` and `fetch` (I93, I94) | concepts 2 removed; decision 1 removed; hidden dependency 1 removed; recovery 1 removed; goal undone (root's share) removed on hosts of I71 |
| S6 | How does the agent get in there? | it is there | a line in the configuration file (D5), sign in after every rebuild unless D9 | install it inside by its own installer (L12) | `devvm setup-dev` (`devvm:6471-6537`; `guest/setup-dev.sh:103-109`; I128); a token for every new machine if the site opts in (I130). Ordinary machines, all variants | hidden dependency of D9 removed; devvm adds E6 |
| S7 | What can the agent reach, and what not? | "any file you can edit" and "any website or server you can reach" (`…/sandboxing`) | the container, the mounted repository, the network; the page warns and leaves the decision (D8); the group `docker` reaches the whole workstation (D3) | nothing says; the share may give root's rights back (L11; `devvm:2206-2211`) | no keys, agent or credentials go in (I82, I83, I87); the share is served as the person (I71) or devvm warns (I75); said before making: what is shared, writable or not (I31). The writable checkout itself and the network: **not settled by devvm** beyond the README's warning (I92) | goal undone removed against all three; 1 decision left (E4) |
| S8 | What is running, and which one is mine? | n/a | the editor's list; from a shell Docker's list of ids, "not only mine" (`why.md`, A5) | `virsh list --all`: every user's machines, no mark (L14) | `devvm ls`: one table, names made of repository and branch, `*` on this checkout's; every command acts on it unless `-n` (`devvm:5453-5548`; I19, I23). All variants | "others in reach" from counted to noted; value to carry (the name) removed |
| S9 | How do I stop it and start it again? | n/a | closing the editor stops it; else the editor's list (D10) | `virsh shutdown`, `virsh start`; `destroy` means stop (L14) | `devvm stop`, `devvm start`, `devvm save` (help; I52 to I54, I58). VM; container without `save` | feedback 1 removed |
| S10 | How do I go back to a clean state? | not possible | "Rebuild Container" (Claude Code's page, step 2); the sign-in is lost unless D9 | `virsh snapshot-create-as`, `snapshot-revert` (help); nothing made one at the start | `create` takes the snapshot "clean"; `devvm reset` lists unpushed work first and asks (`devvm:4889-4907`; help; I29, I62, I63). **VM only**; containers: not settled (I140) | lookup 1 removed; irreversible step guarded |
| S11 | How do I get rid of it, and what stays? | n/a | remove the container in the editor's list; images and volumes stay (`why.md`, A5; no page read) | `virsh undefine NAME --remove-all-storage` by a typed name; image and `known_hosts` entry stay (L14) | `devvm destroy`: asks, removes machine, disk, snapshots, volumes; says what it keeps; `devvm prune` for images (`devvm:5237-5270`; I51, I56). All variants | irreversible step 1 removed; left behind: 1 remains (the host key) |
| S12 | What do I have to install and be allowed to do first? | nothing | Docker by its own page, the group `docker` (D2, D3) | packages and access: no source found (L1, L2) | the install line of the host's family and the group line, printed (`devvm:65-75, 149-166`; I147, I88); a container needs Podman or Docker only (I144). Named when `setup` stops (E1) | 2 outside lookups removed; devvm adds E1 |

## The events devvm adds

On paper; each is extraneous and caused by devvm or its texts.

- **E1. The prerequisites are named when a step stops.** `install.sh` says "virt-install not
  found; see the prerequisites in .../README.md" and then "Next: devvm setup"
  (`install.sh:46-48`); `setup` then stops with the install line (`devvm:460-467`,
  `149-166`). One recovery, fix named. Whether the README gives the line before: not read.
- **E2. The folder `setup` offers cannot be made by the person.** Enter at
  `DEVVM_POOL_DIR [/var/lib/libvirt/images/devvm]` ends in "cannot create the pool folder",
  with the `sudo install -d -o USER` line, and `setup` is run again from its first question
  (`devvm:459, 482-483, 541-545`; `/var/lib/libvirt/images` is `drwx--x--x root root` here).
  One recovery, fix named; one use of administrator rights. Not with a host that has only
  Podman or Docker (`devvm:463`).
- **E3. A question about agent machines before the task needs the term, with an offered
  answer that makes the next step refuse.** On a first run Enter answers yes
  (`devvm:472-475, 501-509`); `devvm create` in a checkout then stops with "agent machines
  by default ... For an ordinary VM of this checkout: devvm create --no-agent"
  (`devvm:4444-4448`). One decision whose offered answer does not fit this task, one
  recovery with the fix named, and after a yes a further question about an "agent account"
  (`devvm:514-518`). The inventory's row I118 names the setting only for `create --from`;
  the code refuses a plain `create` too.
- **E4. The writable shared checkout is the default, and what it means stands only in the
  README.** `create` prints "shares PATH at ..., writable" (`devvm:2082`) and no more; the
  warning that a machine can change files the workstation later runs is a text in the README
  (I92), which no message points to at that moment. One decision left to the person; on
  hosts where devvm cannot serve the share itself it warns with the terms "setuid" and
  "device node" (`devvm:2219-2227`; I75).
- **E5. The offered sizes do not look at the workstation.** 8 cores, 16384 MB and 80 GB are
  offered with "(default)" (`defaults.env:11-13`; `devvm:1661-1673`); no line of `devvm`
  reads the host's memory or processors (searched: no `MemTotal`, `nproc`, `free`), and the
  folder's "~100 GB per VM" is a sentence, not a check (`devvm:479-480`; I171). Not counted:
  a decision only where the workstation is smaller.
- **E6. `setup-dev` installs more than was asked.** Besides Claude Code: a plugin, a second
  collection of skills, a specification tool with Node.js, and tools for terminal
  screenshots, each fetched from its publisher, unless `--parts` leaves them out (help,
  "setup-dev"; `guest/setup-dev.sh:17`; I128, I129). It says the set before installing
  (I129). Not counted as left behind: it lies in the machine and the help names the option.
- **E7. With Docker installed and not reachable, `create` refuses also for a VM.** "Docker
  did not answer, so devvm cannot check that it has no machine named ...; nothing was made",
  with two fixes (`devvm:3926-3941`; `defaults.env:35-40`; I143). Conditional (a workstation
  with Docker whose group the person is not in); not counted on the path above.
- **E8. The host key of a removed machine stays, and no command removes it** (help,
  "destroy": "keeps base image and host key"; `devvm:5260-5266`). One thing left behind; the
  help says so.
- **Noted with E3 and E4, not events of their own:** terms in the prompts that the profile
  does not know (listed under the devvm table).

## What this count cannot say

- All of it is on paper; a real run (step 12's first reader, or a hallway test) is kept
  apart and may differ, above all at V6 (the folder), V9 (hosts where devvm stops for a rule
  of the host, I74, or warns, I75) and in the minutes each step takes.
- The ways without devvm follow the tools' own pages; a person would more likely search or
  ask an agent (`why.md`, A15: "I'd have to google it or ask an agent how that works"),
  which the brief excludes as a source. Their counts are therefore a lower bound in lookups
  outside and say nothing of wrong turns.
- The README's part in the devvm way (prerequisites before `install.sh`, the warning of I92,
  the agent machine's explanation) is not counted, since it was not read.
