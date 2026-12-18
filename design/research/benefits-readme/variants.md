# devvm: its parts and the axes along which it comes in variants

Read from the code of `upstream/main` at f9c3479 (`devvm`, `install.sh`, `defaults.env`,
`images`, `cloud-init/`, `container/`, `guest/`, `tools/image-entry`, `.devvm/`,
`tests/`, `.github/workflows/`), and from `./devvm --help`. `README.md`, `CLAUDE.md`,
`design/`, issues and pull requests were not read. Not reviewed by a person.

Paths are relative to the repository; `devvm:N` is a line of the script `devvm`.

## What it is made of

| Part | What it is |
|---|---|
| `devvm` | One bash script (6595 lines): every command. Start-up (settings, the machine's name, its backend and kind) runs before the dispatch at `devvm:6557`. |
| `install.sh` | Links `devvm` into `~/.local/bin`, cloning the repository first if not run from a clone; run again, it updates. |
| `defaults.env` | The default of every setting (`DEVVM_*`), with a comment per setting. |
| `images` | Table of the guests known by short name: per name the cloud image (URL, sha256, osinfo, family, end of support) and the container base image (`oci`). |
| `cloud-init/` | Templates of the guest's first boot (`user-data.tmpl`, `meta-data.tmpl`), and Docker's signing key for Rocky guests (`docker-ce-rhel.asc`). |
| `container/` | `Containerfile` and `devvm-start`: the image and the first process of a machine in a container (no systemd; cloud-init's stages, then sshd). |
| `guest/setup-dev.sh` | Runs in the guest for `devvm setup-dev`: git identity, Claude Code, plugins, OpenSpec, screenshot tools. |
| `tools/image-entry` | Maintainer's tool: prints a line of `images` for a dated cloud image, with its checksum. |
| `tools/check_private_data.py` | Check for private data in tracked files and in what a push publishes. |
| `.devvm/` | devvm's own project definition (`config.env`, `provision.sh`): the VM in which devvm is developed, with nested VMs. |
| `tests/` | `run.sh` with the suites `private`, `lint`, `unit`, `e2e`; `unit/` (28 files, no VMs), `e2e/` (`lifecycle.sh`, `shares.sh`, `containers.sh`, real machines). |
| `.github/workflows/tests.yml` | CI on pull requests: lint and unit, unit on five host distributions, e2e with three guests. |
| `.githooks/pre-push` | Private-data check and `tests/run.sh` before a push. |

## Axes

### 1. Backend: where the machine runs

- Values: `libvirt` (a KVM virtual machine), `podman`, `docker` (a container).
- Default: `libvirt` (`defaults.env:33`).
- Chosen at: `create --backend B`, else `DEVVM_BACKEND` (`create_backend`, `devvm:3894-3905`;
  called at `devvm:4462` and, for `create --from`, `devvm:3504`). Fixed for the machine's
  life; later commands find it by asking each backend for the name (`machine_find`,
  `devvm:349-365`; `backend`, `devvm:1590-1597`).
- What differs for a container: no `snapshot`, `reset`, `save`, and `test` only with
  `--no-reset` (`devvm:4794`, `5037`, `5358`, `6085-6086`); no disk size (`devvm:4215`);
  Docker packages are dropped from `DEVVM_PACKAGES` (`devvm:4221-4230`); shared folders are
  bind mounts and volumes are the tool's volumes (`devvm:4253-4259`); `--gpu` is offered
  (axis 6).
- Podman and Docker differ from each other: Podman publishes sshd on `127.0.0.1`, Docker
  gets a network of its own per machine (`devvm:4240-4244`); Podman runs with
  `--userns=keep-id` (`devvm:4247`).
- Which container tools are asked at all: `DEVVM_CONTAINER_TOOLS`, subset of
  `podman docker`, default both, from `site.env` or the environment only
  (`defaults.env:40`, `devvm:885-907`).

### 2. Kind of machine: ordinary or agent machine

- Values: ordinary; agent machine (shares nothing with the workstation, no forwarded SSH
  agent, no git identity, no shared Claude token; `setup-dev` runs the site's enrolment
  instead of `guest/setup-dev.sh`).
- Default: ordinary (`DEVVM_AGENT_DEFAULT` is 0 unless `site.env` says 1, `devvm:1031`).
  `devvm setup` asks, and on a first run Enter answers yes (`devvm:472-475`, `503-512`).
- Chosen at: `create --agent | --no-agent` (`create_kind`, `devvm:4369`), else
  `DEVVM_AGENT_DEFAULT` of `site.env` alone (`devvm:3495-3499`). An agent machine is made
  only with `create --from` (`devvm:4439-4449`). Fixed for life: a mark in libvirt's
  metadata (`vm_mark`, `devvm:193-222`) or the container label `devvm.agent`
  (`container_mark`, `devvm:338-346`).
- Later branches: `setup-dev` (`devvm:6491-6500`), the workspace share forced off
  (`devvm:1067`), bind mounts refused (`devvm:2042-2047`), `add-work` for agent machines only.

### 3. Where the project definition comes from: a checkout or a remote

- Values: the checkout of the current folder (its `.devvm/`, machine named after the
  branch); a Git remote (`create --from REMOTE`, with `-n VM`; the remote's `.devvm/` is
  stored in the pool and the work repository is cloned in the machine only).
- Default: the checkout.
- Chosen at: `--from` among create's arguments (`devvm:957-959`, `4410-4412`,
  `create_from_remote` at `devvm:3463`); afterwards by the stored definition found for
  the machine's name (`devvm:953-955`, `983-995`).
- Forms of a remote: `https://HOST/PATH`, `ssh://[USER@]HOST/PATH`, `USER@HOST:PATH`, an
  absolute path (the last for `--from` only, not `--work`) (`check_remote`,
  `devvm:3286-3297`; `devvm:3521-3526`).

### 4. How the code reaches the machine: shared or pushed

- Values: `DEVVM_SHARE_WORKSPACE=1`, the checkout shared read-write at
  `/workspaces/<folder>`; `0`, no share, commits go with `devvm push` and come back with
  `devvm fetch`.
- Default: `1` (`defaults.env:67`); forced to `0` for a machine made from a remote and
  for an agent machine (`devvm:1061-1067`).
- Chosen at: `plan_mounts`, `devvm:1992`.
- Further mounts, `DEVVM_MOUNTS` in devcontainer syntax: `type=bind` (a host folder,
  optionally `readonly`) or `type=volume` (a folder on the machine's disk, or the
  container tool's volume); default type `bind`, default none (`defaults.env:79`,
  `devvm:2009`, `2041`, `2065`).

### 5. Guest: the distribution in the machine

- Short names (`images:18-23`): `debian:13`, `ubuntu:22.04`, `ubuntu:24.04`,
  `ubuntu:26.04`, `rocky:9`, `rocky:10`. Listed by `devvm images`.
- Other forms of a SPEC (`image_spec`, `devvm:1212-1218`): for libvirt a cloud image's URL
  `https://…qcow2#sha256=HEX&family=debian|ubuntu|el[&osinfo=ID]` (`image_entry`,
  `devvm:1226-1299`); for the container backends an OCI image reference
  `REGISTRY/PATH[:TAG][@sha256:HEX]` (`container_image_entry`, `devvm:4033-4066`). Each
  form is refused by the other kind of backend (`devvm:1230-1232`, `4037-4039`).
- Default: `debian:13` (`defaults.env:49`).
- Chosen at: `create --image SPEC`, else `DEVVM_IMAGE` (`devvm:4409`, `4418-4421`), for a
  machine from a remote the image kept with its definition (`devvm:4452`).
- Family, a derived axis with the values `debian`, `ubuntu`, `el`: from the table or the
  URL (`devvm:1291`), for an OCI reference from the image's `/etc/os-release`
  (`container_family`, `devvm:4071-4082`). It decides the Docker packages behind `@docker`
  (`devvm:1354-1362`), the administrators' group (`devvm:1364-1366`), Docker CE's
  repository and a possible restart on `el` (`devvm:3084-3109`, `1372-1389`), the package
  tool and init program in the container image (`container/Containerfile:15-33`), and the
  packages of the screenshot tools (`guest/setup-dev.sh:69-100`; Rocky 10 has no Xvfb or
  xdotool, `guest/setup-dev.sh:93-95`).
- Architecture: only amd64 appears (the image URLs in `images`, Node.js `linux-x64` at
  `guest/setup-dev.sh:129`, `qemu-system-x86` at `devvm:67-73`); the code has no branch on
  the architecture.

### 6. GPU

- Values: none; `--gpu`, the host's NVIDIA GPUs (all of them).
- Default: none.
- Chosen at: `create --gpu` (`devvm:4425`, `3474`). Container backends only; refused for
  libvirt (`devvm:4402-4406`, `4467`). Docker gets `--gpus all`, Podman
  `--device nvidia.com/gpu=all`, each after a check of the host's NVIDIA Container
  Toolkit (`container_gpu_args`, `devvm:4108-4132`).

### 7. Parts that `setup-dev` installs (ordinary machine)

- Values: any subset of `git`, `screenshots`, `claude`, `kaizen`, `mattpocock`,
  `openspec` (`devvm:6355`); `kaizen` and `mattpocock` need `claude` (`devvm:6356`). The
  names `default` and `all` stand for the whole set.
- Default: all six (`defaults.env:92`, empty means every part).
- Chosen at: `DEVVM_SETUP_DEV_PARTS`, then `setup-dev --parts LIST` with `-NAME`,
  `+NAME` or bare names (`setup_dev_parts`, `devvm:6367-6438`; acted on in
  `guest/setup-dev.sh:17-25`).
- Optional with it: a Claude Code token passed from the host,
  `DEVVM_CLAUDE_TOKEN_FILE`, default none (`defaults.env:84`, `devvm:6516-6535`).
- On an agent machine instead: the site's enrolment, named by
  `DEVVM_ENROL_REMOTE|COMMIT|SCRIPT|PARAMS` of `site.env` or the options `--enrol-*`, with
  `--claude-token-file` (`devvm:1037-1045`, `6124-6145`, `6477-6483`).

### 8. Host: what the code finds at run time

- Host family, from `/etc/os-release`: `ubuntu`, `debian`, `el`, or unknown (treated as
  Debian in hints) (`host_family`, `devvm:54-62`). It changes the install line
  (`devvm:65-75`, Ubuntu 22.04 without the package virtiofsd), QEMU's user (`devvm:77-79`)
  and how to start libvirt (`devvm:138-145`).
- libvirt present or not: without its prerequisites but with Podman or Docker installed,
  devvm runs with containers only (`devvm:831-840`; `setup` likewise, `devvm:460-468`).
- Which libvirt: `DEVVM_LIBVIRT_URI`, default `qemu:///system` (`defaults.env:42`);
  another URI such as a session libvirt changes who serves shared folders (below) and
  skips the pool check (`devvm:4496`).
- Who serves shared folders of a VM: devvm's own virtiofsd as the user, on
  `qemu:///system`, not as root, with virtiofsd that has `--translate-uid`,
  `--migration-on-error` and `--readonly`; else libvirt's virtiofsd, with a warning
  (`own_virtiofsd`, `devvm:2255-2266`; used at `devvm:4514-4538`).
- Live snapshot of a running VM with a shared folder: taken where QEMU and virtiofsd
  support it, else refused with the commands to take it while the VM is off
  (`snapshot_take`, `devvm:4866-4884`).
- Container tool's id mapping: rootless Podman, or Docker with rootless or userns-remap,
  may share a folder writable; otherwise a writable share is refused
  (`ids_unmapped_reason`, `devvm:2159-2174`; `devvm:4200-4206`).
- AppArmor: a check for the rule that lets QEMU reach devvm's sockets, switched off with
  `DEVVM_APPARMOR_CHECK=0`, default 1 (`defaults.env:28`, `devvm:2375-2380`). SELinux
  enforcing: a hint to label the pool (`devvm:104-110`).
- Run with or without `sudo`: files and SSH stay the invoking user's (`devvm:16-24`).

### 9. Settings: four layers

- Order, each overriding the one before: `defaults.env` < `~/.config/devvm/site.env`
  (written by `devvm setup`) < the project's `.devvm/config.env` < the environment
  (`devvm:4-8`, `874-884`, `1001-1007`).
- Exceptions: `DEVVM_MAX_VCPUS|RAM_MB|DISK_GB` cannot be raised by a project
  (`devvm:1000-1006`); `DEVVM_SSH_FORWARD_AGENT`, `DEVVM_AGENT_ACCOUNT`,
  `DEVVM_AGENT_DEFAULT` and `DEVVM_ENROL_*` count from `site.env` alone
  (`devvm:1027-1045`); `DEVVM_CONTAINER_TOOLS` from `site.env` or the environment
  (`devvm:889`).
- Size: `DEVVM_VCPUS=8`, `DEVVM_RAM_MB=16384`, `DEVVM_DISK_GB=80` (`defaults.env:11-13`),
  asked again by `create` at a terminal (`create_size`, `devvm:1653-1708`), limits empty by
  default (`defaults.env:17-19`).
- Other switches: `DEVVM_SSH_FORWARD_AGENT` 0|1, default 0 (`defaults.env:23`);
  `DEVVM_NEXT_HINTS` 1|0, default 1 (`defaults.env:103`); `DEVVM_NETWORK=default`,
  `DEVVM_VM_USER=dev`, `DEVVM_WORKSPACE_ROOT=/workspaces`, `DEVVM_PACKAGES="git curl
  ca-certificates @docker"`, `DEVVM_TEST_COMMAND` empty (`defaults.env:43-97`).
- Which machine a command acts on, first match: `-n VM`, `DEVVM_VM_NAME` in the
  environment, `devvm use VM` for this checkout, `DEVVM_VM_NAME` in the settings,
  `<prefix><branch>` (`devvm:1076-1106`).

### 10. Project extensions

- `.devvm/config.env` (settings), `.devvm/provision.sh` (runs once in a new machine as
  its user, `devvm:3110-3125`), `.devvm/commands.sh` (functions `project_cmd_<name>`
  become commands, with lines in `PROJECT_USAGE`; `devvm:1436-1460`, dispatched at
  `devvm:6581-6587`). All optional; none is read for an agent machine's current folder
  (`devvm:983-995`).

### 11. Installation

- From a clone (links that clone) or by cloning into `DEVVM_INSTALL_DIR`, default
  `~/.local/share/devvm`; link in `DEVVM_BIN_DIR`, default `~/.local/bin`; source
  `DEVVM_GIT_URL` (`install.sh:13-24`). A clone on a branch is pulled, one at a tag or
  commit stays fixed (`install.sh:28-30`, `devvm:783-791`). `devvm --version` says release
  (on `stable` of origin) or candidate (`devvm:801-818`).

### 12. Tests and CI

- Suites of `tests/run.sh`: `private`, `lint`, `unit`, `e2e`, `all`, or a file; default
  `private lint unit` (`tests/run.sh:24-27`).
- CI matrices (`.github/workflows/tests.yml`): unit tests in host containers
  `debian:13`, `ubuntu:22.04`, `ubuntu:26.04`, `rockylinux/rockylinux:9`,
  `rockylinux/rockylinux:10` (line 38); e2e on `ubuntu-26.04` with the guests
  `debian:13`, `ubuntu:24.04`, `rocky:9` (line 71), with libvirt, Podman and Docker
  installed (lines 85-105). Lint and unit on `ubuntu-24.04` (line 14).
- e2e settings: `DEVVM_E2E_POOL_DIR`, `DEVVM_E2E_REQUIRED`, `DEVVM_E2E_IMAGE`
  (`tests/lib.sh:11-14`).

## Commands and entry points

Commands of `devvm` (dispatch at `devvm:820-826` and `devvm:6557-6595`); the global
option `-n VM` / `--vm VM` goes before the command (`devvm:738-745`).

| Command | What it does |
|---|---|
| `setup` | Asks for the pool folder, the SSH public key and the agent default, and writes `~/.config/devvm/site.env`. |
| `init` | Writes `.devvm/config.env` for the project. |
| `update` | Updates devvm itself (`git pull --ff-only` in its clone). |
| `version` | Prints `git describe` of devvm's clone. |
| `--version` | Prints the commit, its date and whether it is a release. |
| `help`, `-h`, `--help` | The usage text. |
| `ls` | Lists every machine on the host with its backend. |
| `use [VM\|--clear]` | Sets, shows or clears the machine of this checkout. |
| `create` | Makes and starts the machine of this checkout, waits, takes the snapshot "clean" (options `--no-wait`, `--no-agent`, `--image`, `--backend`, `--gpu`). |
| `create --from REMOTE` | With `-n VM`: a machine from a Git remote, without a checkout here (options `--commit`, `--work`, `--branch`, `-y`, `--trust-unread-definition`, `--agent`). |
| `wait` | Waits until cloud-init and the project's provisioning have finished. |
| `ssh [CMD...]` | Logs in, or runs CMD, in the workspace. |
| `cp` | Copies a file or folder into or out of the machine. |
| `ip` | Prints the machine's address. |
| `status [-v]` | Shows state, size, workspace and snapshots. |
| `start` | Boots, restores or continues the machine and waits for SSH. |
| `stop` | Shuts it down. |
| `save` | Saves a VM's state to disk and stops it. |
| `snapshot [-u\|-l\|-d] [SNAP]` | Creates, updates, lists or deletes snapshots of a VM (default name `clean`). |
| `reset [-y] [SNAP]` | Reverts a VM to a snapshot, after listing what is unpushed in it. |
| `test [ARGS...]` | Resets the VM, then runs `DEVVM_TEST_COMMAND` in the checkout there. |
| `destroy [-y]` | Removes the machine with its disk and snapshots. |
| `images [SPEC]` | Lists the short names, or checks a SPEC without making anything. |
| `prune` | Deletes base images and container images that nothing uses. |
| `setup-dev` | Installs the development tools in an ordinary machine, or runs the site's enrolment in an agent machine. |
| `add-work REMOTE` | Clones one more work repository into an agent machine made from a remote. |
| `push [--force] [REF]` | Pushes a ref from the host to the checkout in an unshared machine. |
| `fetch` | Fetches the machine's branches into the host repository. |
| `<name>` of the project | A function `project_cmd_<name>` from `.devvm/commands.sh`. |

Other entry points:

| Entry point | What it does |
|---|---|
| `install.sh` | Installs or updates devvm for the current user. |
| `tools/image-entry NAME URL FAMILY OSINFO EOL` | Prints a line for the table `images`. |
| `tools/check_private_data.py` | Checks tracked files (or `--push=REMOTE`, `--files`) for private data. |
| `tests/run.sh [SUITE\|FILE...]` | Runs the tests. |
| `guest/setup-dev.sh` | In the guest, called by `devvm setup-dev`. |
| `container/devvm-start` | First process of a machine in a container. |
| `.devvm/provision.sh` | In devvm's own development VM: makes it a devvm host. |
| `.githooks/pre-push` | Checks before a push. |
