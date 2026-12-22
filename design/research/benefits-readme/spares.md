# What devvm spares: one task with and without it (on paper)

Step 7 of the benefits run (brief `briefs/07-walker.md`, rules `briefs/00-rules-for-all.md`).
**Everything here is on paper**: nothing was created, started or installed; no step was run.
The counting follows the load indicators of the kaizen plugin
(`/home/dev/skills/.worktrees/run-v2/plugins/kaizen/references/load-indicators.md`). Not
reviewed by a person.

**Caveats the reference asks for.** The counts are a lower bound: the walker is an agent that
takes the short path and knows the field from training, so lookups and missing concepts are
under-counted, and the pretence of not knowing (libvirt, cloud-init, virtiofs, devcontainer.json)
is weak. Single counts differ by up to a factor of three between two testers of the same way;
the soft level and the kinds of event carry, a single number does not. Where a step's source
could not be found in a reachable document, it says so.

## Before counting

- **Profile** (not on record; assumed by the session): developer or research software engineer
  on a Linux x86_64 workstation with `sudo`, an SSH key and the project's checkout; knows shell,
  git, `ssh`, `docker run`, `docker compose up`, `apt`; has never made a VM from the command
  line, used libvirt/`virsh`/`virt-install`, written cloud-init data, picked or verified a cloud
  image, shared a folder into a VM, or taken a snapshot from the command line. Unknown terms:
  libvirt, KVM, cloud image, cloud-init, virtiofs, storage pool, qcow2, libvirt's NAT network,
  devcontainer.json.
- **Task and end**: a shell in a fresh machine holding the project's checkout, where `sudo`,
  system packages and Docker work; put it back to fresh once; remove it. End: "I am logged in to
  a new machine, my project's files are there, `sudo docker run hello-world` works in it, and I
  know how to put it back and how to get rid of it."
- **Goal**: what is done in there (as root, with Docker, by an agent) does not damage the
  workstation and cannot use the workstation's credentials. A step that reaches the end and
  gives this up counts as "goal undone".
- **Prepared, not counted**: the workstation's OS (taken as Debian 13 where a package line is
  needed), the person's `sudo` right, the SSH key, the git checkout. Docker on the host is **not**
  assumed: ways A and B count its installation, C and devvm do not need it.
- **Host assumptions for variants**: the default libvirt layout seen on this machine
  (`ls -ld /var/lib/libvirt/images` printed `drwx--x--x 3 root root`); AppArmor with af_unix
  mediation absent (no `/sys/kernel/security/apparmor/features/network_v9/` here), present on
  e.g. Ubuntu 26.04 (devvm's own comment, `devvm:2334-2337`).

Sources read in this run: `./devvm --help`; the code `devvm`, `install.sh`, `defaults.env`,
`images`, `cloud-init/user-data.tmpl` of the worktree (f9c3479 + 19e6d44); `man virt-install`,
`man virsh`, `man qemu-img`; `devcontainer --help`, `devcontainer up --help` (CLI 0.93.0);
web pages fetched: docs.docker.com/engine/install/debian/, docs.docker.com/engine/install/linux-postinstall/,
libvirt.org/kbase/virtiofs.html, libvirt.org/formatdomain.html (section "Filesystems"),
containers.dev/features, containers.dev/implementors/json_reference/, containers.dev/supporting.
Not read: devvm's README (the brief excludes it), any distribution's or cloud-init's site, the
GitHub READMEs of devcontainer features or of the devcontainer CLI, `githooks(5)`.

Notation in the step lists: **Q1** = will they know what to do? **Q2** = will they know it
worked? Events: `DEC` decision without a default, `CON` concept the step needs, `LKP` lookup
(where), `VAL` value to carry, `HID` hidden dependency, `FB` feedback missing or misleading,
`REC` recovery (fix named / fix found), `IRR` irreversible, `OTH` something of others in reach,
`GOAL` goal undone, `LEFT` left behind. `x` = extraneous (caused by the way or its texts),
`i` = intrinsic.

## Way A: directly on the workstation (Docker's own documentation)

| Step | Action | Source | Q1 | Q2 | Events |
|---|---|---|---|---|---|
| A1 | Install Docker Engine: set up Docker's apt repository and install `docker-ce` and the plugins (page's block: 7 commands, then 1 install command; 12 commands with `sudo` on the page in all) | docs.docker.com/engine/install/debian/ | yes, after finding the page | yes: the page ends with `sudo docker run hello-world` | `LKP` i (product's docs) |
| A2 | Use Docker without `sudo`: `sudo groupadd docker`, `sudo usermod -aG docker $USER`, log in again | docs.docker.com/engine/install/linux-postinstall/ | yes | yes (`docker run hello-world`) | `GOAL` x: the page warns "The `docker` group grants root-level privileges to the user"; the warning leaves `DEC` x (group, rootless mode via docs.docker.com/engine/security/rootless/, or `sudo` each time) |
| A3 | "Log in to a new machine": there is none; the shell is the workstation's own | no source offers one | no | - | end reached only in name |
| A4 | Give the agent / root work `sudo` on the workstation | the task | yes | yes | `GOAL` x: root and the person's own user reach `~/.ssh`, tokens, every file; nothing the person read says so in these terms |
| A5 | Put it back to a fresh state | no Docker page offers it; would need a file-system snapshot or a reinstall | no | no | `LKP` x (outside: OS or file-system documentation) |
| A6 | Remove what was made: `docker image rm hello-world` / the "Uninstall" section | `docker --help`; docs.docker.com/engine/install/debian/ ("Uninstall") | yes | yes | - |
| all | On a shared workstation, `docker ps -a` lists every user's containers on the one daemon | `docker --help` | - | - | `OTH` x (noted) |

## Way B: a devcontainer with the `devcontainer` CLI

| Step | Action | Source | Q1 | Q2 | Events |
|---|---|---|---|---|---|
| B1 | Docker on the host as A1, A2 (the CLI drives the host's Docker: `up --help`, `--docker-path`) | as A1, A2 | yes | yes | `LKP` i; `GOAL` x with warning, `DEC` x (as A2) |
| B2 | Install the CLI | containers.dev/supporting gives no command, points to the `devcontainers/cli` repository on GitHub (npm) | no | - | `LKP` x (outside: GitHub README) |
| B3 | Write `.devcontainer/devcontainer.json`: an `image` with a non-root user that has `sudo`, the feature `ghcr.io/devcontainers/features/docker-in-docker:4` | containers.dev/implementors/json_reference/, containers.dev/features | no: which image has such a user, and what the feature needs, is not on these pages | no | `CON` x (devcontainer.json, feature); `DEC` x (image); `LKP` x (outside: the image's and the feature's READMEs) |
| B4 | Docker inside: Docker-in-Docker needs `privileged` ("Required for things like Docker-in-Docker, but has security implications particularly when running directly on Linux"), or docker-outside-of-docker (the host's daemon; containers.dev says nothing about its risk) | json_reference, features | partly | - | `DEC` x (which of the two); `GOAL` x (privileged: warned; outside-of-docker: not warned on containers.dev) |
| B5 | `devcontainer up --workspace-folder .` | `devcontainer up --help` | yes | yes (JSON outcome) | - |
| B6 | `devcontainer exec --workspace-folder . bash`; then `sudo docker run hello-world` | `devcontainer --help` | yes | yes | the "machine" is a container on the workstation's kernel: end reached in part |
| B7 | The checkout is bind-mounted writable, with `.git` | `up --help` (`--mount-workspace-git-root`, default true) | - | - | `GOAL` x (not warned: `.git/hooks` written in the container run on the workstation at the next commit; git's behaviour per `githooks(5)`, not read in this run) |
| B8 | Back to fresh: `devcontainer up --remove-existing-container` | `up --help` | yes, after reading all options | partly: the workspace and Docker's volumes are not reset, nothing says so | `FB` x |
| B9 | Remove: the CLI has no stop or remove command (`--help`, containers.dev/supporting); find the container by its label and `docker rm -f`, `docker image rm` the built image | `docker --help`; the label's name only via `docker inspect` | no | yes | `LKP` x (another product's help); `VAL` x (container id or label); `LEFT` x (the image the CLI built, and volumes: no devcontainer command lists or removes them); `OTH` x (noted: one daemon for all users) |

## Way C: a VM by hand with libvirt's tools

| Step | Action | Source | Q1 | Q2 | Events |
|---|---|---|---|---|---|
| C0 | Find out that libvirt, `virt-install` and `virsh` are the tools, and which packages bring them | no reachable source names the package line; libvirt.org is not a distribution's manual | no | - | `LKP` x (outside: a search, distribution wiki); `CON` x (libvirt/KVM) |
| C1 | Install the packages, join the group that may manage `qemu:///system`, log in again | outside (distribution) | no | no | `LKP` x (outside); `CON` x (system vs session libvirt) |
| C2 | Pick a distribution's cloud image (which file: generic, genericcloud, nocloud; qcow2; amd64) and verify its checksum | outside (the distribution's image site) | no | no | `CON` x (cloud image); `DEC` x (variant); `LKP` x (outside) |
| C3 | Put it where QEMU's user can read it | not in the man pages; fails at `virt-install` as "Permission denied" (devvm's own comment on it: `devvm:81-89`, `devvm:4492-4497`) | no | no | `HID` x; `REC` x (fix found outside) |
| C4 | `qemu-img create -f qcow2 -F qcow2 -b BASE DISK SIZE` | `man qemu-img` ("create") | partly | yes | `CON` x (qcow2, backing file); `DEC` x (size); `VAL` x (paths) |
| C5 | Write cloud-init user-data: a user with the host's uid, `sudo`, the `docker` group, the SSH key, Docker's packages | `man virt-install` names `--cloud-init user-data=`, nothing of the format; `clouduser-ssh-key` points to openstack.org for the user name | no | no | `CON` x (cloud-init); `LKP` x (outside: cloud-init's documentation); `DEC` x (user, groups) |
| C6 | `virt-install --name --memory --vcpus --osinfo --import --disk --network network=default --cloud-init --filesystem ...,driver.type=virtiofs --memorybacking source.type=memfd,access.mode=shared --graphics none --noautoconsole` | `man virt-install` (`--osinfo list`; `--filesystem` names no virtiofs, links libvirt.org/formatdomain.html#filesystems); libvirt.org/kbase/virtiofs.html (memory backing) | no | no | `CON` x (virtiofs); `DEC` x (memory, vCPUs); `LKP` (product's docs: libvirt.org) |
| C6a | With `--graphics none` and no video device the Debian guest resets after GRUB: the VM "runs" and never gets an address | devvm's own comment `devvm:4610` (not in any page the person reads) | - | no | `FB` x; `REC` x (fix found outside) |
| C6b | Network `default` not active (after a reboot) | `man virsh` (`net-start`, `net-autostart`) | after the error | yes | `REC` x (fix in product's man page) |
| C6c | `qemu:///system` lists every user's VMs; names can collide | `man virsh` (`list`) | - | - | `OTH` x |
| C7 | `virsh domifaddr NAME` | `man virsh` | partly | empty until the lease | `VAL` x (address, user name) |
| C8 | `ssh USER@IP`: an unknown host key to accept, with nothing to check it against; then wait for cloud-init, which nothing reports | `ssh`; `cloud-init status` only outside | partly | no | `DEC` x (accept the key); `FB` x |
| C9 | In the guest: `sudo mount -t virtiofs TAG PATH`, and a lasting mount | kbase/virtiofs.html; the lasting one outside (fstab) | partly | partly | `LKP` x (outside); `HID` x (guest uid must equal host uid for the files to be the person's) |
| C9a | The share runs in mode passthrough, "accessed with the permissions of the user inside the guest" (formatdomain); root in the guest acts as root on the share | formatdomain.html, Filesystems | - | - | `GOAL` x (not warned in these terms: setuid programs and `.git/hooks` reach the workstation) |
| C10 | Docker in the guest as in A1, user in group `docker` | docs.docker.com | yes | yes | `LKP` i |
| C11 | `virsh snapshot-create-as NAME clean` | `man virsh` | yes | - | kbase/virtiofs.html: snapshots with memory "may not be supported" with virtiofs; virt-install's cloud-init ISO is deleted while the guest keeps it in its CD drive (devvm's comment `devvm:4747-4749`): `REC` x (fix found outside); kbase: reverting "is not recommended" as shared files are not captured: `DEC` x |
| C12 | `virsh snapshot-revert NAME clean` | `man virsh` ("destructive action") | yes | partly: the guest clock resumes at the snapshot's time (devvm's comment `devvm:5116-5118`) | `FB` x |
| C13 | `virsh destroy NAME`, `virsh undefine NAME --snapshots-metadata --remove-all-storage`; then delete by hand the overlay if outside a libvirt pool ("Only volumes managed by libvirt in storage pools can be removed this way"), the base image, the user-data, the `known_hosts` line | `man virsh` (`undefine`) | partly | no list of what is left | `IRR` i (removal asked); `LEFT` x (`known_hosts` line, user-data file) |

## With devvm (default: libvirt VM, checkout shared)

Sources: `./devvm --help` (text in `devvm:1462-1572`) and the code.

| Step | Action | Source | Q1 | Q2 | Events |
|---|---|---|---|---|---|
| D1 | `git clone https://github.com/modama-rdm/devvm ~/.local/share/devvm`, `~/.local/share/devvm/install.sh` | `install.sh:6-7` (or the README) | after finding them | yes: "Linked ...", PATH hint, "virt-install not found; see the prerequisites in .../README.md", "Next: devvm setup" (`install.sh:39-48`) | `LKP` (product's docs) |
| D2 | `devvm setup`: stops, names what is missing and the line `sudo apt install qemu-system-x86 qemu-utils libvirt-daemon-system virtinst virtiofsd acl`, then `sudo usermod -aG libvirt USER` and log in again | `devvm:455-466`, `devvm:149-169`, `devvm:65-75` | yes | yes ("did not complete ... Nothing was written") | `REC` x (fix named): **devvm event E1** |
| D3 | Run the two named commands, log in again | output of D2 | yes | partly (nothing until the next run) | - |
| D4 | `devvm setup` again. Pool `[/var/lib/libvirt/images/devvm]` with a two-line explanation; the default fails: `/var/lib/libvirt/images` is root's, so `mkdir` as the user fails and setup names `sudo install -d -o USER POOL` | `devvm:459`, `devvm:479-483`, `devvm:539-545` | yes | yes | `REC` x (fix named): **devvm event E2** |
| D5 | `sudo install -d -o USER /var/lib/libvirt/images/devvm`; `devvm setup` a third time: pool, key (the first `~/.ssh/id_*.pub` is offered, `devvm:484-487`), "Make VMs agent machines by default? [Y/n]" with Enter = yes on a first run, after a two-line explanation of "agent machine" | `devvm:475`, `devvm:501-512` | partly: "agent machine" is devvm's own term, explained in one sentence | yes: "Wrote ...", "in the libvirt group", "Next: ... devvm create" (`devvm:576-593`) | `DEC` (with default) leads to E3 |
| D6 | `devvm create` in the checkout: refused, since Enter at D5 made VMs agent machines: "For an ordinary VM of this checkout: devvm create --no-agent. Nothing was made." | `devvm:4444-4448` | yes | yes | `REC` x (fix named): **devvm event E3** (cause: the default of D5) |
| D7 | `devvm create --no-agent`: size with origins (8 cores, 16384 MB, 80 GB, defaults), Enter keeps each, "Make ... ? [Y/n]"; "shares /path/to/checkout at /workspaces/NAME, writable"; download with sha256 check; "Waiting for SSH ...", "Waiting for cloud-init ...", Docker's version, snapshot "clean", "is ready, with snapshot "clean" to return to." and the next commands | `devvm:1653-1708`, `devvm:2079-2085`, `devvm:1304-1331`, `devvm:4715-4744`, `devvm:4889-4907`, `devvm:3170-3214`; `defaults.env:11-13` | yes | yes | terms in the text not needed: cloud-init, setup-dev, Claude Code, `snapshot dev` (findings against the text, not load) |
| D7a | variant: AppArmor with af_unix mediation (e.g. Ubuntu 26.04): create stops and names two `sudo` lines that write a rule into `/etc/apparmor.d/abstractions/libvirt-qemu.d/` | `devvm:2375-2404` | yes | yes | `REC` x (fix named); `LEFT` x (the rule file: no devvm command lists or removes it): **devvm event E4** |
| D7b | variant: a virtiofsd without `--translate-uid` (older than 1.13, e.g. Ubuntu 24.04's 1.10): libvirt runs it as root and create warns that root in the VM can leave a setuid program in the checkout | `devvm:2239-2266`, `devvm:2219-2227` | - | warned | `GOAL` x with warning, `DEC` x (`DEVVM_SHARE_WORKSPACE=0` or go on) |
| D7c | The checkout is shared writable, `.git` included (and a worktree's common git folder, `devvm:1997-2003`); devvm prints "writable" but nothing about `.git/hooks`, which a program in the VM can write and git then runs on the workstation | `devvm:1991-1995`, `devvm:2082`; help `devvm:1483-1484`; `defaults.env:63-67` | - | no | `GOAL` x (not warned; git's behaviour per `githooks(5)`, not read in this run): **devvm event E5** |
| D8 | `devvm ssh`: login in `/workspaces/NAME`, as `dev` with the host's uid, passwordless `sudo`, in group `docker`; agent, X11 and local commands refused; host key pinned | `devvm:1794-1805`, `devvm:1420-1421`, `cloud-init/user-data.tmpl:14-21`, `defaults.env:58-61` | yes | yes (prompt in the workspace) | - |
| D9 | `sudo docker run hello-world` | `defaults.env:52-56` (`@docker`) | yes | yes | - |
| D10 | `devvm reset`: lists unpushed work in the VM's home folder and asks only then; "Reverted ... to snapshot clean"; sets the clock | `devvm:5035-5118` | yes | yes (the shared checkout is not reverted; the help does not say so) | - |
| D11 | `devvm destroy`: "Remove VM ... with disk ... and all snapshots? [y/N]"; "Destroyed ...: the disk and N snapshot(s) are removed" | `devvm:5237-5270`; help `devvm:1534` ("keeps base image and host key") | yes | yes | base image: `devvm prune` removes it (help); host key `POOL/NAME.hostkey` (`devvm:1415`) stays and no command of an ordinary VM removes it: `LEFT` x: **devvm event E6** |
| all | `devvm ls` lists every machine on the host and marks the checkout's with `*`; every command acts on the checkout's VM unless `-n` | help `devvm:1466-1469`, `devvm:1478-1479` | - | - | `OTH` noted, not counted (the tool marks the person's own) |

### Events devvm itself adds

| Id | Event | Step | Cause | Source |
|---|---|---|---|---|
| E1 | Prerequisites named only when missing: setup stops on the first run | D2 | libvirt's packages and group are named by `setup`, not before; `install.sh` points to the README | `devvm:455-466`, `install.sh:46-47` |
| E1b | variant: with Docker or Podman installed, the first `setup` does **not** stop: it says libvirt is "needed only for VMs, not for machines in containers", puts the pool in `~/.local/state/devvm`, and ends "Next: ... devvm create --backend docker"; the person who follows it gets a container (no snapshot, no reset), and a later VM needs QEMU to traverse the home folder (`chmod o+x` named at create) | D2 | the container route is taken because a container tool answers | `devvm:458-462`, `devvm:367-375`, `devvm:571-576`, `devvm:81-99` |
| E2 | The offered pool cannot be made by the user | D4 | default `/var/lib/libvirt/images/devvm` under a root-owned folder | `devvm:459`, `devvm:539-545` |
| E3 | Enter at "Make VMs agent machines by default? [Y/n]" makes the next `devvm create` in the checkout refuse | D5, D6 | default yes on a first run | `devvm:475`, `devvm:503`, `devvm:4444-4448` |
| E4 | variant: AppArmor rule to write with `sudo`, left behind | D7a | devvm serves the shares itself; libvirt names no socket for it | `devvm:2375-2404` |
| E5 | The shared checkout includes `.git`, writable from the VM, without a word | D7c | `DEVVM_SHARE_WORKSPACE=1` default | `defaults.env:63-67`, `devvm:1991-2003` |
| E6 | Host key kept after destroy, no command removes it | D11 | kept on purpose ("a VM re-created under this name keeps its identity") | `devvm:5262-5264`, help `devvm:1534` |

## Indicator table (on paper; extraneous in brackets)

| Indicator | A: workstation | B: devcontainer | C: libvirt by hand | devvm (default) |
|---|---|---|---|---|
| Steps | 6 | 9 | 13 (+3 sub-steps) | 11 (+3 variants) |
| Decision without a default | 1 [1] | 3 [3] | 8 [8] | 0 [0] (variant D7b: 1 [1]) |
| Concept the step needs | 0 [0] | 1 [1] | 6 [6] | 0 [0] |
| Lookup | 2 [1] (product's docs 1, outside 1) | 4 [3] (product's 1 i, another product's help 1, outside 2) | 7 [5] (product's 1, docs.docker.com 1 i, outside 5) | 1 [0] (product's docs) |
| Value to carry | 0 | 1 [1] | 2 [2] | 0 |
| Hidden dependency | 0 | 0 | 2 [2] | 0 |
| Feedback missing or misleading | 0 | 1 [1] | 3 [3] | 0 |
| Recovery | 0 | 0 | 4 [4] (fix found outside 3, named in man page 1) | 3 [3] (all with the fix named; variant D7a: +1) |
| Irreversible step | 0 | 0 | 1 [0] (the removal asked for) | 0 (destroy asks; removal asked for) |
| Something of others in reach | 1 [1] | 1 [1] | 1 [1] | 0 (noted: `ls` marks the own machine) |
| Goal undone | 2 [2] (1 warned) | 3 [3] (1 warned, 2 not) | 1 [1] (not warned) | 1 [1] (not warned; variant D7b: +1 warned) |
| Left behind | 0 | 1 [1] | 1 [1] | 1 [1] (variant D7a: +1) |
| End reached | only in name (no machine, no fresh state) | in part (a container on the workstation's kernel) | yes | yes |

Events and causes:

- **A**: A2 `GOAL`+`DEC` (cause: the `docker` group, warned); A4 `GOAL` (cause: no isolation at
  all); A5 `LKP` outside (cause: no fresh state exists); `OTH` (cause: one Docker daemon).
  Causes: 3.
- **B**: B1 as A2 (cause: Docker on the host); B2 `LKP` (cause: the CLI's install is not on
  containers.dev); B3 `CON`, `DEC`, `LKP` (cause: an image with `sudo` and the feature's needs
  are not on containers.dev); B4 `DEC`, `GOAL` (cause: Docker in a container needs privileged or
  the host's socket); B7 `GOAL` (cause: the checkout with `.git` bind-mounted); B8 `FB` (cause:
  rebuild does not reset workspace and volumes); B9 `LKP`, `VAL`, `LEFT`, `OTH` (cause: the CLI
  has no remove command). Causes: 7.
- **C**: C0/C1 `LKP`×2, `CON`×2 (cause: no package line in libvirt's own docs); C2 `CON`, `DEC`,
  `LKP` (cause: image selection is outside the tools); C3 `HID`, `REC` (cause: QEMU's user and
  the image's folder); C4 `CON`, `DEC`, `VAL`; C5 `CON`, `LKP`, `DEC` (cause: cloud-init's
  format is outside); C6 `CON`, `DEC`; C6a `FB`, `REC` (cause: no video device); C6b `REC`
  (cause: inactive network); C6c `OTH` (cause: system libvirt); C7 `VAL`; C8 `DEC`, `FB` (cause:
  no pinned host key, no report of cloud-init); C9 `LKP`, `HID` (cause: mount and uid mapping by
  hand); C9a `GOAL` (cause: passthrough share, `.git` included); C11 `REC`, `DEC` (cause:
  virtiofs and the cloud-init CD drive); C12 `FB` (cause: clock); C13 `LEFT`. Causes: about 15.
- **devvm**: D2 `REC` (E1); D4 `REC` (E2); D6 `REC` (E3); D7c `GOAL` (E5); D11 `LEFT` (E6).
  Causes: 5 (plus E1b, E4, D7b in variants).

Plain numbers (on paper, estimates from the steps above):

| | A | B | C | devvm |
|---|---|---|---|---|
| Commands typed | about 13 | about 21 (A's 13 + 8) | about 32 (host about 20, guest about 12) | 14 (`git clone`, `install.sh`, `setup` ×3, `apt install`, `usermod`, `install -d`, `create` ×2, `ssh`, `sudo docker run`, `reset`, `destroy`) |
| Uses of administrator rights | about 12 | about 12 | host 3 or more, guest about 13 | 3 on the host (+1 variant D7a: 2), 1 in the VM |
| Documents opened | 2 + 1 outside | 2 + 3 containers.dev + 2 outside + `docker --help` | about 10 (3 man pages, 2 libvirt.org, docs.docker.com, 4 outside) | 1 (`install.sh` header or README) + the help; the rest is in the output |

**Soft level, by the reference's rule** (extraneous events only; the rule rests on one person's
remark and eight counted runs; the level and the kinds of event carry, not a single count; to be
replaced by the person's own rating when given):

| Way | Level | Why, by the rule |
|---|---|---|
| A | heavy | lookup outside (A5), goal undone (A2, A4) |
| B | heavy | lookups outside (B2, B3), a concept (B3), goal undone (B1, B4, B7) |
| C | heavy | lookups outside, concepts, recoveries whose fix had to be found, goal undone |
| devvm | heavy, by one event: E5 (goal undone, not warned) | without E5: moderate (E6 left behind); all three recoveries have their fix named, none needs a lookup outside or a concept |

## What the task asks, and how each way meets it

Each question as the person would ask it. "On paper" throughout. The indicator is the one the
question carries where it is not settled.

| Id | Question | A: workstation | B: devcontainer | C: libvirt by hand | devvm: how settled, source, variants | Indicator |
|---|---|---|---|---|---|---|
| S1 | What do I need to install first, and how do I know I have it all? | Docker's install page (docs.docker.com/engine/install/debian/) | Docker as A, plus the CLI (GitHub, outside) | not on libvirt.org or in the man pages: outside | `setup` names the missing programs and the group and the apt line, for Debian, Ubuntu (22.04 without virtiofsd) and Rocky (`devvm:116-169`, `devvm:65-75`); only when missing (E1); with Docker installed, setup takes the container route instead (E1b) | REC (named) |
| S2 | Which system runs in there, where does it come from, and is the download the real one? | the workstation's own | an `image` the person picks (containers.dev, json_reference); no default | a cloud image picked and checked by hand, outside | `debian:13` pinned to a dated build with its sha256 (`defaults.env:49`, `images:18-23`); the download is refused on a checksum mismatch (`devvm:1325-1330`); other short names and URLs with `--image` | settled |
| S3 | How big is it, and can it take my workstation down? | no limit | Docker's defaults, not on containers.dev | `--memory`, `--vcpus`, disk size chosen without a default | 8 cores, 16384 MB, 80 GB shown with their origin, Enter keeps each, confirmed (`devvm:1653-1708`, `defaults.env:11-13`); site limits `DEVVM_MAX_*` (`defaults.env:17-19`) | settled (DEC with default) |
| S4 | How do I log in, and as whom? | already logged in | `devcontainer exec --workspace-folder . bash` (`--help`) | `virsh domifaddr` then `ssh` with a user from cloud-init or openstack.org (outside) | `devvm ssh`, user `dev`, starts in the workspace (`devvm:1794-1805`, `defaults.env:58-61`) | settled |
| S5 | How do I know I am in the right machine and not talking to something else? | n/a | the container is found by a label from the folder path (`up --help`, `--id-label`) | an unknown host key accepted on trust (C8) | one machine per checkout, named after the branch (help `devvm:1464-1468`); host key made on the host and pinned (`devvm:1420-1421`, `devvm:1781-1785`); `status` shows workspace and snapshots (`devvm:5124-5160`) | settled |
| S6 | Can I use `sudo` and run Docker in there? | `sudo` is the workstation's; Docker via A1/A2 | needs an image with `sudo` and a Docker feature (outside READMEs; privileged) | by cloud-init and Docker's docs, by hand | passwordless `sudo`, group `docker`, Docker installed and checked by `wait` (`cloud-init/user-data.tmpl:14-19`, `defaults.env:52-56`, `devvm:4733-4737`); Debian, Ubuntu, Rocky (`devvm:1354-1362`) | settled |
| S7 | How do my project's files get in, and who owns them there? | they are where they are | bind mount of the git root; uid of the remote user updated (`up --help`, `--update-remote-user-uid-default on`) | virtiofs by hand (kbase), guest uid must equal host uid (HID) | shared at `/workspaces/NAME`; the VM user has the host's uid and gid (`devvm:1991-1995`, `cloud-init/user-data.tmpl:7-16`, `defaults.env:58-67`); `DEVVM_SHARE_WORKSPACE=0` with `push`/`fetch` instead | settled |
| S8 | Can what runs in there change files on my workstation as root? | yes: it is the workstation | with privileged or the host's socket, yes (json_reference warns for privileged) | passthrough: "permissions of the user inside the guest" (formatdomain) | devvm serves the share as the user where virtiofsd ≥ 1.13 maps ids (`devvm:2239-2266`); else it warns (`devvm:2219-2227`, variant D7b) | settled for ≥ 1.13; warned below |
| S9 | Can what runs in there plant something that later runs on my workstation with my rights? | yes | yes (`.git` in the bind mount) | yes if the checkout is shared | **not settled**: `.git` is shared writable (`devvm:1991-2003`), nothing is said (E5); `DEVVM_SHARE_WORKSPACE=0` avoids it (help `devvm:1483-1484`) | GOAL |
| S10 | Can it use my SSH keys, git login or other credentials? | yes | not settled on containers.dev (the CLI's forwarding not read) | not unless the person forwards an agent | agent, X11 and local commands refused on every connection (`devvm:1420`, `devvm:1838-1888`); `-A` only with `DEVVM_SSH_FORWARD_AGENT=1` in site.env and a warning; no key or token placed in the VM (`cloud-init/user-data.tmpl:2-5`) | settled |
| S11 | What on my network and workstation can it reach? | everything | Docker's network | libvirt's NAT network (`man virt-install`, `--network`) | libvirt's `default` network, started if needed (`defaults.env:43`, `devvm:3224-3241`); what the VM reaches on the LAN and the host's own ports is **not settled** in the code or help | not settled |
| S12 | How do I get back to the fresh state? | not possible from these sources | `up --remove-existing-container`; workspace and volumes stay | `virsh snapshot-create-as`/`snapshot-revert`; with virtiofs "not recommended" (kbase) | snapshot "clean" taken by create, `devvm reset` asks only when unpushed work would be lost, restarts the shares, sets the clock (`devvm:4889-4907`, `devvm:5035-5118`); the shared checkout is not reverted and the help does not say so | settled (VM); FB for the shared checkout, not counted |
| S13 | Did it finish setting itself up, or is it still installing? | n/a | the JSON outcome of `up` | nothing reports cloud-init (outside) | `create` waits for SSH and cloud-init, shows Docker's version, fails with the log's last 30 lines (`devvm:4715-4744`) | settled |
| S14 | How do I get rid of it, and what is left afterwards? | nothing to remove | no CLI command; `docker rm`, image and volumes left | `virsh undefine ... --remove-all-storage`, files outside a pool by hand | `devvm destroy` removes VM, disk, snapshots and says so (`devvm:5237-5270`); base image by `devvm prune` (help); host key stays (E6) | LEFT |
| S15 | Could I hit someone else's machine on a shared workstation? | one Docker daemon for all | same | `qemu:///system` lists all VMs | each command acts on the checkout's VM; `ls` marks it with `*` (help `devvm:1466-1479`) | settled (noted) |
| S16 | What do the setup questions mean, and does the answer matter now? | - | - | - | "agent machine" explained in two lines before a question whose default makes the next `create` refuse (E3, `devvm:501-512`, `devvm:4444-4448`); the pool's default fails for the user (E2) | REC (named) |

**Where devvm removes most** (from the table above): S1/S2/S6 together (prerequisites, image and
its check, `sudo` and Docker in the guest: C's outside lookups C0-C2, C5, C10), S5 (right machine:
pinned host key against C8's trust), S7 (files and ownership: C9's mount and uid by hand), S12
(fresh state: snapshot "clean" and `reset`, against C11/C12's recoveries and A's impossibility),
S13 (knowing it finished: C8's missing feedback). S10 (credentials) is settled by devvm and by
nothing in A or B's sources.

Worked 12:47 to 12:53 UTC (`date -u +%H:%M` at start and end).
