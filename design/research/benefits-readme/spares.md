# What devvm spares: one task with and without it (on paper)

Everything below is **on paper**: nothing was created, started or installed. The only things
run were help texts and manual pages of tools installed in this machine (`virt-install`
5.0.0, `virsh` 11.3.0, `podman` 5.4.2, `docker` 26.1.5, `devcontainer` 0.93.0,
`/usr/libexec/virtiofsd --version` 1.13.2), `./devvm --help`, `stat` of
`/var/lib/libvirt/images` and a look at `/sys/kernel/security/apparmor/features`. devvm was
read from its help and code at the branch `why-c` (`devvm`, `install.sh`, `defaults.env`,
`guest/`, `cloud-init/`, `container/`), not from `README.md` or `design/`.
Counted by `/home/dev/skills/.worktrees/run-v2/plugins/kaizen/references/load-indicators.md`.

**Web pages read** (each tool's own documentation only, fetched on 2026-12-18):
wiki.debian.org/KVM; cloud.debian.org/images/cloud/; docs.cloud-init.io/en/latest/tutorial/qemu.html;
libvirt.org/kbase/virtiofs.html; virt-manager.org; containers.dev, containers.dev/supporting,
containers.dev/implementors/json_reference/; code.claude.com/docs/en/setup,
code.claude.com/docs/en/devcontainer; docs.docker.com/engine/install/linux-postinstall/;
docs.podman.io podman-run (in part). containers.dev/guide/getting-started gave 404. Not
fetched: libvirt.org/drvqemu.html, docs.docker.com's Debian install page, the podman
installation page, the devcontainer CLI's README (on GitHub, outside the allowed pages).
virt-manager is not installed here, so its help could not be read.

## The task, the goal, the profile

- **Task:** from a Linux workstation (Debian 13) with a git checkout, reach: "I am logged in
  to a new machine, my repository is there, Claude Code starts in it; and I know how to see
  what is running, how to stop it and how to remove it again."
- **Goal:** what the agent does there cannot damage the workstation or other people's work
  on it, and it does not have the person's credentials (ssh keys, tokens, account logins).
- **Profile** (not on record; from the brief): researcher or research software engineer;
  knows git, a shell, ssh with a key, `apt` when told the line, VMs and containers as ideas,
  Claude Code from use; has Debian 13 with `sudo` and a repository; has never created a VM
  from the command line, written a libvirt definition, cloud-init file, Dockerfile or
  `devcontainer.json`, set up a network, shared folder or ssh login for a machine, or
  managed snapshots.
- **Prepared and not counted:** nothing. Packages are part of each way's steps.
- **Intrinsic to every way:** installing and logging in to Claude Code in the new machine
  (code.claude.com/docs/en/setup: `curl -fsSL https://claude.ai/install.sh | bash`, then
  `claude` and the browser prompt; from a machine without a browser, the login URL is copied
  to a browser and the code pasted back, code.claude.com/docs/en/devcontainer). The Claude
  login then lives in the machine, within the agent's reach, in every way: the task needs it.

Event marks below: **[x]** extraneous (the tool or text causes it), **[i]** intrinsic.
Q1 = will they know what to do? Q2 = will they know it worked?

## A. libvirt by hand from a shell

Before the first step the person has to find out that the pieces are libvirt, virt-install,
a distribution's cloud image and a cloud-init seed. No page of these tools says so to someone
starting from "a VM for my agent": the brief named them. Lookup, outside **[x]**; concept
"cloud image plus cloud-init seed" **[x]**.

| # | Step | Source | Q1 | Q2 | Events |
|---|---|---|---|---|---|
| A1 | `sudo apt install qemu-system libvirt-daemon-system`, plus virt-install and virtiofsd | wiki.debian.org/KVM gives the first line; the package names `virtinst` and `virtiofsd` are on no page read | no | yes (apt) | lookup docs [x]; lookup outside: package names [x]; sudo |
| A2 | `adduser <user> libvirt`, then a new login; use `qemu:///system` for every command | wiki.debian.org/KVM: "virsh run as a normal user ... connect[s] using qemu:///session"; the default network "is available only for the system domains" | no | no: nothing says the group needs a new login | concept: group needs a new login [x]; hidden dependency: session vs system and the default network [x]; value to carry: the URI [x]; sudo |
| A3 | `virsh --connect=qemu:///system net-start default` and `net-autostart default` | wiki.debian.org/KVM: "This network is not automatically started." | yes (from the same page) | yes | - |
| A4 | Download a Debian 13 cloud image, verify it, put it where QEMU's user can read it | cloud.debian.org/images/cloud/ (variants generic, genericcloud, nocloud); debian.org/CD/verify; where to put it: on no page read (devvm's code cites libvirt's drvqemu.html for it, devvm:81-104; not fetched here) | no: three variants, "nocloud ... useful for local VM instantiation" reads as the fit and has no cloud-init | no: a wrong place fails only at A7 with "Permission denied" | decision without a default: variant [x]; lookup docs: image page [x], verify guide [x]; hidden dependency: image folder vs QEMU's user [x]; recovery, fix had to be found [x]; value: image path [x] |
| A5 | `qemu-img create -f qcow2 -F qcow2 -b BASE DISK 80G` | `man qemu-img` (backing file) | no | partly | concept: overlay disk on a backing file, else the base image changes [x]; lookup man [x]; decision: disk size [x] |
| A6 | Write `user-data` (user, `ssh_authorized_keys`, `sudo`) and `meta-data` (`instance-id`) | docs.cloud-init.io tutorial (its example sets `password: password` and logs in by password; it shows no key); the users module on other pages of the same docs | no | no, until A9 | concept: cloud-config [x]; lookup docs [x]; decision: user name [i]; value: user name [i] |
| A7 | `virt-install --import --name N --memory M --vcpus C --osinfo debian13 --disk path=DISK --network network=default --cloud-init user-data=...,meta-data=... --filesystem ...,driver.type=virtiofs --memorybacking source.type=memfd,access.mode=shared --graphics none --noautoconsole` | `man virt-install` (`--cloud-init`, `--filesystem`, `--osinfo`); libvirt.org/kbase/virtiofs.html: "Don't forget the <memoryBacking> elements" | no | no: virt-install returns while cloud-init still runs; nothing says when the machine is ready | decisions: memory [x], cores [x]; lookup man: osinfo id [x]; lookup docs: virtiofs page [x]; concept: virtiofs and its mount tag [x]; hidden dependency: virtiofs needs shared memory [x]; feedback misleading: "done" before ready [x]; goal undone: on `qemu:///system` libvirt runs virtiofsd as root without mapping ids, so root in the VM can leave a setuid-root program in the shared checkout (devvm:2206-2212 says so; the virtiofs page read does not say which user runs virtiofsd) [x]; goal undone: the checkout's `.git` is shared writable, so the agent can change hooks or config that later run on the host; no text read says so [x]; value: VM name [i] |
| A8 | `virsh domifaddr N` (or `net-dhcp-leases default`) | `man virsh` | no | yes, once a lease exists | lookup man [x]; value: IP address [x] |
| A9 | `ssh USER@IP`; in the VM `sudo mount -t virtiofs TAG /path`, an fstab line to keep it | libvirt.org/kbase/virtiofs.html for the mount; fstab on no page read | no | partly | lookup outside: fstab [x]; hidden dependency: tag in A7 and here [x]; value: tag [x]; concept: the VM user's uid differs from the host user's, files in the share show another owner [x]; recovery, found outside (where the host uid is not 1000) [x] |
| A10 | In the VM: `sudo apt install git curl`, install Claude Code, `claude`, log in | code.claude.com/docs/en/setup | yes, with the page | yes (`claude --version`) | lookup docs [i] |
| A11 | Clean state: `virsh snapshot-create-as N clean`; back with `snapshot-revert` | `man virsh`; libvirt.org/kbase/virtiofs.html: snapshots do not hold the shared files, reverting "is not recommended" | no | no | lookup man [x]; hidden dependency: the cloud-init CD left in the running VM makes the snapshot unrevertable (devvm:4747-4749; on no page read) [x]; recovery, found outside [x] |
| A12 | See, stop, remove: `virsh list --all`, `virsh shutdown N`, `virsh undefine N --remove-all-storage` (`--snapshots-metadata` if snapshots exist) | `man virsh` | yes, with the man page | yes | something of others in reach: `qemu:///system` lists and acts on every user's VMs [x]; irreversible: `undefine --remove-all-storage` without a question, on any name [x]; left behind: the VM's entry in `~/.ssh/known_hosts` [x] |

Plain numbers: about 20 commands typed (and two files written); sudo 2 on the host; about 9
documents opened (wiki KVM, Debian image page, Debian verify, cloud-init tutorial and module
page, libvirt virtiofs page, `man virt-install`, `man virsh`, `man qemu-img`, Claude setup).
Terms in the texts that no step needs: SMBIOS serial and `qemu-system-x86_64` options in the
cloud-init tutorial; Xen and LXC on virt-manager.org.

## B. A development container (devcontainer CLI with Docker)

Before the first step: what a dev container is and that its file is
`.devcontainer/devcontainer.json` (containers.dev; the page shows no install command and no
steps); how to install the CLI (containers.dev/supporting names only the VS Code command
"Dev Containers: Install devcontainer CLI"; the npm package is named in the CLI's README on
GitHub, outside the allowed pages, and needs Node.js). Lookup docs [x], lookup outside [x],
concept "dev container, feature" [x], hidden dependency: the CLI needs Node.js [x].

| # | Step | Source | Q1 | Q2 | Events |
|---|---|---|---|---|---|
| B1 | Install Docker; `sudo usermod -aG docker $USER`, new login | docs.docker.com/engine/install/linux-postinstall: "The docker group grants root-level privileges to the user." Debian install page not fetched | no | partly | lookup docs: install [x], post-install [x]; decision the warning leaves: docker group or sudo for every command [x]; concept: group needs a new login [x]; sudo 2 |
| B2 | Write `.devcontainer/devcontainer.json` with `"image": "mcr.microsoft.com/devcontainers/base:ubuntu"` and the feature `ghcr.io/anthropics/devcontainer-features/claude-code:1.0` | code.claude.com/docs/en/devcontainer, step 1 | yes, with the page | no, until B3 | lookup docs [x]; decision: `remoteUser` must be non-root ("confirm remoteUser is set to a non-root account"), and the page does not say what the example image sets [x] |
| B3 | `devcontainer up --workspace-folder .` | `devcontainer up --help` | yes | yes (its JSON result) | decision left by a warning: "Claude can still modify any file in the bind-mounted workspace, which appears directly on your host" [x]; goal undone: rootful Docker, so root in the container is root of the host for the bind-mounted checkout; whether the example image gives its user sudo is on no page read (not verified) [x]; goal undone: `.git` writable from the container, hooks run on the host; the warning above speaks of files, not of code run on the host [x] |
| B4 | `devcontainer exec --workspace-folder . bash`, then `claude`, log in | `devcontainer exec --help`; code.claude.com/docs/en/devcontainer step 3 | yes | yes | - (login intrinsic) |
| B5 | See, stop, remove: the CLI has no such command (`devcontainer --help` lists up, set-up, build, run-user-commands, read-configuration, outdated, upgrade, features, templates, exec); so `docker ps`, `docker stop ID`, `docker rm ID`, `docker image prune` | `devcontainer --help`; Docker's own documentation of ps, stop, rm, prune (pages not fetched) | no | yes | lookup docs [x]; lookup outside: which container is this checkout's (the `devcontainer.local_folder` label, on no page read) [x]; concept: labels and filters [x]; value: container id [x]; something of others in reach: the host's Docker lists and removes every user's containers [x]; irreversible: `rm`, `prune` on what is not theirs [x]; left behind: the built image and feature layers [x] |

Clean state: none but a rebuild, `devcontainer up --remove-existing-container` (help).
Credentials: the CLI forwards none by itself in what its help shows; the editor extension's
forwarding of ssh agent and git credentials is documented on VS Code's pages, not read here.
Plain numbers: about 8 commands and one file; sudo 2; about 7 documents.

## C. A container by hand with Podman (Docker noted)

Before the first step: that a container is no machine (no login, no ssh, it stops when its
shell exits) **[x] concept**, and which flags of `podman run` matter (`man podman-run`, a long
page) **[x] lookup**.

| # | Step | Source | Q1 | Q2 | Events |
|---|---|---|---|---|---|
| C1 | `sudo apt install podman` | Podman's installation page not fetched; the Debian package name is on no page read | no | yes | lookup outside [x]; sudo |
| C2 | `podman run -it --name N --userns=keep-id -v "$PWD":/work -w /work docker.io/library/debian:13 bash` | `man podman-run` (`--userns=keep-id`: "Map user account to same UID within container") | no | partly | decision: image [x]; decision: name [i]; concept: user namespaces, keep-id [x]; hidden dependency: without keep-id the files the agent writes belong to a sub-uid on the host [x]; value: name [i] |
| C3 | Install curl, git and Claude Code in it | code.claude.com/docs/en/setup | no: with keep-id the shell is the person's uid, `apt` fails | no | hidden dependency: keep-id and root for apt [x]; recovery, fix found outside (`podman exec -u 0 N ...`) [x] |
| C4 | `claude`, log in | code.claude.com | yes | yes | - |
| C5 | Leave and come back: `exit` stops the container; `podman start -ai N` | `man podman-start` | no | no: the exit stops it without a word | lookup man [x]; feedback missing [x] |
| C6 | See, stop, remove: `podman ps -a`, `podman stop N`, `podman rm N`, `podman image prune` | `podman --help` and the man pages | yes | yes | left behind: the pulled image [x]; goal undone: `.git` writable, hooks run on the host; no text read says so [x] |

Rootless Podman lists and acts on the person's own containers only, and maps root in the
container to the person's uid. With Docker instead, `docker run` runs as root by default, the
docker group "grants root-level privileges", every user's containers are in reach, and root
in the container is root for the bind-mounted folder: add a decision, something of others in
reach and a goal undone. Clean state: none but making it again. Plain numbers: about 7
commands; sudo 1; 3 documents.

## D. libvirt through virt-manager

virt-manager.org: "a desktop user interface for managing virtual machines through libvirt";
`apt-get install virt-manager` (Debian). The page says nothing about a host reached by shell
only, and virt-manager is not installed here, so its own help could not be read: the steps
below name what is missing.

| # | Step | Source | Q1 | Q2 | Events |
|---|---|---|---|---|---|
| D1 | `sudo apt-get install virt-manager`, libvirt group, new login | virt-manager.org; wiki.debian.org/KVM | yes | partly | lookup docs: two pages [x]; concept: group needs a new login [x]; sudo 2 |
| D2 | Host reached by shell: run virt-manager on a desktop and connect to the host's libvirt over ssh, or forward X11 | on no page read | no | no | lookup outside [x]; concept: a remote libvirt connection or X11 forwarding [x] |
| D3 | New VM: import the cloud image (accounts locked, `man virt-install` on `--cloud-init`) or install from Debian's installer image | whether this virt-manager offers cloud-init in its wizard: not found in any page read | no | no, until the console | decision: cloud image or installer [x]; hidden dependency: a cloud image without a seed has no login [x]; lookup outside [x] |
| D4 | Add the shared folder (virtiofs) and shared memory | libvirt.org/kbase/virtiofs.html (the XML); where the wizard puts it: not found | no | no | concept: virtiofs [x]; hidden dependency: shared memory [x]; goal undone: virtiofsd as root (as A7) [x]; goal undone: `.git` writable (as A7) [x] |
| D5 | Console login, `mount -t virtiofs`, fstab, Claude Code | kbase virtiofs; code.claude.com | no | partly | lookup outside: fstab [x]; value: tag [x] |
| D6 | See, snapshot, stop, delete in the main window | the window itself (not verified) | yes | yes | something of others in reach: the system connection shows every user's VMs [x]; irreversible: delete with storage, on any VM in the list [x] |

Plain numbers: few commands, many clicks (not counted); sudo 2; 4 documents.

## E. Staying as it is: the agent on the workstation

No steps. It gives up every part of the goal: the agent runs as the person, with their ssh
keys, tokens and account logins in reach, and can change or delete anything the person can,
including other repositories and files of others they may write. Claude Code's own
permission prompts and sandboxing (code.claude.com) were not part of this count.

## devvm, default (a libvirt VM with the checkout shared)

Before the first step: that devvm exists, and its install line, which is in the header of
`install.sh:6-7` (`git clone https://github.com/modama-rdm/devvm ~/.local/share/devvm`,
then `~/.local/share/devvm/install.sh`). Lookup in the product's own text [x].

| # | Step | Source | Q1 | Q2 | Events |
|---|---|---|---|---|---|
| V1 | Clone and run `install.sh` | install.sh:6-7; it prints "Linked ...", a PATH hint (install.sh:41-45), "virt-install not found; see the prerequisites in .../README.md" (install.sh:46-47) and "Next: devvm setup" (install.sh:48) | yes | yes | - |
| V2 | `devvm setup` stops: prints `sudo apt install qemu-system-x86 qemu-utils libvirt-daemon-system virtinst virtiofsd acl`, then `sudo usermod -aG libvirt USER` and "log in again (or start a shell with: newgrp libvirt)" | devvm:65-75, 149-162, 462-467 | yes | yes | recovery, fix named [x] (the product's way of naming its prerequisites); sudo 2 |
| V3 | `devvm setup` again: pool `[/var/lib/libvirt/images/devvm]`, Enter; stops: "cannot create the pool folder ... sudo install -d -o USER POOL" | devvm:459, 479-481, 541-545; `/var/lib/libvirt/images` is root's, mode 711, on this machine | yes | yes | recovery, fix named [x] (event added by the product, P2); sudo 1 |
| V4 | `devvm setup` a third time: pool Enter; public key: offers `~/.ssh/id_*.pub`, Enter; "Make VMs agent machines by default? [Y/n]" after the line "An agent machine shares nothing with this workstation and gets none of your keys, identity or shared Claude token", Enter (yes); login of the agent account, Enter. Prints "Next: in a git checkout of your project, run: devvm create" | devvm:472-475, 488-525, 589-590 | yes | yes | hidden dependency: this answer makes the next step fail (P1) [x] |
| V5 | `devvm create` in the checkout: refused, "On this workstation VMs are agent machines by default ... For an ordinary VM of this checkout: devvm create --no-agent. Nothing was made." | devvm:4444-4448 | yes | yes | recovery, fix named [x] (P1) |
| V6 | `devvm create --no-agent`: shows size with origins (8 cores, 16384 MB, 80 GB, "default"), Enter keeps each, confirm `[Y/n]`; downloads the pinned image with its checksum, shares the checkout at `/workspaces/<folder>`, waits for cloud-init, takes snapshot "clean", prints the next steps | devvm:1653-1708, 4408-4672, 3170-3215; defaults.env:11-13, 67; images:18 | yes | yes ("is ready", next steps) | goal undone: the checkout and its `.git` are shared writable (defaults.env:63-67, devvm:1993-2003); the agent can change hooks or config that run on the host at the next git command there; neither help nor output says so (P3) [x] |
| V7 | `devvm setup-dev`: copies git name and email, installs Claude Code and, by default, more (kaizen plugin, Matt Pocock's skills, OpenSpec with Node.js, screenshot tools); "Log in on the first start of claude in the VM" | help; devvm:6471-6551; guest/setup-dev.sh:103-120 | yes | yes ("Next: devvm ssh, then: claude") | - (P5 noted, not counted) |
| V8 | `devvm ssh`, then `claude`, log in | help; devvm:1794, 1838-1890 (agent forwarding refused by default, defaults.env:23) | yes | yes | - (login intrinsic) |
| V9 | See: `devvm ls` (every machine, `*` marks this checkout's), `devvm status`; stop: `devvm stop`; clean state: `devvm reset`; remove: `devvm destroy` (asks), `devvm prune` | help; devvm:5453-5550, 5124, 5373, 5035, 5237-5270, 5557 | yes | yes ("Destroyed N: the disk and k snapshot(s) are removed") | left behind: the VM's host key in the pool, which destroy keeps and no command removes (help: "keeps base image and host key"; devvm:5260-5268) (P4) [x] |

Plain numbers: 9 commands of devvm (setup three times, create twice), plus clone and install;
sudo 3 on the host; documents opened: `install.sh`'s header and `devvm --help` (2).

Noted, not counted: `devvm ls` lists every libvirt VM and container on the host, and
`devvm -n NAME destroy` acts on any libvirt VM of that name after a question (devvm:1579-1585,
5246-5256); by default it acts on this checkout's machine only, which `ls` marks.

### devvm with `--backend podman`, shorter

`devvm setup` without libvirt and without Podman stops with libvirt's install line only
(devvm:462-467); that Podman is the other way the help says in `create`'s lines, pointing to
the README ("Machines in containers"): lookup in the product's documentation [x]. With
Podman installed (`sudo apt install podman`, the line devvm prints at devvm:4021 once
`--backend podman` is asked for), setup says "needed only for VMs, not for machines in
containers" (devvm:463-464), offers the pool `~/.local/state/devvm`, which works, asks the
same agent-machine question (P1: hidden dependency [x]) and ends with "Next: ... devvm create
--backend podman" (devvm:573-576, 589-590). `create --backend podman` is refused as V5
(recovery, fix named [x]), then with `--no-agent` asks cores and memory, builds its image
(container/Containerfile), runs rootless with `--userns=keep-id` and sshd on 127.0.0.1 only
(devvm:4241-4247), shares the checkout writable: root in the container is the person's uid,
so no setuid-root program, but `.git` is writable (P3: goal undone [x]). No snapshots: `reset`
is refused with "For resets, make a VM" (devvm:5037). `destroy` asks; `prune` removes devvm's
container images. Host key kept (P4: left behind [x]). Commands: 6 of devvm; sudo 1.

### Events devvm adds

| Id | Event | Kind | Source |
|---|---|---|---|
| P1 | `setup` proposes "agent machines by default" with Enter as yes on a first run, after a line that reads like this task's goal; then `create` in a checkout refuses and names `--no-agent` | hidden dependency, recovery (fix named): a default that makes a later step fail | devvm:472-475, 499-511; devvm:4444-4448 |
| P2 | The proposed pool `/var/lib/libvirt/images/devvm` cannot be made by the user; setup stops and names `sudo install -d -o USER POOL` | recovery (fix named): a default that fails | devvm:459, 541-545 |
| P3 | The checkout, `.git` included, is shared writable by default; nothing says that what the agent writes to hooks or git config runs on the host | goal undone: a default that undoes part of the goal | defaults.env:63-67; devvm:1993-2003; help "shares this checkout" |
| P4 | `destroy` keeps the VM's host key; no command removes it | left behind | help (destroy); devvm:5260-5268 |
| P5 | `setup-dev` installs by default more than Claude Code: plugins and tools from further sources (`--parts` leaves them out) | not counted; outside the task's ask, inside the VM only | help (setup-dev); guest/setup-dev.sh:112-120 |
| P6 | Prerequisites are learned from a stop of `setup` | recovery (fix named) | devvm:149-162 |
| (cond.) | On hosts whose AppArmor mediates unix sockets, `create` stops with two sudo lines for a rule (not on this Debian 13 machine: no `network_v9`); with a virtiofsd older than 1.13, a setuid warning instead of devvm's own virtiofsd (Debian 13 has 1.13.2) | recovery (fix named); warning | devvm:2375-2404; devvm:2255-2266, 2219-2226 |

## Indicator table per way (on paper)

Each cell: count of events, extraneous in brackets. Never summed: the indicators trade off and
nothing supports weights.

| Indicator | A libvirt by hand | B devcontainer | C Podman by hand | D virt-manager | E as it is | devvm default | devvm podman |
|---|---|---|---|---|---|---|---|
| Steps | 12 + finding out | 5 + finding out | 6 + finding out | 6 | 0 | 9 | 6 |
| Decision without a default | 5 (4) | 3 (3) | 2 (1) | 1 (1) | 0 | 0 | 0 |
| Concept the step needs | 6 (6) | 3 (3) | 2 (2) | 3 (3) | 0 | 0 | 0 |
| Lookup | 13 (12); outside 3 | 7 (7); outside 2 | 3 (3); outside 1 | 5 (5); outside 3 | 0 | 1 (1), product's text | 2 (2), product's help and README |
| Value to carry | 6 (4) | 1 (1) | 1 (0) | 1 (1) | 0 | 0 | 0 |
| Hidden dependency | 5 (5) | 1 (1) | 2 (2) | 2 (2) | 0 | 1 (1) P1 | 1 (1) P1 |
| Feedback missing or misleading | 1 (1) | 0 | 1 (1) | 0 | 0 | 0 | 0 |
| Recovery | 3 (3), fix found | 0 | 1 (1), fix found | 0 | 0 | 3 (3), fix named | 1 (1), fix named |
| Irreversible step | 1 (1) | 1 (1) | 0 | 1 (1) | 0 | 0 | 0 |
| Something of others in reach | 1 (1) | 1 (1) | 0 (Docker: 1) | 1 (1) | - | 0, noted | 0 |
| Goal undone | 2 (2) | 2 (2) | 1 (1) (Docker: 2) | 2 (2) | the whole goal | 1 (1) P3 | 1 (1) P3 |
| Left behind | 1 (1) | 1 (1) | 1 (1) | 0 | 0 | 1 (1) P4 | 1 (1) P4 |
| sudo on the host | 2 | 2 | 1 | 2 | 0 | 3 | 1 |
| Documents opened | ~9 | ~7 | 3 | 4 | 0 | 2 | 2-3 |
| **Soft scale** | heavy | heavy | heavy | heavy | gives up the goal | heavy (P3 only); moderate without it | heavy (P3 only); moderate without it |

The soft scale is the plugin's rule, from extraneous events only: heavy with a lookup outside
the product's own help and documentation, a concept the step needs, a recovery whose fix had
to be found, or a goal undone; moderate with a decision without a default, more than two
values to carry, a hidden dependency, something of others in reach or something left behind;
light otherwise. The rule rests on little (one person's remark and eight counted runs of one
task), and single counts differed by up to a factor of three between two testers of the same
way: **the level and the kinds of event carry; a single count does not.** These counts are a
lower bound, taken on paper by an agent that knows the field from training; the pretence of
the profile is weak. Without devvm every way is heavy for several causes at once (outside
lookups, concepts, recoveries to be found out, a goal undone); devvm is heavy for one cause,
P3, and moderate otherwise, with every recovery's fix named in its output. With
`DEVVM_SHARE_WORKSPACE=0` (commits by `devvm push` and `fetch`) P3 would not occur; that
variant was not walked here.

## The questions the task poses

| Id | Question, as the person would ask it | Without devvm (A / B / C / D) with source | devvm | Indicator |
|---|---|---|---|---|
| S1 | Which system runs in the machine, and where do I get it safely? | A: choose a variant on cloud.debian.org, verify by debian.org/CD/verify. B: the example image of code.claude.com/docs/en/devcontainer. C: choose an image (`man podman-run`). D: an installer or cloud image, wizard not verified | Default: `debian:13`, a dated build with its sha256 (defaults.env:49; images:18), checked before use; `devvm images` lists others. Both variants (container: `oci=` of the same line) | A, C, D: decision without a default, lookups; devvm: none |
| S2 | How big is it: cores, memory, disk? | A: `--memory`, `--vcpus`, qemu-img size, no default (`man virt-install`). B, C: unlimited unless set. D: wizard | Default 8 cores, 16 GB, 80 GB, shown with where each comes from, each changeable at the question; site limits (devvm:1653-1708, defaults.env:11-19). Container: cores and memory only | A: 3 decisions; devvm: none |
| S3 | How do I log in to it? | A: user-data with a key, IP by `virsh domifaddr`, ssh (cloud-init docs, `man virsh`). B: `devcontainer exec` (help). C: `podman start -ai` (man). D: console | `devvm ssh`: key from setup, host key made on the host and pinned (devvm:4581-4584, 1781-1906); both variants | A: concept, 2 values, lookups; devvm: none |
| S4 | How does my repository get in, and do my changes come back? | A, D: virtiofs, memory backing, mount tag, fstab, uid mismatch (kbase virtiofs). B: bind mount by default. C: `-v` with keep-id (man) | Shared at `/workspaces/<folder>` with the uid and gid of the host user, worktrees' git directory too (devvm:1989-2003, cloud-init/user-data.tmpl:7-21); or `push`/`fetch` with `DEVVM_SHARE_WORKSPACE=0`. Both variants | A: concepts, hidden dependencies, recovery; devvm: goal undone P3 |
| S5 | How does the agent get in and log in? | All: install from code.claude.com, log in in the machine | `devvm setup-dev` installs it (guest/setup-dev.sh:103-110); login at first start or a token file (devvm:6519-6535); both variants | intrinsic in all; devvm spares the install line |
| S6 | What of mine can the machine reach: my keys, tokens, files? | A: nothing forwarded unless the person's ssh config does; root virtiofsd risk unsaid. B: rootful Docker; warning on the bind-mounted workspace (code.claude.com). C: rootless, own uid. D: as A | Agent forwarding, X11 and local commands refused unless site.env allows (devvm:1838-1890, defaults.env:23); a `ForwardAgent` line in the user's config is refused; virtiofsd run as the user (devvm:2228-2266); Docker shares refused where ids are not mapped (devvm:2159-2212); only git name and email copied (devvm:3031-3037). Not settled: the writable `.git` (P3) | A, B, D: goal undone; devvm: goal undone P3 only |
| S7 | Can I break something on the workstation while setting it up? | A: pool location, network start, group; B: docker group gives root-level rights (docs.docker.com) | Checks before anything is made: packages, group, pool reachable by QEMU, pool owned by the user, AppArmor, limits; "Nothing was made." (devvm:149-162, 85-103, 2303-2346, 1632-1650) | A: recoveries found; devvm: recoveries named |
| S8 | Which one is mine among those running? | A, D: `virsh list --all` shows every user's VMs on the system connection. B: `docker ps`, label lookup. C: rootless, own only | `devvm ls`, `*` marks this checkout's; each checkout's machine is named after its branch (devvm:5453-5550, help); both variants | A, B, D: something of others in reach; devvm: noted only |
| S9 | Is it ready? | A: no signal after virt-install; `cloud-init status --wait` in the guest (cloud-init tutorial). B: the CLI's result. C: immediate | `create` waits for ssh and cloud-init and says "is ready" (devvm:4715-4746); both variants | A: feedback misleading; devvm: none |
| S10 | How do I go back to a clean state? | A: `virsh snapshot-create-as`, CD to eject first (not documented on pages read), shared files not included (kbase). B: rebuild. C, D: make again / wizard | Snapshot "clean" taken at create; `devvm reset` lists unpushed work and asks (devvm:4886-4900, 5035-5060). Container: not settled, `reset` refused (devvm:5037) | A: hidden dependency, recovery found; devvm (VM): none |
| S11 | How do I stop it, and start it again later? | A: `virsh shutdown`/`start`. B: `docker stop`. C: exit stops it silently; `podman start -ai` | `devvm stop`, `start`, `save` (help); both variants (no `save` for containers) | C: feedback missing; devvm: none |
| S12 | How do I remove it, and what stays behind? | A: `virsh undefine --remove-all-storage`, no question, any name; known_hosts. B: no CLI command; `docker rm`, `image prune`. C: `podman rm`, `image prune` | `devvm destroy` asks, removes disk, snapshots, shares, known-hosts file; `devvm prune` removes unused images (devvm:5237-5270, 5557-5590). Not settled: the host key (P4) | A, B: irreversible, others in reach, left behind; devvm: left behind P4 |
| S13 | What do I have to install, and with which rights? | A: package names from two pages and outside. B: Docker, Node.js, CLI. C: podman. D: virt-manager plus remote access | One line per host family, printed by devvm (devvm:65-75, 149-162); Podman's line at devvm:4021 | A, B: outside lookups; devvm: recovery, fix named (P6) |
| S14 | Will it still work after a reboot of the workstation? | A: network autostart (wiki KVM); fstab in the guest | `devvm start` boots the VM and starts its shares (help; devvm:5272-5340) | A: lookup; devvm: none |

## Where devvm removes most (for the hand-over)

S4 (the repository in the machine), S3 (log in), S10 (clean state), S1 with S2 (system and
size), S12 with S8 (find and remove one's own machine). Events devvm adds: P1, P2, P3, P4
(P5 noted; P6 is how it names its prerequisites).
