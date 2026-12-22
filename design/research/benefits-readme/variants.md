# Variants of devvm, from its code

What devvm is made of at the top level, and every axis along which it comes in variants, read
from the code alone in the worktree `/home/dev/devvm/.worktrees/why-a` (branch `why-a`, at
f9c3479 of modama-rdm/devvm). Not read: `README.md`, `CLAUDE.md`, anything under `design/`, any
issue or pull request. Run: `./devvm --help` (its text is `usage`, `devvm:1462`). Every
statement names its place as `file:line`; lines of `devvm` are those of the one script
`/home/dev/devvm/.worktrees/why-a/devvm` (6595 lines). Written by an agent; not reviewed by a
person.

## 1. What it is made of

| Piece | What it is | Source |
|---|---|---|
| `devvm` | One bash script, the whole command; "disposable libvirt/KVM development VMs, one per git branch or worktree" | `devvm:1-9` |
| `defaults.env` | The generic defaults of every setting, sourced first | `defaults.env:1-3`, `devvm:875` |
| `images` | Table of the guests known by short name, one line each, with keys for the libvirt backend (`url`, `sha256`, `osinfo`, `family`, `eol`) and for the container backends (`oci`) | `images:1-17`, `devvm:1202` |
| `cloud-init/` | Templates of the guest's first boot (`user-data.tmpl`, `meta-data.tmpl`), and Docker's key for RHEL-family guests | `cloud-init/user-data.tmpl:1-22`, `devvm:1205-1211` |
| `container/` | `Containerfile` and `devvm-start`: the image of a machine in a container, built on the distribution's own image, without systemd | `container/Containerfile:1-7`, `container/devvm-start:1-13` |
| `guest/setup-dev.sh` | Runs inside the machine for `devvm setup-dev`: git identity, Claude Code, plugins, OpenSpec, screenshot tools | `guest/setup-dev.sh:1-12` |
| `install.sh` | Links `devvm` into `~/.local/bin`, cloning the repository first when not run from a clone | `install.sh:1-10` |
| `.devvm/` | devvm's own project definition (`config.env`, `provision.sh`): the VM for developing devvm becomes a devvm host with nested VMs | `.devvm/config.env:1-3`, `.devvm/provision.sh:1-4` |
| `tools/image-entry` | Prints a line of the table `images` for a dated cloud image | `tools/image-entry:2-12` |
| `tools/check_private_data.py` | Refuses tokens, private keys, private IPv4 addresses and denylisted text in tracked files, a push or named files | `tools/check_private_data.py:1-19` |
| `tests/` | `run.sh` with the suites `private`, `lint`, `unit`, `e2e`; `unit/` (28 files), `e2e/` (3 files) | `tests/run.sh:2-12` |
| `.githooks/pre-push` | Private-data check of the push, then `tests/run.sh` | `.githooks/pre-push:2-15` |
| `.github/workflows/tests.yml` | Three jobs: `lint-unit`, `unit-hosts` (matrix of host distributions), `e2e` (matrix of guests) | `.github/workflows/tests.yml:12-71` |

There is no plugin registry and no package with optional extras. The one extension point is a
project's `.devvm/` folder (axis 12).

## 2. The axes

### Axis 1: backend (where the machine runs)

- **Values:** `libvirt` (a VM), `podman`, `docker` (a container).
- **Default:** `libvirt` (`defaults.env:31`).
- **Chosen at:** `create --backend B`, else `DEVVM_BACKEND`; any other value stops create
  (`create_backend`, `devvm:3894-3906`; option parsed at `devvm:4423`, and for `create --from` at
  `devvm:3473`, `3504`). A machine made from a remote takes what `create --from` recorded
  (`devvm:4457-4461`). Create branches to the container path at `devvm:4463-4466`.
- **Fixed for the machine's life**, found again at every start-up by asking each backend for the
  name (`machine_find`, `devvm:349-365`; `backend`, `devvm:1590-1597`); a name held by two
  backends stops devvm (`devvm:326-330`, `353-357`).
- **What differs for a container:** no snapshots (`devvm:4794`), no reset (`devvm:5037`), no
  `save` (`devvm:5358`), `test` only with `--no-reset` (`devvm:6085-6086`); no disk size
  ("a container has no disk of its own", `devvm:1629-1630`); the image is an OCI image built
  with `container/Containerfile` (`devvm:4083-4093`); a cloud image's URL is refused
  (`devvm:4037-4039`), and an OCI reference is refused for libvirt (`devvm:1230-1232`).
- **Podman and Docker differ:** address (Podman publishes port 22 on `127.0.0.1`, Docker gives
  the machine a network of its own and nothing is published, `devvm:4240-4244`,
  `3974-3984`); user ids (Podman `--userns=keep-id`, `devvm:4247`); a writable shared folder is
  refused where the tool does not map root of the machine away from root of the host: Docker
  unless rootless or userns-remap, Podman when not rootless (`ids_unmapped_reason`,
  `devvm:2159-2174`; `refuse_unmapped_share`, `devvm:2191-2205`).

### Axis 2: which backends this host offers (found at run time)

- **Container tools asked:** `DEVVM_CONTAINER_TOOLS`, a subset of `podman docker`, default both
  (`defaults.env:38`); read from site.env or the environment only (`devvm:885-904`). Each is
  probed at start-up: answered, not installed (exit 127, skipped), or installed but silent
  (left out for the run and named) (`container_tools_probe`, `devvm:259-272`).
- **libvirt:** where its prerequisites (`virsh`, `virt-install`, `qemu-img`, `setfacl`, the
  group `libvirt`; `devvm:116-124`) are missing but Podman or Docker is installed, devvm runs
  without libvirt (`LIBVIRT_OFF`, `devvm:831-839`); with neither, it stops with the install line
  (`devvm:836-838`). libvirt is also left out when it does not answer at start-up
  (`libvirt_probe`, `devvm:282-290`). `devvm setup` likewise goes on without libvirt on a host
  with a container tool, with another default pool (`devvm:459-468`).
- **Which libvirt:** `DEVVM_LIBVIRT_URI`, default `qemu:///system`; network `DEVVM_NETWORK`,
  default `default` (`defaults.env:40-41`).

### Axis 3: guest (the machine's operating system)

- **Values by short name** (table `images:18-23`): `debian:13`, `ubuntu:22.04`, `ubuntu:24.04`,
  `ubuntu:26.04`, `rocky:9`, `rocky:10`; each with a pinned cloud image (libvirt) and an `oci`
  image (containers).
- **Other forms:** a cloud image's URL `https://…qcow2#sha256=HEX&family=debian|ubuntu|el[&osinfo=ID]`
  (libvirt only), or an OCI image reference `REGISTRY/PATH[:TAG][@sha256:HEX]` (containers only)
  (`image_spec`, `devvm:1212-1218`; `image_entry`, `devvm:1226-1299`; `container_image_entry`,
  `devvm:4033-4066`).
- **Default:** `debian:13` (`defaults.env:47`).
- **Chosen at:** `create --image SPEC`, else `DEVVM_IMAGE`; for a machine from a remote the image
  kept with its definition (`devvm:4409`, `4418-4420`, `4452`).
- **Guest family:** `debian`, `ubuntu`, `el` (checked at `devvm:1291`; for an OCI reference read
  from the built image's `/etc/os-release`, `container_family`, `devvm:4071-4082`). The family
  decides what `@docker` of `DEVVM_PACKAGES` installs (`image_docker_packages`,
  `devvm:1354-1362`), the administrators' group, `wheel` or `sudo` (`devvm:1364-1366`), a restart
  after updates on `el` (`devvm:1372-1389`), the package tool in the container image
  (`container/Containerfile:15-33`) and in setup-dev (`guest/setup-dev.sh:66-100`; Rocky 10 has
  no Xvfb and no xdotool, `guest/setup-dev.sh:93-95`).
- **Architecture:** one only. Every table entry is an amd64/x86_64 image (`images:18-23`), and
  setup-dev downloads Node.js for `linux-x64` ("the guest is amd64", `guest/setup-dev.sh:125-129`).
  The code has no option for another architecture.

### Axis 4: host distribution (the workstation)

- **Values:** `ubuntu`, `debian`, `el`, or none recognised, from `/etc/os-release`
  (`host_family`, `devvm:54-62`). No default is set; an unrecognised host gets Debian's install
  line (`devvm:73`, `154`).
- **What it decides:** the install line of the prerequisites, with Ubuntu 22.04 apart (no
  `virtiofsd` package) (`host_install_line`, `devvm:65-75`); QEMU's user, `qemu` or
  `libvirt-qemu` (`devvm:77-79`); how to start libvirt (`devvm:138-145`).
- **Host security module, found at run time:** SELinux enforcing gives a labelling hint for a
  pool outside `/var/lib/libvirt/images` (`devvm:104-110`); AppArmor as libvirt's security model
  is checked for the rule for devvm's sockets (`devvm:2380`), switched off with
  `DEVVM_APPARMOR_CHECK=0` (`defaults.env:26`).
- **Run as:** the user in the group `libvirt`, or under `sudo`, where only libvirt gets root and
  files, downloads and SSH stay the invoking user's (`devvm:15-24`, `29-31`).

### Axis 5: kind of machine (ordinary or agent machine)

- **Values:** ordinary, agent machine.
- **Default:** ordinary; `DEVVM_AGENT_DEFAULT=1` in site.env alone makes agent machines the
  default (`devvm:1030-1031`; asked by `setup`, `devvm:470-475`).
- **Chosen at:** `create --agent` / `--no-agent` (`create_kind`, `devvm:4369-4375`). An agent
  machine is made from a remote only (`devvm:4439-4449`; kind recorded at `devvm:3495-3499`).
- **Fixed for the machine's life** by a mark devvm reads at every start-up: the element
  `<agent-machine/>` in the VM's libvirt metadata (`devvm:177-184`, `vm_mark`, `devvm:193-222`)
  or the container label `devvm.agent=1` (`devvm:338-346`, `4248`).
- **What differs:** it shares no folder (`devvm:1066-1067`, `2042-2047`) and never reads a
  checkout's `.devvm/` (`devvm:987-989`, `1152-1160`); `setup-dev` runs the site's enrolment
  instead of `guest/setup-dev.sh` (`devvm:6491-6500`), named by `DEVVM_ENROL_REMOTE`, `_COMMIT`,
  `_SCRIPT`, `_PARAMS` of site.env or the `--enrol-*` options (`devvm:1032-1045`,
  `6480-6483`); `add-work` is for it (`devvm:1555-1559`).

### Axis 6: where the machine's definition comes from

- **Values:** this checkout (its `.devvm/`), or a Git remote (`create --from REMOTE`, with
  `--commit`, `--work`, `--branch`, `-y`, `--trust-unread-definition`).
- **Default:** the checkout.
- **Chosen at:** `--from` among create's arguments (`devvm:956-959`, `4410-4412`;
  `create_from_remote`, `devvm:3463-3486`). Such a machine needs `-n VM` (`devvm:3487-3490`),
  keeps its definition in the pool as `<VM>.definition`, which is then its project
  (`devvm:941-955`, `983-986`), shares no checkout (`devvm:1061-1065`) and has no `push` or
  `fetch` (`devvm:5604-5607`).

### Axis 7: how the checkout reaches the machine

- **Values:** shared read-write at `DEVVM_WORKSPACE_ROOT/<folder>` (`DEVVM_SHARE_WORKSPACE=1`),
  or not shared (`0`): commits go by `devvm push` into `~/DEVVM_VM_REPO` and come back by
  `devvm fetch`.
- **Default:** shared, at `/workspaces` (`defaults.env:65-66`).
- **Chosen at:** `plan_mounts`, `devvm:1989-2006`; `push` and `fetch` refuse a machine that shares
  (`require_unshared`, `devvm:5602-5612`). Forced to 0 for a machine from a remote and for an
  agent machine (`devvm:1063`, `1067`).
- **Further mounts** (`DEVVM_MOUNTS`, default empty, `defaults.env:77`): `type=bind` (a host
  folder; the default type, optionally `readonly`) or `type=volume` (a folder on the machine's
  disk, never read-only); another type stops (`devvm:2009-2071`).
- **Who serves a VM's shared folders, found at run time:** devvm's own `virtiofsd` as the user,
  where libvirt is `qemu:///system`, the user is not root and the host's virtiofsd knows
  `--translate-uid`, `--migration-on-error` and `--readonly`; otherwise libvirt's, with a warning
  for writable shares (`own_virtiofsd`, `devvm:2255-2266`; `devvm:2206-2215`; the two forms of
  `--filesystem` at `devvm:4534-4536`).

### Axis 8: which machine a command acts on

- **Values, first match:** `-n VM` / `--vm VM`; `DEVVM_VM_NAME` in the environment; the VM set
  with `devvm use` for this checkout; `DEVVM_VM_NAME` in the settings; the VM named after the
  branch, `DEVVM_VM_PREFIX<branch>`.
- **Default:** the branch's VM, with the prefix `<repository name>-`; so one machine per
  checkout or worktree (`devvm:1076-1091`; `branch_vm`, `devvm:1070-1074`; `default_prefix`,
  `devvm:734`). Without a branch or repository there is no default (`devvm:1092-1105`).

### Axis 9: size of the machine

- **Values and defaults:** `DEVVM_VCPUS=8`, `DEVVM_RAM_MB=16384`, `DEVVM_DISK_GB=80`
  (`defaults.env:11-13`); the site's upper limits `DEVVM_MAX_VCPUS`, `_RAM_MB`, `_DISK_GB`,
  default none, which a project cannot raise (`defaults.env:17-19`, `devvm:999-1006`,
  `check_limits`, `devvm:1632-1647`).
- **Chosen at:** the settings, then asked at a terminal by create (`create_size`,
  `devvm:1653-1708`).
- **GPU:** `create --gpu`, default off; containers only (Podman by CDI device
  `nvidia.com/gpu=all`, Docker by `--gpus all` with the runtime `nvidia`), refused for libvirt
  (`container_gpu_args`, `devvm:4108-4132`; `gpu_refused_for_libvirt`, `devvm:4403-4406`).

### Axis 10: where a setting comes from

- **Values, each overriding the one before:** `defaults.env` beside the script; the site's
  `~/.config/devvm/site.env` (written by `devvm setup`); the project's `.devvm/config.env`; the
  environment (`devvm:4-8`, `857-884`, `1001-1007`; `defaults.env:1-3`).
- **Exceptions, read from site.env alone:** `DEVVM_SSH_FORWARD_AGENT`, `DEVVM_AGENT_ACCOUNT`,
  `DEVVM_AGENT_DEFAULT`, the `DEVVM_ENROL_*` lines (`site_value`, `devvm:1017-1045`); from
  site.env or the environment, not a project: `DEVVM_MAX_*` and `DEVVM_CONTAINER_TOOLS`
  (`devvm:999-1006`, `885-889`).
- **Other settings with a default:** `DEVVM_PACKAGES="git curl ca-certificates @docker"`
  (`defaults.env:54`), `DEVVM_VM_USER=dev` (`defaults.env:59`), `DEVVM_SSH_FORWARD_AGENT=0`
  (`defaults.env:23`), `DEVVM_CLAUDE_TOKEN_FILE` empty (`defaults.env:82`), `DEVVM_TEST_COMMAND`
  empty (`defaults.env:95`), `DEVVM_NEXT_HINTS=1` (`defaults.env:101`); `DEVVM_POOL_DIR` and
  `DEVVM_SSH_PUBKEY_FILE` have no default and come from `setup` (`devvm:469`, `876-884`).

### Axis 11: what setup-dev installs (ordinary machines)

- **Values:** the parts `git`, `screenshots`, `claude`, `kaizen`, `mattpocock`, `openspec`
  (`devvm:6355`); `kaizen` and `mattpocock` need `claude` (`devvm:6356`). The words `default` and
  `all` name the whole set (`devvm:6387`, `6404`).
- **Default:** every part (`defaults.env:90`; `guest/setup-dev.sh:17`).
- **Chosen at:** `DEVVM_SETUP_DEV_PARTS`, then `setup-dev --parts LIST`, with `-NAME`, `+NAME`
  or bare names (`setup_dev_parts`, `devvm:6367-6438`; `devvm:6509`).
- **Claude Code's login:** by hand in the machine, or a token file named by
  `DEVVM_CLAUDE_TOKEN_FILE` that setup-dev installs (`devvm:6516-6535`).

### Axis 12: what a project adds

- **Values:** `.devvm/config.env` (settings; `devvm init` writes a first one, `devvm:701-725`),
  `.devvm/provision.sh` (runs once in a new machine as its user, `devvm:7-8`, `708-709`),
  `.devvm/commands.sh` (functions `project_cmd_<name>` that become commands, and lines for the
  usage text; `devvm:1436-1438`, `1456-1460`, dispatched at `devvm:6581-6587`),
  `DEVVM_TEST_COMMAND` for `devvm test` (`defaults.env:92-95`).
- **Default:** none of them; a project without `.devvm/` gets the defaults.

### Axis 13: how devvm itself is installed and which version runs

- **Values:** from a clone that `install.sh` links, or a clone it makes in `DEVVM_INSTALL_DIR`
  (default `~/.local/share/devvm`) from `DEVVM_GIT_URL`; the link goes to `DEVVM_BIN_DIR`
  (default `~/.local/bin`) (`install.sh:13-24`, `39`). On a branch (updated by `git pull
  --ff-only`) or checked out at a fixed tag or commit (nothing to pull) (`install.sh:28-30`,
  `cmd_update`, `devvm:783-791`).
- **Release or candidate:** `devvm --version` says whether the commit is on `stable` of origin
  (`version_line`, `devvm:801-818`).

### Axis 14: the test matrix (continuous integration)

- **Suites:** `private`, `lint`, `unit`, `e2e`, `all`, or one test file; default `private lint
  unit` (`tests/run.sh:2-12`, `24`).
- **Hosts of the unit tests:** containers `debian:13`, `ubuntu:22.04`, `ubuntu:26.04`,
  `rockylinux/rockylinux:9`, `rockylinux/rockylinux:10`, on the runner `ubuntu-24.04`
  (`.github/workflows/tests.yml:32-39`); `lint-unit` on `ubuntu-24.04`
  (`.github/workflows/tests.yml:13-14`).
- **Guests of the e2e test:** `debian:13`, `ubuntu:24.04`, `rocky:9`, on the runner
  `ubuntu-26.04`, with libvirt, Podman and Docker (`.github/workflows/tests.yml:60-71`,
  `96-105`); set by `DEVVM_E2E_IMAGE`, default devvm's guest (`tests/lib.sh:13-14`).
  `ubuntu:22.04`, `ubuntu:26.04` and `rocky:10` are guests of the table that the e2e matrix does
  not run.

## 3. Commands and entry points

The commands of `devvm`, dispatched at `devvm:820-826` (before any site settings are read) and
`devvm:6557-6595`; one line each from `usage` (`devvm:1462-1567`), as `./devvm --help` printed it.

| Command | What it does |
|---|---|
| `setup` | Asks for and writes the site settings to `~/.config/devvm/site.env` |
| `init` | Creates `.devvm/config.env` for the project |
| `update` | Updates devvm itself (`git pull` in its clone) |
| `version` | Prints devvm's version (`git describe`) |
| `--version` | Prints the commit devvm runs from, its date, and whether it is a release |
| `help`, `-h`, `--help` | The usage text; needs no libvirt and no site settings (`devvm:828-830`) |
| `ls` | Lists every machine on this host with its backend |
| `use [VM\|--clear]` | Sets or shows the machine of this checkout, instead of the branch's |
| `create` | Downloads the base image, creates and starts the machine, waits, takes the snapshot `clean` |
| `create --from REMOTE` | With `-n VM`: a machine from a Git remote, without a checkout here; `--agent` makes an agent machine |
| `wait` | Waits until cloud-init and the project's provisioning have finished |
| `ssh [CMD...]` | Logs in or runs CMD in the workspace; no agent, X11 or local command forwarded |
| `cp` | Copies a file or folder out of or into the machine, as `docker cp` does |
| `ip` | Prints the machine's address |
| `status [-v]` | Shows state, size, workspace and snapshots |
| `start` | Boots, restores a saved or continues a paused machine; waits for SSH |
| `stop` | Shuts the machine down and waits until it is off |
| `save` | Saves the VM's state to disk and stops it (not for containers) |
| `snapshot [SNAP]`, `-u`, `-l`, `-d` | Creates, updates, lists or deletes snapshots (not for containers) |
| `reset [-y] [SNAP]` | Reverts to a snapshot, after listing what is unpushed in the machine (not for containers) |
| `test` | Resets to a snapshot, pushes the branch to an unshared machine, runs `DEVVM_TEST_COMMAND` there |
| `destroy [-y]` | Removes the machine, its disk and snapshots |
| `images [SPEC]` | Lists the short names of the table, or checks SPEC as create would |
| `prune` | Deletes base images and container images nothing uses |
| `setup-dev` | In an ordinary machine: git identity, Claude Code, plugins, OpenSpec, screenshot tools; in an agent machine: the site's enrolment |
| `add-work REMOTE` | In an agent machine from a remote: clones one more work repository |
| `push [--force] [REF]` | Pushes a ref from the host into the checkout of an unshared machine |
| `fetch` | Fetches the machine's branches into the host as `<VM>/*` |
| `<name>` of a project | Any `project_cmd_<name>` of the project's `.devvm/commands.sh` (`devvm:6581-6587`) |

The global option `-n VM` (`--vm VM`) goes before the command (`devvm:736-745`).

Other entry points:

| Entry point | What it does | Source |
|---|---|---|
| `install.sh` | Installs devvm for the user by a link; running it again updates | `install.sh:2-4` |
| `tests/run.sh [SUITE\|FILE...]` | Runs devvm's tests | `tests/run.sh:2-12` |
| `tools/image-entry NAME URL FAMILY OSINFO EOL` | Prints the table line of a dated cloud image, with its sha256 | `tools/image-entry:2-12` |
| `tools/check_private_data.py` | The private-data check: tracked files, `--push=REMOTE`, or `--files FILE...` | `tools/check_private_data.py:3-6` |
| `.githooks/pre-push` | The check before a push | `.githooks/pre-push:2-4` |
| `container/devvm-start` | Inside a container machine: cloud-init's stages, then `sshd` | `container/devvm-start:2-13` |
| `guest/setup-dev.sh` | Inside a machine, run by `devvm setup-dev` | `guest/setup-dev.sh:2-12` |
| Sourcing `devvm` | Gives the functions and settings without running a command (the unit tests) | `devvm:6552-6555` |

## 4. Not looked at

- The unit and e2e test files were not read beyond `tests/run.sh`, `tests/lint.sh` and the
  settings `DEVVM_E2E_*` in `tests/lib.sh:11-14`; a variant that only a test shows is not here.
- Of `devvm`, the parts on shares' repair, snapshots, `cp`, `reset` and the enrolment were
  searched for branches, not read line by line.
