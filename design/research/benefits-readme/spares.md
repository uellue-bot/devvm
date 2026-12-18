# What devvm spares: one task, with and without it

Step 2 of the benefits argumentation for devvm's README. Written by an agent on
2026-12-18; **not reviewed by a person**. Every count here is **on paper**: nothing was
created, started or installed. The steps come from each tool's own documentation or
help, and devvm's from its help and code. Its `README.md` was not read.

## The task and the person

**The task (on paper).** On a Debian 13 workstation with a project in a git checkout,
get Claude Code to work on that project somewhere it has root rights and Docker, but
cannot reach the workstation's credentials or the rest of the workstation. The end the
person would recognise: "I am logged in to a machine that has my checkout and my
project's packages, `claude` starts there, and I know how to throw the machine away and
get a fresh one."

**The person** is a colleague who uses coding agents, became uneasy about what an agent
can reach on their workstation, and will not first become an expert in containers or
virtualisation.

- Knows: git as a user, a shell (paste, run, read output), Claude Code, what a virtual
  machine is, SSH with their own key.
- Has: the workstation, `sudo`, the checkout.
- Counted as unknown to them: libvirt, KVM, `virsh`, `virt-install`, virt-manager; a
  cloud image, cloud-init, a storage pool, virtiofs; how to reach into a VM and move
  files in and out; Docker beyond running a container someone gave them; Podman; the
  devcontainer configuration file; the words rootless, backend, guest, snapshot.

**How the counting works.** The counting follows `load-indicators.md` of the kaizen
plugin (path in the brief). Each event is counted once, at the step where it happens.
Brackets hold the extraneous ones, which the tool or text causes rather than the task.
"Cond." marks an event that happens only under a condition named beside it; those are
listed but kept out of the counts. The counts are a lower bound: the counting agent
knows the field and takes the short path, so it misses lookups and missing concepts
even when it counts against the profile.

**The soft scale** is the plugin's rule, not a felt rating. A way is *heavy* if it
needs any of these: a lookup outside the product's own help and documentation, a
concept the profile lacks that nothing at hand explains, or a recovery. It is
*moderate* if it needs none of those but has a decision without a default, more than
two values to carry, or a hidden dependency. Otherwise it is *light*. The rule rests on
little: one person's remark that what makes a task strenuous is having to search or
ask how something works. A person's own rating replaces it once given.

**Sources.** Web pages fetched on 2026-12-18:
- code.claude.com/docs/en/devcontainer, /security, /sandbox-environments, /setup,
  /permissions, and /iam (which served the "Authentication" page)
- code.visualstudio.com/docs/devcontainers/containers, /docs/devcontainers/devcontainer-cli,
  /remote/advancedcontainers/sharing-git-credentials,
  /remote/advancedcontainers/use-docker-kubernetes
- containers.dev/implementors/json_reference/ and containers.dev/features
- docs.docker.com/engine/install/debian/, /engine/install/linux-postinstall/,
  /engine/storage/bind-mounts/, /engine/security/userns-remap/
- docs.podman.io/en/latest/markdown/podman.1.html
- cloud.debian.org/images/cloud/ and its directory /trixie/latest/
- docs.cloud-init.io: datasources/nocloud and yaml_examples/user_groups
- libvirt.org: kbase/virtiofs, kbase/snapshots, drvqemu

Run on this machine:
- `virt-install --help` and `man virt-install` (5.0.0)
- `man virsh`
- `devcontainer --help` and `devcontainer up --help` (0.93.0)
- `podman run --help` and `man podman-run` (5.4.2)
- `docker run --help` (26.1.5)

devvm: `./devvm --help`, `devvm`, `install.sh`, `defaults.env`,
`cloud-init/user-data.tmpl`, `container/Containerfile` and `guest/setup-dev.sh`, at
`fb8feb9` of branch `why-pilot`. Its code is identical to `upstream/main` `f9c3479`
(`git diff --stat` is empty for these files). `devvm:N` is a line of the script.

**Observed on this host, not from a document:** this machine runs Debian 13, and on it
`/var/lib/libvirt/images` has mode `drwx--x--x root root`. Step E4 relies on that. On
another host the folder may differ.

---

## Part 1: the ways, step by step (on paper)

Each step answers two questions:
- **Q1:** Will the person know what to do?
- **Q2:** Will they know it worked?

### A. Devcontainer (configuration file and `devcontainer` CLI, Docker inside)

The CLI route is shown. Where the editor route differs, the step says so.

**Before step 1:** find out what a devcontainer is and that it needs Docker. Claude
Code's documentation points there: the Security page says "run the whole Claude Code
... inside ... a dev container", and its "Development containers" page links the
VS Code tutorial.

| Step | Action | Source | Q1 | Q2 |
|---|---|---|---|---|
| A0 | Read Claude Code's "Development containers" page, then the VS Code requirements | code.claude.com devcontainer; VS Code "containers" | Lookup: the entry is another product's manual | n/a |
| A1 | Install Docker Engine on Debian 13: remove `docker.io` and the other listed packages, add Docker's apt repository and key, `apt install docker-ce ...` | docs.docker.com/engine/install/debian | Yes, by pasting. Lookup outside the devcontainer docs | Yes: `sudo docker run hello-world` |
| A2 | `sudo usermod -aG docker $USER`, then log in again | docs.docker.com linux-postinstall; VS Code requirements | Decision without default: the page warns "The `docker` group grants root-level privileges to the user" and points to "Rootless mode" or a VM instead. Concept: rootless (unexplained there) | Yes: `docker run hello-world` |
| A3 | Install the CLI: `npm install -g @devcontainers/cli` | VS Code devcontainer-cli | No. It needs "Python, Node.js (version 14 or greater), and C/C++ installed"; how to install those on Debian is not on the page. Lookup outside the allowed sources; not found | Yes: `devcontainer` prints its help |
| A4 | Write `.devcontainer/devcontainer.json`: `image`, `features` (Claude Code, and Docker inside: docker-in-docker or docker-outside-of-docker), the project's packages (a Dockerfile via `build.dockerfile`, a feature, or `postCreateCommand`), `remoteUser` non-root, and optionally a volume at `~/.claude` with `CLAUDE_CONFIG_DIR` set to it so login survives a rebuild | code.claude.com devcontainer; containers.dev json_reference and features; VS Code use-docker-kubernetes | No. Decisions without default: how packages get in; docker-in-docker or outside. Concepts: Dockerfile/image build, Feature, Docker socket mount vs Docker in Docker, named volume. Lookups: json reference and feature list (the product's docs); whether docker-in-docker needs privileged mode, which the VS Code page "doesn't say" (not found in the allowed sources). Value to carry: the `remoteUser`'s home path, for the mount target and `CLAUDE_CONFIG_DIR`. Hidden dependency: the Claude page says that without `CLAUDE_CONFIG_DIR` set to the volume's path, `~/.claude.json` "is discarded on rebuild" | No feedback: nothing checks the file until A5 |
| A5 | `devcontainer up --workspace-folder .` | VS Code devcontainer-cli; `devcontainer up --help` | Yes | The docs say it "will download the container image ... and start the container"; what it prints was not seen (not run) |
| A6 | `devcontainer exec --workspace-folder . bash`, then `claude`, and log in in the browser (or paste the code from the login URL) | VS Code devcontainer-cli; code.claude.com devcontainer, step 3 | Yes | Yes: Claude Code shows `Login successful` (Authentication page) |
| A7 | A fresh machine: `devcontainer up --remove-existing-container`. To throw it away: the CLI has no stop or remove command ("none of them stops or removes a container"), so `docker rm -f` on the container, found by its label | `devcontainer up --help`; VS Code devcontainer-cli | No for throwing away. Lookup outside the devcontainer docs (Docker's). Value to carry: the container's id or label | Yes (Docker's output) |
| A8 | Remove afterwards: container, image, volumes; the `docker` group membership; Docker itself | docs.docker.com (removal pages not fetched) | Lookup outside the devcontainer docs; source not fetched | Partly |

**What is in reach:**
- **Editor route (VS Code):** the extension "will automatically forward your local SSH
  agent if one is running", "will automatically copy your local `.gitconfig`", and
  reuses the host's git credential helper. The page names no way to turn these off.
  This works against the task's goal, and nothing in `devcontainer.json` shows it.
- **CLI route:** the CLI documentation does not say whether it forwards any of these.
  Not counted.
- The workspace is a writable bind mount. Docker's bind-mount page: "you can change the
  host filesystem via processes running in a container."

**Indicator table A (on paper):**

| Indicator | Count [extraneous] | Events, with step |
|---|---|---|
| Decision without a default | 3 [3] | A2 docker group or rootless; A4 how packages get in; A4 Docker in Docker or the host's socket |
| Concept to know beforehand | 5 [5] | A2 rootless; A4 Dockerfile/image build; A4 Feature; A4 socket mount vs Docker in Docker; A4 named volume |
| Lookup | 6 [5] | A0 Claude Code docs (intrinsic: finding the way); A1 Docker install (outside); A3 Node.js/Python/C toolchain (outside, not found); A4 json reference and features (the product's docs); A4 privileged mode (outside, not found); A7 removing a container (outside) |
| Value to carry | 2 [2] | A4 the remote user's home path; A7 the container id or label |
| Hidden dependency | 2 [2] | A4 `CLAUDE_CONFIG_DIR` and the volume path; A6 editor route: credentials forwarded by the extension, set nowhere in the file |
| Step without feedback | 1 [1] | A4 |
| Recovery | 0 | none documented on the path (cond.: Claude's feature: "If ... the build stops with `Failed to install Node.js and npm`") |
| Irreversible step | 0 | |
| Something of others in reach | 0 (cond. 1) | A2: on a shared workstation, every member of `docker` sees and controls all containers of the daemon (follows from "root-level privileges") |

**Soft scale A: heavy.** It needs lookups outside the product's documentation (A1, A3,
A4, A7) and concepts nothing at hand explains (A2, A4).

### B. A libvirt VM made by hand, from the shell

**Before step 1:** find out which pieces are needed: a cloud image, cloud-init,
`virt-install`, `virsh`, and virtiofs for the checkout. No single page among the
allowed sources lists them together.

| Step | Action | Source | Q1 | Q2 |
|---|---|---|---|---|
| B0 | Find out the pieces | libvirt.org, Debian cloud images, cloud-init docs | Lookup (intrinsic) | n/a |
| B1 | Install QEMU/KVM, libvirt, virt-install and virtiofsd | **Source not found** in the allowed documentation: libvirt.org's drvqemu page gives no Debian package names | No. Lookup outside. Concepts: libvirt/KVM; `qemu:///system` vs `qemu:///session` (drvqemu: one runs "as the privileged system account 'root'", the other "as the same user"). Decision without default: system or session | Partly |
| B2 | Get the right to manage VMs without root | **Source not found**: drvqemu "doesn't mention a libvirt group or polkit" | No. Lookup outside | No |
| B3 | Download the Debian 13 image and check it | cloud.debian.org/images/cloud/ and /trixie/latest/ (lists `debian-13-genericcloud-amd64.qcow2`, `SHA512SUMS`) | No. Decision without default: genericcloud, generic or nocloud. The page calls nocloud "useful for local VM instantiation with tools like QEMU", but it "does not run cloud-init". Concepts: cloud image, cloud-init. Lookup: how to verify points to debian.org/CD/verify. Value to carry: the image's path. Hidden dependency: under `qemu:///system`, the folder must be searchable by QEMU's user (drvqemu: "chmod o+x", "the default permissions on $HOME are typically too restrictive"); concept: QEMU runs as another user | `sha256sum`-style check by hand |
| B4 | Make the VM's disk as an overlay: `qemu-img create -f qcow2 -b disk.img -F qcow2 boot-disk.img`, with a size | cloud-init NoCloud page | Concept: backing file (copy-on-write). Value to carry: the disk's path | Partly |
| B5 | Write `user-data` (user, `ssh_authorized_keys`, sudo, groups, packages including Docker) and `meta-data` (`instance-id`) | cloud-init user_groups and NoCloud | No. Lookup: the `uid` key is not on the examples page ("points to the users and groups module schema"). Hidden dependency: the guest user's uid decides who owns files in the shared checkout. Decision without default: verify the VM's host key (cloud-init's SSH key options, page not fetched) or accept it at first login | No feedback: an error shows only after boot |
| B6 | `virt-install --import --osinfo ... --disk path=... --network network=default --cloud-init user-data=...,meta-data=... --graphics none --noautoconsole --filesystem ...,driver.type=virtiofs --memorybacking source.type=memfd,access.mode=shared` | `man virt-install` (`--cloud-init`, `--import`, `--filesystem`, `--memorybacking`); libvirt kbase/virtiofs | No. Decision without default: the `--osinfo` id (`--osinfo list`). Lookup: kbase/virtiofs. Concept: virtiofs. Hidden dependency: kbase: "Don't forget the `<memoryBacking>` elements. They are necessary". Value to carry: the VM's name and the share's mount tag | Only that the domain started, not that cloud-init finished |
| B7 | Find the address and wait for first boot: `virsh domifaddr VM`; `cloud-init status --wait` in the guest | `man virsh`; cloud-init (status page not fetched) | Lookups: both | Partly |
| B8 | `ssh user@IP` | ssh | Yes, but the host key is unknown (see B5). Value to carry: the address | Yes |
| B9 | Mount the checkout: `mount -t virtiofs mount_tag /path`, and make it permanent | kbase/virtiofs | Concept: id mapping on a share (kbase covers it for `qemu:///session` only) | Yes, by `ls` |
| B10 | Install Claude Code: `curl -fsSL https://claude.ai/install.sh \| bash`, then `claude` and log in | code.claude.com setup, Authentication | Yes | Yes: `claude --version`, `Login successful` |
| B11 | Take a state to return to: `virsh snapshot-create-as ...` | `man virsh`; kbase/snapshots (covers manual snapshots only); kbase/virtiofs | No. Concept: snapshot. Decision without default: disk-only or with memory, internal or external (not explained on the fetched pages). Lookup: man virsh. Hidden dependency: kbase/virtiofs: snapshots "do not snapshot the state of the files shared via virtiofs", memory snapshots "may not [be] supported" with virtiofsd before 1.11, and "reverting to an earlier state is not recommended" | Partly |
| B12 | Back to clean: `virsh snapshot-revert VM SNAP` | `man virsh`: "this is a destructive action; any changes in the domain since the last snapshot was taken will be lost" | Yes | Yes |
| B13 | Throw away: `virsh destroy`, `virsh undefine VM --snapshots-metadata --remove-all-storage`, the base image, the `known_hosts` line | `man virsh` | Lookup | Partly |

**What is in reach:**
- Only what is shared or copied in.
- **Not settled by a fetched page:** who owns the files the guest's root writes into a
  share under `qemu:///system`. kbase/virtiofs documents id mapping only for session
  mode. devvm's own comment (`devvm:2206-2227`) says libvirt runs virtiofsd as root, so
  root in a VM can leave setuid-root files there. That is a statement in devvm's code,
  not in libvirt's pages.

**Indicator table B (on paper):**

| Indicator | Count [extraneous] | Events, with step |
|---|---|---|
| Decision without a default | 5 [5] | B1 system or session; B3 image variant; B5 verify or accept the host key; B6 `--osinfo`; B11 kind of snapshot |
| Concept to know beforehand | 9 [9] | B1 libvirt/KVM; B1 system vs session URI; B3 cloud image; B3 cloud-init; B3 QEMU's own user; B4 backing file; B6 virtiofs; B9 id mapping; B11 snapshot |
| Lookup | 11 [10] | B0 (intrinsic); B1 packages (outside, not found); B2 group (outside, not found); B3 verification; B5 `uid`; B5 host keys; B6 osinfo list; B6 kbase/virtiofs; B7 `domifaddr`; B7 `cloud-init status`; B11 man virsh. B1 and B2 are outside the allowed sources; the rest are in libvirt's, cloud-init's or Debian's own docs |
| Value to carry | 6 [5] | B3 image path; B4 disk path; B6 VM name (intrinsic); B6 mount tag; B7 address; B5→B8 host key fingerprint (if verifying) |
| Hidden dependency | 4 [4] | B3 folder permissions and QEMU's user; B5 guest uid and owner of shared files; B6 virtiofs and `--memorybacking`; B11 snapshots and virtiofs |
| Step without feedback | 2 [2] | B5; B6 (returns before cloud-init is done) |
| Recovery | 0 (cond. 1) | cond.: image or disk under `$HOME` under `qemu:///system`: drvqemu says the permissions are "typically too restrictive" |
| Irreversible step | 2 [1] | B12 revert discards changes without showing them; B13 removing storage (intrinsic: throwing away is the task) |
| Something of others in reach | 0 (cond. 1) | B1/B13: `qemu:///system` holds every libvirt user's VMs on a shared workstation |

**Soft scale B: heavy.** It needs lookups outside the documentation (B1, B2) and
concepts nothing at hand explains (B1, B3, B4, B11).

### C. A container made by hand (Docker or Podman), kept running, with the checkout

| Step | Action | Source | Q1 | Q2 |
|---|---|---|---|---|
| C0 | Choose Docker or Podman | docs.docker.com linux-postinstall; docs.podman.io podman(1) "Rootless mode" | Decision without default. Concept: rootless | n/a |
| C1 | Install. Docker: as A1 and A2. Podman: install it, and have entries in `/etc/subuid` and `/etc/subgid` ("It is required to have multiple UIDS/GIDS set for a user"; the examples use `sudo`) | docs.docker.com; podman(1) | Lookup: the subuid lines. Concept: subordinate ids / user namespace. Hidden dependency: Podman's `--userns=keep-id` "uses all the subuids and subgids of the user" (`man podman-run`) | Yes, by running a test container |
| C2 | An image with the project's packages, sshd or a shell, and a process that keeps it running | **Source not found** among the fetched pages for keeping a container running | Concept: image build (Dockerfile/Containerfile). Decision without default: how to keep it running. Lookup outside the fetched docs. Value to carry: the image's tag | Yes, from the build output |
| C3 | Run it with the checkout: `docker run -d --name NAME -v "$PWD":/workspace ...` or `podman run --userns=keep-id ...` | docs.docker.com bind-mounts; `docker run --help`; `podman run --help`; `man podman-run` | Decision without default: run as root in the container (root rights) or as your uid (files keep their owner). Hidden dependency: Docker has no per-container user namespace (userns-remap is daemon-wide: "all containers are started with user namespaces enabled"), so its root writes root-owned files into the checkout | `-d` prints only an id |
| C4 | Docker inside: `--privileged` with Docker in Docker, or mount the host's Docker socket | `man podman-run` ("A privileged container turns off the security features that isolate"); VS Code use-docker-kubernetes (the socket); Docker in rootless Podman: **source not found** | Decision without default. Concept: privileged vs socket. Hidden dependency: the host's socket gives the container the `docker` group's "root-level privileges" on the host | Partly |
| C5 | Get in: `docker exec -it NAME bash` (or `podman exec`) | `--help` | Yes. Value to carry: the container's name | Yes |
| C6 | Install Claude Code and log in; keep `~/.claude` in a volume, or log in again after each re-creation | code.claude.com setup, Authentication, devcontainer ("Persist authentication") | Concept: volume | Yes |
| C7 | A clean state or a fresh machine: no snapshot of a running container; remove it and run again with the same arguments | `--help` | Decision without default. Value to carry: the whole `run` command line | Yes |
| C8 | Remove: `rm`, `image rm`, `volume rm` | `--help` | Lookup in the tool's help | Yes |

**Indicator table C (on paper):**

| Indicator | Count [extraneous] | Events, with step |
|---|---|---|
| Decision without a default | 5 [5] | C0 tool; C2 keep running; C3 root or own uid; C4 Docker inside; C7 how to get back to clean |
| Concept to know beforehand | 5 [5] | C0 rootless; C1 subordinate ids; C2 image build; C4 privileged vs socket; C6 volume |
| Lookup | 6 [6] | C1 subuid (the tool's docs); C1 Docker install (the tool's docs); C2 keep running (outside, not found); C3 bind mounts (the tool's docs); C4 Docker in rootless Podman (outside, not found); C8 removal (the tool's help) |
| Value to carry | 3 [3] | C2 image tag; C5 container name; C7 the run command line |
| Hidden dependency | 3 [3] | C1 keep-id and subuid; C3 Docker root and file owners; C4 socket and host root |
| Step without feedback | 1 [1] | C3 |
| Recovery | 0 | |
| Irreversible step | 1 [1] | C7 removing the container loses everything outside the mount, with nothing listed first |
| Something of others in reach | 0 (cond. 1) | Docker only: the shared daemon, as in A2 |

**Soft scale C: heavy.** It needs lookups outside the documentation (C2, C4) and
concepts nothing at hand explains.

### D. Nothing: the agent on the workstation itself

This way has few steps: install Claude Code (`curl -fsSL https://claude.ai/install.sh |
bash`, code.claude.com setup) and run `claude` in the checkout. Its load is of another
kind, so it is not forced into a step table. It is a stream of decisions and watching
that lasts as long as the agent works, and it cannot be counted per step.

**What stays in reach**, per Claude Code's own documentation:
- **Security page:**
  - "The boundary is a permission prompt, so a Bash command you approve can still write
    anywhere your user account can."
  - In Manual mode, file tools ask before reading or writing outside the starting
    folder.
  - "Auto mode is the built-in starting permission mode for interactive terminal and
    VS Code sessions." There "a separate classifier model reviews actions instead of
    you".
- **Choose a sandbox environment page:**
  - The classifier "is a per-action control, not an isolation boundary".
  - The built-in Bash sandbox constrains shell commands only. Read, Edit, MCP servers
    and hooks "run unconstrained on the host".
  - "Anyone who can choose the commands Claude runs, for example through a malicious
    repository, can get around the sandboxed Bash tool."
- **Credentials:** on Linux, Claude Code's own credentials sit in
  `~/.claude/.credentials.json` with mode 0600 (Authentication). The user's SSH keys,
  cloud credentials and git credential helper are in reach of any approved command.
- **Configure permissions page:** `Read` deny rules such as `Read(~/.ssh/**)` can block
  the file tools. Bash rules match a command "as written".
- **Root and Docker:** the agent gets neither, unless the user is in `docker`, which is
  "root-level privileges" (Docker's postinstall page).

**What the person has to decide and watch:**
- **Once:** the permission mode (auto, Manual, accept edits); whether to turn on
  `/sandbox`, which on Linux needs `bubblewrap` and `socat`; which deny rules to write.
- **Then, for the whole session:** every permission prompt, in Manual mode. Or, in
  auto mode, trust in a classifier that the docs call no boundary.

**Throwing the machine away:** not possible here. The workstation is the machine.
Claude Code's own Security page recommends "Use virtual machines (VMs) to run scripts
and make tool calls".

**On the soft scale** D is not rated: the rule compares steps, and D's load is vigilance
over time. Its few setup steps alone would be *light*. The task's end ("cannot reach
the workstation's credentials", "root rights and Docker") is not reached.

### E. devvm, default backend (a libvirt VM)

The output quoted in each step is read from the code; none of it was seen running.

**Before step 1:**
- Learn that devvm exists and where to clone it from. `install.sh`'s header names it:
  `git clone https://github.com/modama-rdm/devvm ~/.local/share/devvm` and
  `~/.local/share/devvm/install.sh`.
- Learn which packages the project needs in the machine. Every way has this; it is
  intrinsic.

| Step | Action | Source | Q1 | Q2: what devvm prints |
|---|---|---|---|---|
| E0 | Find devvm and its clone URL | `install.sh:6-7` | Lookup (intrinsic) | n/a |
| E1 | Clone, then `install.sh` | `install.sh` | Yes | "Linked ~/.local/bin/devvm -> ..."; if needed "~/.local/bin is not on PATH; add it, e.g. in ~/.profile:"; "virt-install not found; see the prerequisites in .../README.md"; "Next: devvm setup" (`install.sh:39-48`) |
| E2 | `devvm setup`: stops before any question | `devvm:460-467`, `149-166` | Yes. It prints "devvm needs libvirt, virt-install, qemu-img and setfacl, which are not all installed (missing: ...)". Then "Install them first:" followed by the line to paste (`sudo apt install qemu-system-x86 qemu-utils libvirt-daemon-system virtinst virtiofsd acl`), then the `usermod -aG libvirt` line and "log in again (or start a shell with: newgrp libvirt)" | "devvm setup did not complete: libvirt, virt-install, qemu-img or setfacl is missing. Nothing was written." / "Install them as above, then run: devvm setup". Counted as a recovery, intrinsic: the packages are needed in any case |
| E3 | Paste the install line and the `usermod` line, log in again | as printed in E2 | Yes | At the next setup: "USER is in the libvirt group, no sudo needed", or "... but this session is not yet. Log in again" (`devvm:32-42`, `582-587`) |
| E4 | `devvm setup` again. Question 1: "DEVVM_POOL_DIR [/var/lib/libvirt/images/devvm]:", explained as "Directory for base images, VM disks and SSH host keys of all projects. Needs ~100 GB per VM and must be traversable (x) by the libvirt-qemu user." Question 2: the public key, offered from `~/.ssh/id_*.pub`. Question 3: "Make VMs agent machines by default? [Y/n]", after "An agent machine shares nothing with this workstation and gets none of your keys, identity or shared Claude token". Question 4, if yes: "Login of the agent account [none]:" | `devvm:476-522` | Yes, each has a default. **But the default folder fails** on a host where `/var/lib/libvirt/images` is root's with mode 0711, as observed on this Debian 13 host: `mkdir -p` as the user fails | "devvm setup did not complete: cannot create the pool folder /var/lib/libvirt/images/devvm as USER. Nothing was written." / "Create it, writable for that user, then run: devvm setup" / "    sudo install -d -o USER /var/lib/libvirt/images/devvm" (`devvm:541-545`; unit test `tests/unit/setup.sh:452-453`). After the fix and a re-run (all questions again): "Wrote ~/.config/devvm/site.env", "USER is in the libvirt group, no sudo needed", "Next: in a git checkout of your project, run: devvm create" |
| E5a | Put the project's packages in `.devvm/config.env` (`DEVVM_PACKAGES="$DEVVM_PACKAGES ..."`). `devvm init` writes the file with the line commented out under "# Debian packages installed in the VM" | `defaults.env:51-56`; `devvm:701-724`; the help says only "init: create .devvm/config.env for the project" | No: neither the help nor setup's "Next:" names `init` or the packages. Lookup in the product's docs (`defaults.env`, the README). Hidden dependency: packages are installed by cloud-init at create, and changing the line later does nothing to an existing machine. Nothing says so in the help | "Wrote .devvm/config.env" |
| E5b | `devvm create` in the checkout, as setup's "Next:" says. **If the person pressed Enter at question 3** (the default on a first run), create refuses | `devvm:4443-4448` | Decision without default after the refusal: an ordinary machine of this checkout (`--no-agent`) or an agent machine from a remote. The second needs a remote and the site's enrolment | "On this workstation VMs are agent machines by default (DEVVM_AGENT_DEFAULT=1 in ~/.config/devvm/site.env)," / "and an agent machine is made from a remote: devvm -n NAME create --from REMOTE" / "For an ordinary VM of this checkout: devvm create --no-agent. Nothing was made." |
| E5c | `devvm create --no-agent` | `devvm:4408-4673` | Yes. Size: "Size of NAME:" with each value and where it comes from ("8 (default)"); "Enter keeps a value"; "Make NAME with 8 cores, 16384 MB memory, 80 GB disk? [Y/n]" (`devvm:1653-1708`) | Rich: "Creating NAME: ..."; "  shares /path at /workspaces/<folder>, writable"; "  serves them as you (virtiofsd ...)" where devvm can run virtiofsd itself; "Downloading URL" with progress; "NAME is at IP"; "Waiting for SSH on NAME (IP) ..."; "SSH is up after N s. Waiting for cloud-init: ... To watch: devvm ssh sudo tail -f ..."; "cloud-init done after N s"; then the snapshot "clean" and "NAME is ready, ... Next, depending on the use:" with `setup-dev`, `snapshot dev` and `ssh`, "log in, then: claude" (`devvm:4635-4745`, `3170-3205`) |
| E6 | `devvm setup-dev` | `devvm:6471-6550`; `guest/setup-dev.sh` | Yes. By default it installs six parts: git identity, screenshot tools, Claude Code, the kaizen plugin, Matt Pocock's skills, and OpenSpec with Node.js. The help lists them | "Log in on the first start of claude in the VM, or let setup-dev pass a token, see DEVVM_CLAUDE_TOKEN_FILE in the README."; "Next: devvm ssh, then: claude. Optionally, to keep Claude Code across resets: devvm snapshot dev, and later devvm reset dev instead of reset" |
| E7 | `devvm ssh`, then `claude`, and log in in the browser or with the URL | `devvm:1790-1801`; code.claude.com Authentication | Yes. The host key is checked against the one made at create (`StrictHostKeyChecking=yes`, `devvm:1413-1421`), so no unknown-key prompt | A shell in `/workspaces/<folder>`; `Login successful` |
| E8 | Back to clean: `devvm reset` (or `reset dev`) | `devvm:5035-5114`; help | Yes | It first lists "changed files, commits on no remote, in the repositories of its home folder" and asks. Hidden dependency: "clean" covers the VM's disk, not the shared checkout on the host. The help says the checkout is shared but not that reset leaves it as it is |
| E9 | Throw away and get a fresh one: `devvm destroy`, then `devvm create --no-agent` and `setup-dev` again. Afterwards `devvm prune` for base images | help; `devvm:5237-5270` | Yes for the machine. For devvm itself (`~/.local/bin/devvm`, the clone, `~/.config/devvm`, the pool folder, the packages, the group) **no command or hint** was found in the help or code: lookup (README not read) | "Remove VM NAME with disk ... and all snapshots?" then "Destroyed NAME: the disk and N snapshot(s) are removed" |

**What is in reach** in the VM, from the code:
- No SSH agent, X11 or local command is forwarded. Every connection is checked with
  `ssh -G` (`devvm:1417-1421`, `1828-1889`). `-A` is refused unless the site allows it
  (`defaults.env:21-23`).
- A Claude token is passed only on opt-in (`DEVVM_CLAUDE_TOKEN_FILE`, `defaults.env:81-84`).
- The host's git name and email are copied in. They are not secrets.
- The shared checkout is writable, including its `.git` folder (`defaults.env:63-67`).
- **Not settled by devvm:** what the VM reaches on the network (the workstation's own
  services, the LAN). No code for it was found.

**Indicator table E (on paper):**

| Indicator | Count [extraneous] | Events, with step |
|---|---|---|
| Decision without a default | 1 [1] | E5b ordinary or agent machine, after the refusal |
| Concept to know beforehand | 0 | "agent machine", "pool" and "snapshot" are explained in the text at hand (E4, E5c, E6) |
| Lookup | 3 [2] | E0 (intrinsic); E5a where the packages go (the product's docs); E9 removing devvm itself (not in help or code) |
| Value to carry | 0 | the machine is found from the checkout's branch |
| Hidden dependency | 3 [3] | E4→E5b the setup answer and `create` in a checkout; E5a packages fixed at create; E8 reset leaves the shared checkout |
| Step without feedback | 0 | |
| Recovery | 3 [2] | E2 prerequisites missing (intrinsic, guided); E4 default pool folder not creatable (on a host like this one); E5b create refused after Enter at the agent question |
| Irreversible step | 0 | reset lists unpushed work and asks; destroy asks |
| Something of others in reach | 0 (cond. 1) | `devvm ls` lists "every machine on this host", and `-n NAME` addresses any of them on a shared `qemu:///system` |

**Soft scale E: heavy, by the rule.** It needs recoveries (E4, E5b). It needs no
lookup outside the product and no unexplained concept. Without those two recoveries it
would be *moderate*: one decision without a default and three hidden dependencies.

### F. devvm with `--backend podman`, without `sudo` and outside `libvirt` and `docker`

**What the person needs from someone with root:**
- The `podman` package. devvm's hint: "Podman is not installed, which --backend podman
  needs (Debian: sudo apt install podman)" (`devvm:4018`).
- Entries for the user in `/etc/subuid` and `/etc/subgid`. This is Podman's requirement
  (podman(1) "Rootless mode"); devvm runs with `--userns=keep-id` (`devvm:4247`), which
  "uses all the subuids and subgids of the user" (`man podman-run`). **devvm neither
  checks nor names this.** `grep subuid devvm` finds nothing, and its remedy for a tool
  that does not answer prints nothing for Podman ("for Podman, its own words say it",
  `devvm:3947-3950`).
- Possibly `pasta`: podman(1) says "pasta is required to be installed to create a
  network device". devvm publishes sshd on `127.0.0.1` (`devvm:4240-4244`) and does not
  check for it.
- Git, to clone devvm.

**What they give up**, from the code:
- **Docker inside:** create prints "left out @docker of DEVVM_PACKAGES: Docker inside a
  container is not offered" (`devvm:4221-4230`). The task's "and Docker" is **not met**.
- **Snapshots, reset and save:** reset says "it cannot be reset, as snapshots are not
  offered for containers. For resets, make a VM of another name: devvm -n NAME create
  --backend libvirt" (`devvm:5037`, `1599-1607`). A fresh machine means destroy and
  create again.
- **A disk size of its own** (`devvm:4215`).
- **A kernel of its own:** the container shares the host's kernel. This is a property
  of containers. The README says so per the inventory, row I-CTR-9; it was not read
  here.
- **Kept:** root in the container (it is mapped to a subordinate id), a writable shared
  checkout (allowed because rootless Podman maps ids, `devvm:2149-2205`), `setup-dev`,
  `ssh`, `cp`.

| Step | Action | Source | Q1 | Q2: what devvm prints |
|---|---|---|---|---|
| F0 | Ask an administrator for `podman` and the subuid/subgid lines | podman(1); `devvm:4016` | Lookup outside devvm (subuid). Concept: subordinate ids. Both are needed only to know what to ask for | n/a |
| F1 | Clone, then `install.sh` | `install.sh` | Yes | As E1, including "virt-install not found; see the prerequisites in .../README.md", which does not apply to this route |
| F2 | `devvm setup` | `devvm:460-468`, `476-482`, `571-590` | Yes. "libvirt, virt-install, qemu-img or setfacl is missing (...); they are needed only for VMs, not for machines in containers." The pool folder is offered as `~/.local/state/devvm`, which the user can create. The key, agent and account questions are as in E4 | "Wrote ...site.env"; "Next: in a git checkout of your project, run: devvm create --backend podman" |
| F3a | Packages in `.devvm/config.env` | as E5a | as E5a | as E5a |
| F3b | `devvm create --backend podman` | `devvm:4443-4448` | After Enter at the agent question: refused, as in E5b | as E5b |
| F3c | `devvm create --no-agent --backend podman` | `devvm:4134-4320` | Yes. Size (cores and memory only) | "Building the image ... (once per version of devvm's Containerfile) ..."; "Creating NAME as a Podman container: ..."; "  shares ... writable"; "  left out @docker of DEVVM_PACKAGES: ..."; "NAME is at 127.0.0.1:PORT"; wait as in E5c; "NAME is ready, a Podman container (no snapshots)." with the next steps. Cond.: if Docker is installed but does not answer (user outside `docker`), create stops: "Docker did not answer, so devvm cannot check that it has no machine named NAME; nothing was made", with "sudo usermod -aG docker USER" and "Or leave Docker out of devvm on purpose ...: DEVVM_CONTAINER_TOOLS=podman in ...site.env" (`devvm:3920-3944`, `3948-3960`). Cond.: if the subuid lines are missing, only Podman's own message appears |
| F4 | `devvm setup-dev` | as E6 | Yes | "Next: devvm ssh, then: claude." (no snapshot hint for containers, `devvm:6540-6546`) |
| F5 | `devvm ssh`, `claude`, log in | as E7 | Yes | as E7 |
| F6 | A fresh machine: `devvm destroy`, then create again | `devvm:5237-5246` | Yes, once reset's refusal names the way (and it names only a libvirt VM) | "Remove the Podman container NAME with its volumes?". Unlike reset, destroy does not list unpushed work in the machine first |

**Indicator table F (on paper):**

| Indicator | Count [extraneous] | Events, with step |
|---|---|---|
| Decision without a default | 1 [1] | F3b ordinary or agent machine |
| Concept to know beforehand | 1 [1] | F0 subordinate ids (only to ask for them) |
| Lookup | 4 [3] | F0 subuid (outside devvm); F0/E0 finding devvm (intrinsic); F3a packages (the product's docs); removing devvm itself (as E9) |
| Value to carry | 0 | |
| Hidden dependency | 2 [2] | F2→F3b setup answer and create; F3a packages fixed at create |
| Step without feedback | 0 | |
| Recovery | 1 [1] (cond. +2) | F3b refusal after Enter; cond.: Docker installed but out of reach (guided by devvm); cond.: subuid lines missing (Podman's words only) |
| Irreversible step | 1 [1] | F6 destroy is the only way back to fresh and lists nothing first |
| Something of others in reach | 0 | rootless Podman's containers are the user's own |

**Soft scale F: heavy, by the rule.** It needs a recovery (F3b) and a lookup outside
the product (F0). The task's end is reached **without Docker** in the machine and
without a reset.

---

## Part 2: the questions the task poses, and how each way meets them

Inventory ids are from `inventory.md`; variants from `variants.md` (axis numbers).
"Removes" names the indicator events that devvm's answer takes away compared with A to
C. "Leaves/adds" names what remains or comes new. All on paper.

| Question | A devcontainer | B libvirt by hand | C container by hand | D nothing | devvm: how it settles it (inventory id; code; variants) | Indicator removed or left |
|---|---|---|---|---|---|---|
| Which image? | `image` in the file; Claude's example `mcr.microsoft.com/devcontainers/base:ubuntu` (code.claude.com devcontainer) | genericcloud, generic or nocloud (cloud.debian.org): a decision without default | a base image of the person's choice: a decision | n/a | Default `debian:13`, a dated build (I-IMG-1; `defaults.env:49`, `images:18-23`); `--image` for the six names or a URL (I-IMG-2). Variants: libvirt (cloud image), containers (`oci` of the table) | Removes B3's decision, concept "cloud image" and lookup |
| How to check it? | not found on the fetched pages | `SHA512SUMS` in the directory; how to verify: debian.org/CD/verify (lookup) | not found on the fetched pages | n/a | sha256 checked; a mismatch is discarded and said; https only (I-IMG-3; `devvm:1300-1336`). Variant: libvirt only. For containers, whether the `oci` base is pinned by digest was not read | Removes B3's lookup |
| How does the machine get a user and a key? | `remoteUser`; `updateRemoteUserUID` "Defaults to true" (json_reference) | cloud-init `users` (user_groups); `uid` not on that page (lookup) | `--user` or `--userns=keep-id` | n/a | cloud-init template: user `dev` with the host's uid and gid, passwordless sudo, group docker, the key chosen at setup (I-CRE-10, I-SET-3; `cloud-init/user-data.tmpl:6-21`; `devvm:494-498`). All backends | Removes B5's concept, lookup and hidden dependency (uid and file owners) |
| How to log in without accepting an unknown host key? | no SSH (`devcontainer exec`) | cloud-init's SSH key options (not fetched), else accept at first login: a decision | no SSH (`exec`) | n/a | Host key made on the host, given to cloud-init, `StrictHostKeyChecking=yes` by alias (I-CRE-15, I-SSH-4; `devvm:1413-1421`, `4581-4584`). All backends; an agent machine gets a new key | Removes B5/B8's decision and a value to carry |
| How does the checkout get in, and who owns its files? | bind mount by default; `updateRemoteUserUID` on Linux (json_reference) | virtiofs plus `--memorybacking`, mount in the guest (kbase/virtiofs); owner under `qemu:///system` not documented there | `-v`; Docker's root writes root-owned files (userns-remap is daemon-wide); Podman `keep-id` | the checkout itself | Shared read-write at `/workspaces/<folder>` (I-SHR-1; `defaults.env:63-68`), served by devvm's own virtiofsd as the user (I-SHR-4; `devvm:2229-2616`), else a warning (I-SHR-5). Containers: writable refused where root is host root (I-CTR-5; `devvm:2149-2205`). Variants: virtiofsd ≥1.13 with `--translate-uid` on `qemu:///system`; rootless Podman; Docker refused | Removes B6/B9's concepts (virtiofs, id mapping), the hidden dependency on memory backing, a value to carry (mount tag), and C3's decision and hidden dependency |
| How do the project's packages get in? | Dockerfile, a feature or `postCreateCommand`: a decision and concepts | cloud-init `packages` | Dockerfile: a concept | already there | `DEVVM_PACKAGES` in `.devvm/config.env`, names per guest family (I-CRE-11, I-PROJ-1; `defaults.env:51-56`); `provision.sh` (I-PROJ-2). All backends | **Leaves** the intrinsic part (naming the packages) and a lookup (where the setting goes); **adds** a hidden dependency (fixed at create, said nowhere at hand) |
| How does Docker get in? | docker-in-docker or docker-outside-of-docker feature; privileged mode not documented on the fetched page | `docker.io` in cloud-init's packages | `--privileged` or the host's socket | `docker` group = root-level | `@docker` in the default packages, mapped per family (I-CRE-11; `devvm:1352-1362`); `wait` checks it (I-CRE-7; `devvm:4734-4737`). Libvirt only: containers drop it (I-CTR-6; `devvm:4221-4230`) | E: removes A4/C4's decision, concept and hidden dependency. F: **not settled**, the task's Docker is given up |
| How does Claude Code get in and log in? | the Claude Code feature; browser login; a volume and `CLAUDE_CONFIG_DIR` to keep it | install script, browser login | install script, browser login | install script | `setup-dev` installs it (I-DEV-1; `guest/setup-dev.sh:103-109`); login at first start, or a token on opt-in (I-DEV-3; `defaults.env:81-84`); `snapshot dev` keeps it across resets (I-DEV-5). Ordinary machines | Removes A4's hidden dependency and value to carry. **Leaves** the login (intrinsic). **Adds** five parts the task did not ask for, installed by default (I-DEV-2) |
| Which credentials are in reach? | Editor: SSH agent, `.gitconfig`, credential helper forwarded automatically (VS Code sharing-git-credentials); CLI: not documented | what is shared or copied in | what is mounted; the socket gives host root | everything the user can reach; prompts or a classifier decide (code.claude.com security) | No agent, X11 or local command forwarding, checked with `ssh -G` (I-SSH-2; `devvm:1828-1889`); `-A` only by `site.env` (I-SSH-3); token opt-in (I-DEV-3); git name and email copied (I-CRE-13). All connections | Removes A6's hidden dependency. **Leaves** the writable shared checkout with its `.git` (I-SHR-14, README) and the network reach (**not settled by devvm**) |
| Which group membership does the person need, and what does it grant? | `docker`: "root-level privileges" (Docker postinstall) | libvirt's group: not on the fetched pages (lookup) | Docker: as A; Podman: none, but subuid lines | none | E: the `libvirt` group, with the `usermod` line printed (I-HOST-3; `devvm:32-42`); what it grants is not said. F: none (I-HOST-4) | Removes B2's lookup. **Leaves** the question of what the group grants |
| How to tell my machine from others'? | container found by a label inferred from the workspace path (`devcontainer up --help`, `--id-label`) | own naming: a value to carry | `--name`: a value to carry | n/a | Named prefix + branch (I-NAME-1, I-NAME-2; `devvm:1069-1106`); `ls` marks this checkout's with `*` (I-NAME-5); one name space across backends (I-CTR-2). All backends | Removes values to carry (B6, C5). **Leaves** others' machines in `ls` and reachable with `-n` on a shared host |
| When is the machine ready, and where is it? | `devcontainer up` returns | `virt-install` returns before cloud-init; `virsh domifaddr`, `cloud-init status --wait` (lookups) | at once | n/a | `create` waits for SSH and cloud-init and says how long each took (I-CRE-7; `devvm:4715-4745`); `ip` and the ssh alias (I-LIFE-7, I-SSH-4) | Removes B6's step without feedback, B7's two lookups and a value to carry (the address) |
| What size? | not asked | `--vcpus`, `--memory`, the disk size: decisions | not asked | n/a | Shown with its origin, Enter keeps each value, confirmed (I-CRE-2; `devvm:1653-1708`); site limits (I-SET-2). Containers: no disk size | Removes B's size decisions (counted under B4/B6 as intrinsic, so no extraneous event removed) |
| Where do disks and images go, and can QEMU reach them? | Docker's storage | the person's choice; QEMU's user must search every folder above it (drvqemu) | the tool's storage | n/a | `setup` asks the pool folder, checks it is writable, sets `o+x`, warns when QEMU's user cannot reach it (I-SET-6; `devvm:541-561`, `85-101`) | Removes B3's hidden dependency. **Adds** a recovery: the default `/var/lib/libvirt/images/devvm` cannot be made by the user where its parent is root's 0711 (observed on this host; `devvm:541-545`) |
| Ordinary machine or agent machine? (devvm's own question) | n/a | n/a | n/a | n/a | `setup` asks, Enter = yes on a first run (I-SET-3, I-SET-11, I-AGT-5; `devvm:472-512`); `create` in a checkout refuses then (`devvm:4443-4448`). Variant axis 2 | **Adds** a hidden dependency, a recovery and a decision without default (E4→E5b, F2→F3b) |
| How to get back to a clean state? | rebuild: `devcontainer up --remove-existing-container` | `virsh snapshot-create-as`, `snapshot-revert` ("destructive"); virtiofs: not in snapshots, memory snapshots may be refused, "reverting ... not recommended" (kbase) | remove and run again with the same command line | n/a | Snapshot "clean" taken at create (I-CRE-1); `reset` lists unpushed work and asks (I-SNAP-2, I-SNAP-3; `devvm:5035-5056`); a live snapshot refused where QEMU cannot, with the commands to take it while off (I-SNAP-5). Variant: libvirt only; containers refused (I-CTR-6) | E: removes B11's concept, decision, lookup and hidden dependency, and B12's irreversible step. **Leaves** the shared checkout outside the reset (a hidden dependency). F: **not settled** |
| What to remove afterwards? | container, image, volumes; no remove command in the CLI (lookup, value to carry) | `virsh undefine ... --remove-all-storage`, the base image, `known_hosts` | `rm`, `image rm`, `volume rm` | nothing | `destroy` removes machine, disk, snapshots, shares, `known_hosts` entry; asks (I-LIFE-5; `devvm:5237-5270`); `prune` the base images (I-LIFE-6). All backends | Removes A7's lookup and value to carry, and B13's lookup. **Not settled**: removing devvm itself (no command or hint in help or code) |

---

## Part 3: what devvm adds as load of its own (on paper)

These are counted against the same profile and not softened. They are already part of
E and F above; here they are pulled out by kind.

**Prerequisites:**
- E: the five packages and `acl` by one pasted line, the `libvirt` group, logging in
  again (`devvm:65-75`, `149-166`).
- F: `podman` and the subuid/subgid lines from an administrator. devvm does not name
  the second.
- Both: git, to clone devvm; `~/.local/bin` on PATH, which install.sh names if it is
  missing.

**Its own concepts:**
- **Explained where they appear:** the site settings file `site.env`; the pool folder;
  agent machine and agent account; the machine named after the branch, with `use` to
  keep one across branches; the snapshots "clean" and "dev"; the `setup-dev` parts;
  `--backend`.
- **Not explained at hand:** the four settings layers, and that `DEVVM_PACKAGES` goes
  in `.devvm/config.env` (`defaults.env:1-3`; README).

**Questions at `setup`:**
1. Pool folder, with a default.
2. Public key, with a default.
3. Agent machines by default, `[Y/n]` on a first run.
4. Agent account, with a default of none.

**Questions at `create`:** cores, memory, disk (each with a default), then a `[Y/n]`
confirmation (`devvm:1653-1708`). A container has no disk question.

**What `setup-dev` brings unasked:** by default it installs, besides Claude Code, the
kaizen plugin, Matt Pocock's skills, OpenSpec with Node.js, and screenshot tools
(`defaults.env:86-92`; `guest/setup-dev.sh`). Each is third-party code in a machine
that holds the person's checkout. `--parts` chooses (I-DEV-2), but nothing at hand
suggests the person needs to.

| Indicator | Count [extraneous] | Events |
|---|---|---|
| Decision without a default | 1 [1] | ordinary or agent machine after create's refusal (E5b/F3b) |
| Concept to know beforehand | 0 (F: 1 [1]) | F0: subordinate ids, only to ask the administrator for them |
| Lookup | 2 [2] | where the packages go (E5a); how to remove devvm itself (E9) |
| Value to carry | 0 | |
| Hidden dependency | 3 [3] | setup's agent answer and `create` in a checkout; packages fixed at create; reset leaves the shared checkout (E8) |
| Step without feedback | 0 | |
| Recovery | 2 [2] (F: 1, cond. +2) | the default pool folder (E4, on a host like this one); create refused after Enter at the agent question (E5b/F3b); F cond.: Docker out of reach, subuid lines missing |
| Irreversible step | 0 (F: 1 [1]) | F6: destroy is the only way back to a fresh machine and lists nothing first |
| Something of others in reach | 0 (cond. 1) | `ls` and `-n NAME` on a shared `qemu:///system` |
| Not counted, conditional | | after `git checkout` of another branch on the host, every command addresses another machine; devvm says so ("No VM NAME for this checkout. Create it with: devvm create, or keep using an existing VM: devvm use VM", `devvm:1617`), so it would be a guided recovery when it happens |

## Limits of this comparison

- All on paper. No way was tried, so the output quoted for A to C comes from their
  documentation. devvm's comes from its code. Real runs may differ.
- **Sources not found or not fetched:**
  - Debian package names and the libvirt group for B
  - Node.js setup for A3
  - Keeping a container running and Docker inside rootless Podman for C
  - Whether docker-in-docker needs privileged mode
  - cloud-init's SSH key and status pages
  - What the `devcontainer` CLI forwards
  - The Docker removal pages
- The pool-folder recovery rests on the mode of `/var/lib/libvirt/images` on this one
  Debian 13 host, not on a document.
- The README of devvm was not read, as the brief says. Where a step's answer is in the
  README, it counts as a lookup in the product's documentation.
- The counting agent knows these tools. Lookups and missing concepts are under-counted
  for every way, most for A to C, where there are more of them.
