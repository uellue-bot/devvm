Derived by an agent (a sub-agent of the benefits run, Claude Opus 5.5) on 2026-12-22 from commit f9c3479 of modama-rdm/devvm main; valid for that commit; not a source. A later run checks it against the code before reusing it.

# What devvm spares its reader: one task, five ways (on paper)

Everything below is **on paper**: no machine or container was created, started, stopped or removed. Not reviewed by a person. Counted by `load-indicators.md` (/home/dev/skills/.worktrees/run-v4/plugins/kaizen/references/load-indicators.md). The counts are a lower bound: an agent takes the short path and knows the field from training, and its pretence of not knowing is weak.

## Before counting

- **Task.** From a Linux x86_64 workstation with the reader's checkout: get to a shell prompt inside an isolated machine, in the checkout, where `claude` starts, with the reader's git identity; the agent may run anything there (sudo, Docker, installs) without reaching the reader's files outside the checkout, their SSH keys and tokens, or others' containers and services on the host. Then, after a session, get the machine back to a clean state, and finally remove it.
- **Goal.** Isolation of the agent from the workstation and from others' work. A step that reaches the end but gives this up counts as "goal undone".
- **Profile** (the owner's words, unconfirmed in this run because the owner was away). A colleague who works with agents, "got uncomfortable after realizing what could happen", "not ready to become a containerization and virtualization expert"; must pass a hallway test "without needing to read up on virtualization on Linux". Knows a shell, git, their repository, and Claude Code on the workstation; can use `sudo` to install packages. Has an SSH key and the checkout. Has never set up libvirt or virt-manager, written cloud-init or a devcontainer.json, used Podman or Docker beyond `docker run` of someone else's image, or configured shared folders or SSH host keys.
- **Prepared and not counted.** On this host the `devcontainer` CLI 0.93.0, Podman 5.4.2, Docker 26.1.5, virt-install and virsh are already installed. The reader would have to install these; where a way needs that, the step is listed, but nothing installed here is counted as done.
- **Sources used.** Help and manual pages run here: `devcontainer --help`, `devcontainer up --help`, `man virt-install`, `man virsh`, `man podman-run`, `podman --help`, `docker run --help`, `./devvm --help`. Web pages, all fetched on 2026-12-22:
  - libvirt.org/kbase/virtiofs.html
  - containers.dev/implementors/json_reference/
  - containers.dev/features (only the first 100,000 of 247,000 characters were read)
  - code.visualstudio.com: docs/devcontainers/containers, docs/devcontainers/devcontainer-cli, remote/advancedcontainers/use-docker-kubernetes, remote/advancedcontainers/sharing-git-credentials
  - docs.docker.com/engine/security/rootless/ and docs.docker.com/engine/install/linux-postinstall/

  For devvm: its help, the inventory (/tmp/claude-20335/-opt-werkstatt-claude-home/eda6c222-d877-4050-b81e-884a4e04d069/scratchpad/run-v4/inventory.md, rows cited as "inv. X: item"), code lines of `devvm`, and only the limit-stating parts of `README.md` (Prerequisites, Installation, Shared folders 214-301 and 303-375, Machines in containers 740-800, Agent machines 816-860, Development with Claude Code 979-1062).
- **Not fetched, by the brief's rule.** No Claude Code documentation, so where a way needs Claude Code installed, its source is "outside: not looked up in this run". No GitHub pages, which rules out the READMEs of dev container features. No cloud-init documentation, distribution image pages, qemu-img or ssh manuals: none of these is on the brief's list. A step that needs one of them counts as "lookup outside", and the source is named as not read.
- **Intrinsic or extraneous.** Intrinsic: what the task asks whatever the tool, such as logging in to Claude in the machine, choosing a name, or installing Claude Code where no tool does it for the reader. Extraneous: what the way's tool or its text causes. Extraneous counts are shown in brackets.

---

## W1 Unprotected: Claude Code on the workstation, relying on its own safeguards

Claude Code's documentation was not fetched (brief). What the isolation goal would need is a boundary that the agent's processes cannot cross: a separate kernel or user namespace, a filesystem view that holds only the checkout, no access to `~/.ssh`, the SSH agent socket or token files, and no access to the host's Docker daemon or to sudo on the host. A process that Claude Code starts runs as the reader, with the reader's rights. Permission prompts and instructions decide *whether* a command runs; they do not limit what an approved command can reach. This way does not reach the goal.

| # | Step | Source | Knows what to do? | Knows it worked? |
|---|---|---|---|---|
| 1 | `cd` into the checkout, run `claude` | reader's own knowledge | yes | yes: the prompt is there (the task's end, reached in name only) |
| 2 | Let it run sudo, Docker and installs | the task | yes | no: nothing shows what an approved command touched outside the checkout |
| 3 | Back to a clean state: `git status`, `git clean`/`git checkout`; packages, containers and images the agent made stay on the host | git's own documentation (not among this run's sources) | no: nothing lists what the session changed outside the checkout | no |
| 4 | Remove: nothing to remove; what the agent installed stays | — | no | no |

Events:
- Goal undone, step 1 (extraneous): the agent runs as the reader, with their keys and files. Whether a text the reader is sent to warns about this was not looked up (Claude Code docs not fetched).
- Something of others in reach, step 2 (extraneous): sudo and the host's Docker daemon reach the whole host. This includes other people's containers and services. The Docker docs warn that "The `docker` group grants root-level privileges to the user" (linux-postinstall).
- Irreversible step, step 2 (extraneous): whatever an approved command does on the host has no undo.
- Lookup outside, step 3 (extraneous): there is no way back to a clean host; only git for the checkout, and git's documentation is outside this way.
- Left behind, step 3 (extraneous): packages, containers, images and files the agent made on the host; no command lists them.

---

## W2 A dev container (devcontainer.json, `devcontainer` CLI, Docker underneath)

| # | Step | Source | Knows what to do? | Knows it worked? |
|---|---|---|---|---|
| 0 | Find out what a dev container needs on Linux: Docker CE 18.06+ and Docker Compose 1.21+, the user in group `docker`; other CLIs "may work" but are "not officially supported" | code.visualstudio.com docs/devcontainers/containers | no: a lookup; Podman or rootless Docker is a choice without a default | — |
| 1 | Install Docker; `sudo usermod -aG docker $USER`, log in again | VS Code containers page; docs.docker.com linux-postinstall, which warns that the group "grants root-level privileges" | partly: the warning leaves a decision (rootless Docker, docs.docker.com/engine/security/rootless: `uidmap`, `/etc/subuid`, `dockerd-rootless-setuptool.sh install`), and the VS Code page does not say rootless works | yes: `docker info` |
| 2 | Install the CLI: `npm install -g @devcontainers/cli` (needs Node.js 14+, Python, C/C++ tools) | VS Code devcontainer-cli page | yes | yes |
| 3 | Write `.devcontainer/devcontainer.json`: `image`, `features`, `remoteUser`, `updateRemoteUserUID`, `postCreateCommand` | containers.dev json_reference | no: which image, which user, what a feature is | no: nothing checks the file before `up` |
| 4 | Docker Compose inside: the feature `ghcr.io/devcontainers/features/docker-in-docker:4`, with `"privileged": true` ("Required for things like Docker-in-Docker, but has security implications particularly when running directly on Linux"); or `docker-outside-of-docker`, which bind-mounts the host's Docker socket | containers.dev/features; json_reference; VS Code use-docker-kubernetes (gives no security warning) | no: two approaches, no default for this task | no |
| 5 | Claude Code in the container: no feature by the spec maintainers in the part of the list that was read; community features exist (`ghcr.io/stu-bell/devcontainer-features/claude-code:0`), or an installer in `postCreateCommand` | containers.dev/features; installer: outside, not looked up | no | no |
| 6 | Git identity: the VS Code extension copies `.gitconfig` and forwards the local SSH agent "automatically"; for the CLI alone, no source says either way | VS Code sharing-git-credentials | no, for the CLI | no |
| 7 | `devcontainer up --workspace-folder .` (the checkout is bind-mounted; `--mount-workspace-git-root` defaults to true; a linked worktree needs `--mount-git-worktree-common-dir`, which "requires the worktree to be created with relative paths") | `devcontainer up --help`; VS Code devcontainer-cli page | yes | partly: a JSON outcome line with the container id |
| 8 | Log in: `devcontainer exec --workspace-folder . bash`, then `claude` | `devcontainer --help`; VS Code CLI page | yes | yes: the task's end |
| 9 | Back to clean: `devcontainer up --remove-existing-container` (no reset; Docker-in-Docker's data volume: not stated) | `devcontainer up --help` | partly | no: nothing says what was dropped or kept |
| 10 | Remove: the CLI has no stop or remove command; `docker rm -f ID`, `docker image rm`, `docker volume rm` | `devcontainer --help` (no such command); VS Code CLI page "doesn't document a command"; `docker --help` | no: a lookup outside the CLI | no |

Events (extraneous in brackets; the same cause is named where it recurs):
- Decision without default: 4 [3]
  - step 0: Docker, rootless Docker or Podman [cause: the CLI supports only Docker officially]
  - step 3: image and user (intrinsic, the guest system)
  - step 4: Docker-in-Docker or Docker-outside-of-Docker [cause: the Compose need]
  - step 5: trust a community feature or write the install [cause: no maintained feature]
- Concept the step needs: 3 [3]
  - step 3: image, feature, remoteUser/containerUser
  - step 4: Docker-in-Docker against the host socket, and privileged mode
  - step 7: worktree common dir and relative paths
- Lookup: 4 [3]
  - step 0: VS Code docs (the product's own)
  - step 3: containers.dev (the product's own)
  - step 5: Claude installer, outside (intrinsic)
  - step 10: Docker's CLI, outside [cause: no remove command]
- Value to carry: 1 [1], step 7→10: the container id.
- Hidden dependency: 2 [2]
  - step 7: a linked worktree works only if it was created with `--relative-paths`
  - step 4: the docker-in-docker feature only works with privileged mode; whether the feature sets this itself was not verified (its README is on GitHub)
- Feedback missing or misleading: 2 [2]
  - step 3: no check of the file before `up`
  - step 9: nothing says what was kept
- Irreversible step: 1 [1], step 9: work inside the container but outside the bind mount is dropped without a question.
- Something of others in reach: 1 [1], steps 1/10: the `docker` group reaches every container on the host's daemon; `docker ps` and `docker rm` show and act on others' containers.
- Goal undone: 3 [3]
  - step 4, Docker-outside-of-Docker: the host socket is root on the host, and the VS Code page gives no warning
  - step 6, with the VS Code extension: the SSH agent is forwarded "automatically", presented as a convenience
  - step 7: the writable bind-mounted checkout lets the container plant git hooks and settings that run on the host at the next git command; no page read says so
  - Warned, so counted as a decision: Docker-in-Docker needs `privileged`, about which json_reference warns. `man podman-run` adds that privileged containers "can easily break out of confinement".
- Left behind: 2 [2]
  - step 9/10: images built for the container
  - Docker-in-Docker's volume
  - No CLI command lists or removes either.
- Plain numbers: about 8 commands typed; 2 uses of sudo (Docker install, group); 7 documents opened.
- Terms in the text the profile does not know and no step needs: "prebuild", "lockfile", "OCI auth hardening", "userEnvProbe".

---

## W3 libvirt by hand (`virt-install`, cloud image, cloud-init, `virsh`, ssh)

| # | Step | Source | Knows what to do? | Knows it worked? |
|---|---|---|---|---|
| 0 | Find out: KVM on the CPU; which packages; `qemu:///system` or `qemu:///session` | `man virt-install` ("CONNECTING TO LIBVIRT" names both URIs); packages and group: no source on the brief's list (outside) | no | no |
| 1 | Install packages, join the libvirt group, log in again | outside (distribution docs, not read) | no | partly: `virsh list` |
| 2 | Choose and download a cloud image, check its checksum | outside (distribution's image page, not read); `man virt-install` points to docs.openstack.org for default user names | no | no, unless the reader knows to check |
| 3 | Make the machine's disk on top of the image (a backing file), sized | outside (`qemu-img`, not read); `man virt-install --disk` only names `size=` | no | no |
| 4 | Write cloud-init user-data: a user with the reader's uid, the SSH key, sudo, Docker and Compose packages for that distribution | `man virt-install --cloud-init` (`user-data=`, `clouduser-ssh-key`); cloud-init's own format: outside, not read | no | no: errors show only after boot |
| 5 | `virt-install --import --name … --memory … --vcpus … --disk … --osinfo … --network network=default --cloud-init user-data=… --filesystem …,driver.type=virtiofs --memorybacking source.type=memfd,access.mode=shared --noautoconsole` | `man virt-install`; libvirt.org/kbase/virtiofs.html ("Don't forget the <memoryBacking> elements") | no: names, sizes and osinfo without a default | no: `--noautoconsole` returns at once; cloud-init's progress is invisible |
| 6 | Find the address: `virsh domifaddr NAME` | `man virsh` | yes, once found | yes |
| 7 | `ssh USER@IP`; answer the unknown-host-key question | outside (ssh manual, not read) | no: what the host-key question means | misleading: an alarm the reader cannot check |
| 8 | In the guest: `mount -t virtiofs TAG /path`; for every boot, an fstab line | libvirt kbase (mount); fstab: outside | partly | yes |
| 9 | Install Claude Code, set git identity | outside (not looked up) | no | yes |
| 10 | Snapshot "clean": `virsh snapshot-create-as NAME clean` | `man virsh`; kbase: "Shared files are not included in libvirt-managed snapshots", and memory snapshots "may not work with older virtiofsd versions" | partly | no: may fail with a share, fix not named |
| 11 | Back to clean: `virsh snapshot-revert NAME clean` | `man virsh` ("this is a destructive action") | yes | yes; nothing warns of unsaved work in the guest |
| 12 | Remove: `virsh destroy NAME`; `virsh undefine NAME --snapshots-metadata --remove-all-storage` | `man virsh` (removes "Only volumes managed by libvirt in storage pools", "backing stores … are kept") | no: which flags | no: a disk outside a pool and the generated cloud-init ISO stay without a word |

Events:
- Decision without default: 5 [4]
  - step 0: system or session [cause: libvirt's two connections]
  - step 2: image (intrinsic)
  - step 4: packages per distribution
  - step 5: name, size, osinfo, network
  - step 12: undefine flags
- Concept the step needs: 6 [6]
  - step 0: hypervisor connection
  - step 3: backing file
  - step 4: cloud-init/NoCloud
  - step 5: memory backing, mount tag
  - step 7: host key
  - step 8: virtiofs mount
- Lookup: 8 [7]
  - outside: step 1 (packages, group), step 2 (image), step 3 (qemu-img), step 4 (cloud-init format), step 7 (ssh), step 8 (fstab), step 9 (Claude, intrinsic)
  - libvirt's own: step 5, the kbase
- Value to carry: 2 [2]
  - name (steps 5→6/10/11/12)
  - IP (steps 6→7)
- Hidden dependency: 3 [3]
  - step 4 ↔ 8: the guest user's uid must equal the reader's, or the shared files change owner
  - step 5: virtiofs only works with shared memory backing
  - step 7: the reader's own `~/.ssh/config` decides whether the agent socket is forwarded. ssh's manual was not read, so this is unsourced.
- Feedback missing or misleading: 3 [3]
  - step 5: silent cloud-init
  - step 7: the host-key alarm
  - step 12: silent leftovers
- Recovery: 1 [1], step 10: a snapshot that fails with a share; the fix had to be found.
- Irreversible step: 1 [1], step 11: revert without a look at unsaved work (the manual warns "destructive").
- Something of others in reach: 1 [1], steps 0/12: on `qemu:///system`, `virsh list --all` shows and acts on every user's VMs, and nothing marks the reader's own.
- Goal undone: 2 [2]
  - steps 5/8: on `qemu:///system` the virtiofs daemon is libvirt's, run as root, so root in the guest can leave setuid-root files in the checkout. The libvirt kbase does not warn; only devvm's README says so. Unprivileged mapping is named only for session mode.
  - step 8: a writable checkout lets the guest plant git hooks that run on the host. No page read says so.
- Left behind: 2 [2], step 12:
  - a disk made outside a storage pool, and the base image
  - the cloud-init ISO that virt-install generates
- Plain numbers: about 12 commands typed (and 2 files written); 2 or more uses of sudo; 3 documents opened among the allowed ones, and 4 or more outside.
- Terms in the text the profile does not know and no step needs: NUMA, hugepages, macvtap, passt, nvram, TPM, checkpoints.

---

## W4 A Podman or Docker container by hand

| # | Step | Source | Knows what to do? | Knows it worked? |
|---|---|---|---|---|
| 0 | Find out: rootless Podman needs subordinate ids; Docker needs the `docker` group (root-level) | `man podman-run --userns` (keep-id uses "all the subuids and subgids"); docs.docker.com linux-postinstall | no | — |
| 1 | Choose an image; write a Containerfile that adds a user with sudo, git, Claude Code | `podman --help` (build); Containerfile syntax and Claude installer: outside, not read | no | no |
| 2 | `podman run -it --name NAME --userns=keep-id -v "$PWD":/work -w /work IMAGE bash` | `man podman-run` (`--userns`, `--volume`, `--name`) | no: keep-id, and the volume options | partly |
| 3 | Docker Compose inside: Docker with `--privileged` ("can easily break out of confinement", `man podman-run`); nested containers in rootless Podman: no source found quickly | `man podman-run --privileged`; `docker run --help` | no | no |
| 4 | Log in again later: `podman start NAME`, `podman exec -it NAME bash`, then `claude` | `podman --help` | yes | yes: the task's end (without Compose in rootless Podman) |
| 5 | Back to clean: no snapshot; `podman commit` before work, or `podman rm` and `run` again | `podman --help` (commit, rm) | no: a choice without a default | no |
| 6 | Remove: `podman rm NAME`, `podman image rm`, volumes | `podman --help` | partly | no: images stay unless named |

Events:
- Decision without default: 4 [3]
  - step 0: Podman or Docker
  - step 1: image (intrinsic)
  - step 3: privileged or no Compose
  - step 5: commit or re-run
- Concept the step needs: 3 [3]
  - step 0: user namespaces, subordinate ids
  - step 1: Containerfile
  - step 2: keep-id
- Lookup: 3 [2]
  - outside: step 1 (Containerfile syntax), step 1 (Claude, intrinsic), step 3 (nested containers)
- Value to carry: 1 [1], the container name (steps 2→4/6).
- Hidden dependency: 1 [1], step 2 ↔ step 1: without keep-id the files root writes belong to a subordinate id. With keep-id, the user in the Containerfile must match the reader's uid.
- Feedback missing or misleading: 1 [1], step 6: images and volumes stay without a word.
- Irreversible step: 1 [1], step 5: `rm` drops all work outside the mount without a question.
- Something of others in reach: 1 [1], with Docker: the daemon and every container on it.
- Goal undone: 1 [1]: the writable checkout and git hooks, as in W2/W3; nothing read says so. Docker's `--privileged` is warned about in `man podman-run`, so it counts as the decision in step 3. The shared kernel is not stated in any page read for this way.
- Left behind: 1 [1], step 6: images built.
- End reached only in part with rootless Podman: Docker Compose inside has no source found.
- Plain numbers: about 7 commands typed and a Containerfile; with Docker 2 sudo, with rootless Podman 1 or more (subuid entries if missing); 3 documents opened.

---

## devvm, default backend (libvirt)

| # | Step | Source | Knows what to do? | Knows it worked? |
|---|---|---|---|---|
| 0 | Find out: the prerequisites (KVM, the install line for the host family, the libvirt group) | README "Prerequisites"; devvm prints them in order when missing (inv. Q: Prerequisite hints in order) | yes: one line per family | yes |
| 1 | `sudo apt install qemu-system-x86 qemu-utils libvirt-daemon-system virtinst virtiofsd acl` (Rocky: the dnf line and the socket units) | README "Prerequisites" | yes | yes: devvm checks |
| 2 | `sudo usermod -aG libvirt $USER`, log in again | README "Prerequisites"; inv. Q | yes | yes: setup says "is in the libvirt group, no sudo needed" (`devvm` 583) |
| 3 | `git clone https://github.com/modama-rdm/devvm ~/.local/share/devvm`; `~/.local/share/devvm/install.sh`; on Debian/Ubuntu log in again for PATH | README "Installation"; inv. A: install.sh, Install hints | yes | yes: install.sh says when the folder is not on PATH |
| 4 | `devvm setup`: pool folder (default `/var/lib/libvirt/images/devvm`), public key (default offered), "Make VMs agent machines by default? [y/N]" (one line explains), agent account (only after y) | `devvm` 482-512; inv. B: devvm setup | yes, with defaults | see below: the default pool stops setup |
| 5 | `cd` checkout; `devvm create` (size question, Enter confirms; says what it shares; waits; snapshot "clean"; prints next steps) | help; inv. B: Size asked at create; E: devvm create, Says what it shares; `devvm` 3170-3200 | yes | yes |
| 6 | `devvm setup-dev` (git identity from the host, Claude Code, and by default also kaizen, Matt Pocock's skills, OpenSpec, screenshot tools) | help; inv. O: devvm setup-dev | yes, named in create's next steps | yes: "Next: devvm ssh, then: claude" (`devvm` 6538-6550) |
| 7 | `devvm ssh`; `claude` (log in to Claude once, stored in the VM) | help; README 1008-1010 | yes | yes: the task's end |
| 8 | Back to clean: `devvm reset` (lists unsaved work, asks); `snapshot dev` after setup-dev keeps Claude Code across resets | help; inv. F: reset, Unpushed-work check; O: Next-step hint | yes | yes |
| 9 | Remove: `devvm destroy` (asks); `devvm prune` later for base images | help; inv. E: destroy; D: prune | yes | yes; keeps the host key (help says so) |

Events:
- Recovery: 1 [1], step 4, **devvm-added**. The offered default pool `/var/lib/libvirt/images/devvm` lies in a root-owned folder, so `mkdir` as the user fails. Setup stops and names the fix, `sudo install -d -o USER POOL`, then `devvm setup` again (`devvm` 541-545; inv. B: Setup stops cleanly). A root-owned pool that already exists gets `sudo chown` (548-555). The fix is named, so this does not make the way heavy. The cause: a default that makes the next action fail.
- Left behind: 1 [1], step 9. An ordinary VM's SSH host key stays in the pool after `destroy`, and no command removes it. The help and inv. E (destroy) state this, so it is not hidden, but no command takes it away.
- Decision without default: 0. Every question offers a default that fits the task. Note, not counted: the agent-machine question (step 4). A reader "who works with agents" and wants isolation may well answer y. Then `create` from the checkout stops and names `--no-agent` (README 825-830; inv. M: Agent by default). That would be a **devvm-added** recovery with the fix named, caused by a term that matches the reader's own words but means something narrower ("shares nothing, gets none of your keys, identity or token").
- Goal: limits the README states (not hidden, so not counted as goal undone; each leaves a decision):
  - The writable shared checkout lets the VM change git hooks, `.devvm/` and project files that the host runs later (README 287-301). The README advises `DEVVM_SHARE_WORKSPACE=0` or reading the changes first. Count 1 decision (intrinsic to sharing a writable checkout, which W2-W4 share without a warning).
- Something of others in reach: noted, not counted. `devvm ls` lists every machine on the host and marks the checkout's own; commands act on the checkout's machine unless `-n` names another (inv. C: devvm ls, One machine per branch). Whether `-n` lets one user act on another's VM on `qemu:///system` was not checked. Whether the libvirt group gives root on the host was not looked up (not in the README sections read).
- Variants (each **devvm-added** or host-specific, with source):
  - Ubuntu 26.04 host: AppArmor stops create once and prints two `sudo` lines. This is a recovery with the fix named (inv. H: AppArmor rule named).
  - Ubuntu 22.04/24.04 host (virtiofsd older than 1.13): create, start and reset warn that root in the VM can leave setuid-root files in the shared checkout (README 362-375; inv. H: Fallback warning). The goal is partly given up, with a warning, so it counts as a decision: unshared checkout, or Podman.
  - Ubuntu 24.04 host: no live snapshot with a share. Create leaves no "clean" and says so; `snapshot` names stop/snapshot/start (README 29-31; inv. F: Live snapshot refused).
  - Rocky 10 host that also runs Docker: cloud-init fails at its packages until two `iptables` lines are added. This is a recovery; the fix is in README "Prerequisites", not printed by devvm (inv. Q: Docker forward policy, "documented, not verified").
  - Rocky with SELinux: the pool outside libvirt's folder gets `semanage`/`restorecon` lines printed (inv. Q: SELinux label hint).
- Plain numbers: 8 commands typed (`apt`, `usermod`, `git clone`, `install.sh`, `devvm setup`, `create`, `setup-dev`, `ssh`, plus `claude`), then `reset` and `destroy`; 2 uses of sudo, 3 with the pool fix; documents opened: 1 (README, Prerequisites at line 21 and Installation at line 62), then only what devvm prints.
- Terms in the text the profile does not know and no step needs: kaizen, Matt Pocock's skills, OpenSpec, hallway test (setup-dev's help and README 979-1007), enrolment, virtiofsd, osinfo.

## devvm `--backend podman` (briefly)

- Prerequisites: rootless Podman with `/etc/subuid` and `/etc/subgid` entries (README "Prerequisites"); no libvirt. Setup then offers the pool `~/.local/state/devvm`, which works as the default (`devvm` 459-463; inv. B: devvm setup).
- `devvm create --backend podman`: the checkout is shared with `--userns=keep-id` (README 755-761; inv. N: Rootless Podman maps ids). sshd listens on 127.0.0.1 only (inv. N).
- Docker inside is not offered. Create drops `@docker` from the packages and says "Docker inside a container is not offered" (`devvm` 4220-4228; inv. N: Refusals with advice). The reader's Compose need is not met, so the end is reached only in part. Recovery: make a VM instead (fix named).
- No snapshots, reset or save: back to clean means `destroy` and `create` again (README 780-783; inv. N).
- The README states that a container shares the host's kernel (README 849-853).
- Scale: moderate (the recovery's fix is named), but the task's end is not reached for Docker Compose.

---

## Indicator table per way (on paper; extraneous in brackets)

| Indicator | W1 unprotected | W2 dev container | W3 libvirt by hand | W4 Podman/Docker by hand | devvm libvirt | devvm podman |
|---|---|---|---|---|---|---|
| Steps | 4 | 11 | 13 | 7 | 10 | 10 |
| Decision without default | 0 | 4 [3] | 5 [4] | 4 [3] | 1 [0] (shared checkout, warned) | 1 [0] |
| Concept the step needs | 0 | 3 [3] | 6 [6] | 3 [3] | 0 | 0 |
| Lookup | 1 [1] outside | 4 [3] (1 outside, extraneous) | 8 [7] (6 outside) | 3 [2] outside | 0 | 0 |
| Value to carry | 0 | 1 [1] | 2 [2] | 1 [1] | 0 | 0 |
| Hidden dependency | 0 | 2 [2] | 3 [3] | 1 [1] | 0 | 0 |
| Feedback missing/misleading | 0 | 2 [2] | 3 [3] | 1 [1] | 0 | 0 |
| Recovery | 0 | 0 | 1 [1] fix found | 0 | 1 [1] fix named | 1 [1] fix named (Compose: make a VM) |
| Irreversible step | 1 [1] | 1 [1] | 1 [1] | 1 [1] | 0 (reset lists unsaved work and asks) | 0 |
| Something of others in reach | 1 [1] | 1 [1] | 1 [1] | 1 [1] (Docker) | noted (own one marked) | noted |
| Goal undone | 1 [1] | 3 [3] | 2 [2] | 1 [1] | 0 (limits stated) | 0 |
| Left behind | 1 [1] | 2 [2] | 2 [2] | 1 [1] | 1 [1] (host key) | 1 [1] |
| End reached | in name only | yes | yes | yes, without Compose under rootless Podman | yes | only without Docker Compose |
| **Soft scale** | **heavy** | **heavy** | **heavy** | **heavy** | **moderate** | **moderate**, end partly reached |

The scale is this plugin's rule. It rests on one person's remark and eight counted runs: the levels and the kinds of event carry, single counts do not, and two testers of one way differed by up to a factor of three.

---

## Per question the task poses (on paper)

| Question, as the reader would ask it | Without devvm (W2 / W3 / W4) | How devvm settles it (source; variants) | Indicator it removes | Inventory row |
|---|---|---|---|---|
| What do I install, and which kind of separate system do I run? | W2: Docker plus a Node.js CLI, a choice of Docker, rootless Docker or Podman. W3: packages and group with no source on the list, system or session. W4: Podman or Docker, subuid entries | One install line per host family, then the group, then `devvm setup`, printed in that order when missing (`devvm` 48-166). Default VM; `--backend podman/docker` as an option. Debian, Ubuntu and Rocky hosts; other families get Debian's line | decision without default, lookup outside, concept | Q: Prerequisite hints in order; B: Defaults |
| Where does a fresh Linux come from, and is it the real one? | W2/W4: pick an image tag. W3: find the cloud image, check its checksum by hand, build a disk on top of it | A table of six named guests pinned to a dated build and sha256, default `debian:13`; https download, checked, nothing kept on a mismatch. libvirt (URL+sha256) and containers (OCI) | decision, lookup outside, concept (backing file) | D: Six named guests, Verified download, Base image shared by checksum |
| How big should it be? | W3: memory, vcpus and disk with no default fitting the task. W2/W4: unlimited unless set | Shows 8 cores, 16 GB, 80 GB and where each comes from; Enter confirms; the site can cap them. All backends (no disk for containers) | decision without default | B: Size asked at create, Site limits, Defaults |
| How do I get in, and how do I know it's ready? | W3: find the IP, ssh, answer an unknown host-key question, wait blind for cloud-init. W2: `devcontainer exec`. W4: `podman exec` | `create` waits for cloud-init and provisioning, then prints next steps. `devvm ssh` logs in, in the checkout, with a host key devvm made and checks strictly. All backends | value to carry (IP, name), feedback missing, concept (host key) | E: devvm create, wait; J: Verified host key, devvm ssh; D: Login starts in the workspace |
| How do I get my checkout in, and do my changes come back? | W3: virtiofs plus memory backing, a mount in the guest, an fstab line, the same uid. W2: bind mount, worktrees need relative paths. W4: `-v` with keep-id | Shares the checkout read-write at `/workspaces/<folder>` with the reader's uid. Linked worktrees and submodules work, and the VM's git does not prune the host's worktrees. libvirt (virtiofs) and containers (bind mount) | hidden dependency (x2), concept, lookup outside | H: Shared checkout, Linked worktrees and submodules work, gc.worktreePruneExpire; D: Host user's uid/gid |
| How do I keep my SSH keys, tokens and other files out? | W2 with VS Code: the SSH agent is forwarded "automatically"; with the CLI, unstated. W3: depends on the reader's own ssh config (unsourced). W4: nothing mounted unless chosen | Every connection turns agent, X11 and local-command forwarding off and checks `ssh -G`; `-A` only by a site opt-in, never into agent machines. Only the checkout and named mounts are shared. All backends | goal undone (W2), hidden dependency (W3) | J: No agent/X11/local command forwarding, ssh -A only by site opt-in; H: DEVVM_MOUNTS |
| Can what it writes into my checkout harm me later on my computer? | Not stated in any page read for W2, W3 or W4. W3 on `qemu:///system`: guest root can leave setuid-root files | Shares served as the user (no setuid-root, no device nodes) where virtiofsd ≥ 1.13 and `qemu:///system`, with a warning otherwise. Writable checkouts are refused on Docker and rootful Podman. The README states the git-hook risk and offers `DEVVM_SHARE_WORKSPACE=0`. **Hooks and project files: not settled by the product, only warned about** | goal undone, turned into a stated decision | H: Shares served as the user, Fallback warning; N: Writable shares refused where root maps to root; I: DEVVM_SHARE_WORKSPACE=0 |
| How do I give it Docker (with Compose) without giving it my computer? | W2: privileged Docker-in-Docker (warned) or the host socket (unwarned). W4: `--privileged`, or nothing found for rootless Podman | `@docker` in the default packages installs the guest family's Docker with Compose in the VM: Debian docker.io/docker-compose, Ubuntu docker-compose-v2, Rocky Docker CE with a shipped key (`devvm` 1352-1362). libvirt guests only; containers refuse it and say so | goal undone, decision, concept, hidden dependency | D: @docker per family, Admin group per family; N: Refusals with advice |
| How do I get Claude Code and my git name in? | All three: find the installer (outside), set the git identity by hand. W2 with VS Code: `.gitconfig` copied | `devvm setup-dev` copies the git identity and installs Claude Code (and kaizen, Matt Pocock's skills, OpenSpec and screenshot tools by default; `--parts` chooses). Ordinary machines | lookup outside | O: devvm setup-dev, --parts; D: Host's git identity |
| How do I tell my machine from other people's, and not touch theirs? | W2/W4 with Docker: `docker ps` shows all, and the group is root. W3: `virsh list --all` shows every user's VMs on the system connection | One machine per branch, named `<repo>-<branch>`; commands act on it unless `-n`; `devvm ls` marks it with `*`. **Whether others' machines are refused: not settled by the product** (not checked) | value to carry (name); others in reach noted, not removed | C: One machine per branch/worktree, devvm ls, Name check |
| How do I go back to clean without losing work I haven't saved? | W3: `virsh snapshot-revert`, warned "destructive", no look inside, may fail with a share. W2: re-create. W4: commit or re-create; nothing looks for unsaved work | `create` takes snapshot "clean". `devvm reset` lists changed files, unpushed commits and stashes, and asks. `snapshot dev` keeps Claude Code. libvirt only; containers: destroy and create | irreversible step, recovery, feedback | F: snapshot, devvm reset, Unpushed-work check, Live snapshot refused; O: Next-step hint |
| What do I remove afterwards, and what stays? | W2: no remove command; Docker commands, images and volumes by hand. W3: undefine flags; disks outside pools and the cloud-init ISO stay silently. W4: rm, images and volumes by hand | `devvm destroy` removes the machine, disk, snapshots and named volumes; `devvm prune` removes unused base images and devvm's container images. The help names what stays: the base image and an ordinary VM's host key. **The host key is not removed by any command** | left behind, lookup outside, feedback | E: devvm destroy; D: devvm prune |
| If something goes wrong, will I be told how to fix it? | W3: a failed snapshot or cloud-init leaves the reader searching. W2: errors from Docker | Setup and create stop with the cause and the command: pool ownership, the AppArmor lines, missing packages, a missing mount source. Exceptions: Rocky 10 with Docker on the host has its fix in the README only, and the default pool fails (below) | recovery whose fix had to be found → fix named | B: Setup stops cleanly; Q: Pool not writable, AppArmor rule named; H: Missing source refused |

## Events devvm adds (on paper, with source)

- **The default pool fails.** `devvm setup` offers `/var/lib/libvirt/images/devvm`. Its parent belongs to root, so creating it as the user fails, and setup stops with `sudo install -d -o USER POOL` (`devvm` 459, 482, 541-545). This is a recovery with the fix named, caused by devvm's own default. It is one extra sudo and one re-run of setup on every libvirt host where the pool does not yet exist.
- **"Agent machine" matches the reader's words, not their need.** The question "Make VMs agent machines by default? [y/N]" comes with one line of explanation (`devvm` 499-503). A reader who wants isolation *from an agent* may answer y; then `create` in the checkout stops and names `--no-agent` (README 825-830). This is a possible recovery with the fix named. Not counted, since the default N fits.
- **Re-logins.** After joining the libvirt group (README "Prerequisites") and, on Debian/Ubuntu, after the first install for PATH (README "Installation"). Both are stated and both have feedback, so they are not counted as events, but each is a step.
- **Host key left behind** after `destroy` of an ordinary VM: stated in the help, removed by no command.
- **Host-specific stops**, each with its fix named except the last:
  - AppArmor on Ubuntu 26.04
  - the old-virtiofsd warning on Ubuntu 22.04/24.04
  - no "clean" snapshot with a share on Ubuntu 24.04
  - Rocky 10 with Docker on the host: the fix is in the README only
- **The Podman backend does not meet the Docker Compose need.** Create says so and leaves `@docker` out.
- **Terms setup-dev brings that the task does not need:** kaizen, Matt Pocock's skills, OpenSpec, screenshot tools. These are installed by default in the VM (removed with it), so they are not left behind on the host.
