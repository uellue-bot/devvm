# devvm: what it is made of and its variants, from the code alone

Read: `devvm` (6595 lines of bash), `install.sh`, `defaults.env`, `images`, `cloud-init/`,
`container/`, `guest/setup-dev.sh`, `tools/`, `.github/workflows/tests.yml`, `tests/run.sh`
and the headers of the e2e tests. Not read: `README.md`, `CLAUDE.md`, `design/`, issues,
pull requests. Ran `./devvm --help` and `./devvm images`. Line numbers are of the worktree
`/home/dev/devvm/.worktrees/why-c` as it stands.

## 1. What it is made of

| Part | What it is |
| --- | --- |
| `devvm` | One bash script, the whole command. Sourceable without running a command (`devvm:6554`), which the unit tests use. |
| `install.sh` | POSIX sh. Links `devvm` into `DEVVM_BIN_DIR` (default `~/.local/bin`); from a clone it links that clone, otherwise it clones `DEVVM_GIT_URL` into `DEVVM_INSTALL_DIR` (default `~/.local/share/devvm`); run again, it does `git pull --ff-only`. |
| `defaults.env` | Generic defaults of every `DEVVM_*` setting. |
| `images` | Table of the guests known by short name (6 lines), each pinned to a dated build with sha256. |
| `cloud-init/user-data.tmpl`, `meta-data.tmpl` | The seed of the guest (user, groups, hostname, SSH key; placeholders `@VM_NAME@`, `@VM_USER@`, `@VM_UID@`, `@VM_GID@`, `@ADMIN_GROUP@`, `@SSH_PUBKEY@`); `devvm` appends packages, mounts, provisioning and the host key (`user_data_extra`, `devvm:3086`). |
| `cloud-init/docker-ce-rhel.asc` | Docker's signing key, for Docker CE on el guests. |
| `container/Containerfile`, `container/devvm-start` | The container backends' machine: a distribution's own image plus tini/catatonit, sshd, cloud-init, no systemd; `devvm-start` runs cloud-init's stages and then sshd. |
| `guest/setup-dev.sh` | Runs in the guest for `setup-dev`: git identity, screenshot tools, Claude Code, kaizen plugin, Matt Pocock's skills, OpenSpec (with Node.js). |
| `tools/image-entry` | Prints a new line for `images`. `tools/check_private_data.py`: check of tracked files for private data. |
| `.devvm/config.env`, `.devvm/provision.sh` | devvm's own project definition (turns its VM into a devvm host for nested KVM). Example of the project mechanism in section 5. |
| `.githooks/`, `.github/workflows/tests.yml` | Hooks and the continuous integration. |
| `tests/` | `run.sh` (tiers `private`, `lint`, `unit`, `e2e`, `all`), `lint.sh`, `lib.sh`, `pty_drive.py`, `unit/*.sh` (28 files), `e2e/{lifecycle,shares,containers}.sh`. |

Host platform: x86-64 only in the code (`qemu-system-x86` in the package lines,
`devvm:67-73`; all `images` URLs are amd64/x86_64 builds). No branch on the CPU
architecture was found (`grep` for aarch64, arm64, `uname -m` finds none).

## 2. Axes of variants

### A. Backend (where the machine runs)

- Values: `libvirt` (a KVM VM), `podman`, `docker` (a container).
- Default: `libvirt` (`defaults.env:42` `DEVVM_BACKEND=libvirt`; fallback in code
  `devvm:3895`).
- Chosen at `create` only, fixed for the machine's life: `--backend` option or
  `DEVVM_BACKEND` (`create_backend`, `devvm:3894-3906`; `cmd_create` `devvm:4408`, dispatch
  `devvm:4454-4466`). A machine made `create --from` takes the backend recorded in its
  stored definition, not the remote's `.devvm/`. Later commands look up the backend by the
  machine's name (`backend()` `devvm:1590`, `machine_find`).
- Which tools are asked: `DEVVM_CONTAINER_TOOLS="podman docker"` (default
  `defaults.env:50`; read from `site.env` or the environment only, `devvm:885-911`).
  Libvirt is left out of the checks where `prerequisites_missing` and a container tool is
  installed (`LIBVIRT_OFF`, `devvm:834-845`).
- Consequences, from the code: containers refuse `snapshot`, `reset`, `save`,
  `test` with reset (`container_refuse`, `devvm:4794`, `5037`, `5358`, `6086`); `--gpu`
  only for containers (`devvm:4404`, `4109-4131`); a machine name is unique across the
  backends (`create_name_free`, `devvm:3908`).

### B. Guest (the machine's operating system)

- Values (short names of `images`): `debian:13`, `ubuntu:22.04`, `ubuntu:24.04`,
  `ubuntu:26.04`, `rocky:9`, `rocky:10`. Libvirt additionally takes a cloud image's URL,
  `https://...qcow2#sha256=HEX&family=debian|ubuntu|el[&osinfo=ID]` (`image_entry`,
  `devvm:1225-1290`). Containers additionally take an OCI reference such as
  `docker.io/library/debian:13` and refuse a URL (`container_image_entry`, `devvm:4033`).
- Default: `debian:13` (`defaults.env:61` `DEVVM_IMAGE`).
- Chosen at `create` only: `--image SPEC`, else `DEVVM_IMAGE` (`devvm:4448-4470`;
  `create --from` keeps the spec with the stored definition, `devvm:3506`).
- Each entry has `url`, `sha256`, `osinfo`, `family`, `eol` (libvirt) and `oci`
  (containers) (`images:1-20`); unknown keys are ignored.
- Sub-axis, family (`debian`, `ubuntu`, `el`), which the code branches on: Docker packages
  for `@docker` (`image_docker_packages`, `devvm:1354-1363`: ubuntu docker.io +
  docker-compose-v2; el Docker CE from Docker's repository with the bundled key; debian
  docker.io + docker-compose), the administrators' group `sudo` or `wheel`
  (`image_admin_group`, `devvm:1365`), a restart of an el guest that needs one
  (`image_restart_if_needed`, `devvm:1373`), the package tool of `setup-dev`
  (`guest/setup-dev.sh:63-100`: apt for Debian/Ubuntu, dnf with EPEL/CRB for el; Rocky 10
  has no Xvfb or xdotool, the script says so), `tini` or `catatonit` and apt/dnf in the
  container image (`container/Containerfile:8-25`).

### C. Kind of machine: ordinary or agent machine

- Values: ordinary (default), agent machine.
- Default: ordinary; `DEVVM_AGENT_DEFAULT=1` in `site.env` makes agent the default
  (`devvm:1031`, read from `site.env` alone; `devvm:3493-3499`).
- Chosen at `create`: `--agent` / `--no-agent` (`create_kind`, `devvm:4369`; not both).
  The mark is stored with the machine (`VM_MARK`, `write_mark`; `devvm:1125-1160`).
- An agent machine is made `create --from REMOTE` only (`devvm:4436-4446`), shares
  nothing (`DEVVM_SHARE_WORKSPACE=0` forced, `devvm:1063-1067`), gets no git identity, no
  forwarded agent, no shared Claude token; `ssh` never forwards an agent; `setup-dev`
  runs the site's enrolment instead of the parts (`DEVVM_ENROL_REMOTE`,
  `DEVVM_ENROL_COMMIT`, `DEVVM_ENROL_SCRIPT`, `DEVVM_ENROL_PARAMS`, site.env or
  `setup-dev --enrol-*` only; `devvm:1033-1046`); `add-work` adds checkouts
  (`devvm:3722`). `DEVVM_AGENT_ACCOUNT` (site.env) names the account agent machines work
  as and makes `create --from` say when a remote belongs to it.

### D. Source of the project: this checkout or a remote

- Values: `create` from the current git checkout (default); `create --from REMOTE
  [--commit REV] [--work REMOTE] [--branch BRANCH]` with `-n VM`, no checkout needed
  (`devvm:3467-3510`).
- With `--from`, the remote's `.devvm/` runs on the workstation, so devvm asks for trust
  once and again when it changed (`devvm:3251-3340`); `-y` and
  `--trust-unread-definition` answer in advance. The work repository is cloned in the VM
  only; the definition is stored beside the disk (`NAME.definition`).

### E. How the project's files reach the machine

- Values: shared checkout (default), no share with push/fetch, extra mounts.
- Default: `DEVVM_SHARE_WORKSPACE=1`, the checkout shared read-write (virtiofs) at
  `DEVVM_WORKSPACE_ROOT/<folder>`, default `/workspaces` (`defaults.env:79-81`; mounts
  built in `devvm:1945-2050`).
- `DEVVM_SHARE_WORKSPACE=0`: no share; `push [--force] [REF]` sends commits into
  `~/DEVVM_VM_REPO` (default: repository name) and `fetch` brings the VM's branches back as
  `<vm>/*` (`cmd_push` `devvm:5614`, `cmd_fetch` `devvm:5658`). Forced for agent machines.
- `DEVVM_MOUNTS`: entries in devcontainer syntax, `source=...,target=...[,type=bind|volume]
  [,readonly]` (`devvm:2009-2045`); `bind` is a virtiofs share of a host folder, `volume` a
  folder on the VM's disk. Fixed at create.
- Sub-axis, who runs virtiofsd (libvirt backend): devvm itself as the user, on
  `qemu:///system`, for a non-root user, with virtiofsd 1.13 or later; otherwise libvirt
  runs it as root with a warning (`own_virtiofsd`, `devvm:2255-2275`). The unit tests
  override it (`OWN_VIRTIOFSD`).
- `DEVVM_APPARMOR_CHECK=1` (default) checks for the AppArmor rule for the sockets;
  `0` skips it (`defaults.env`).

### F. Resources and limits

- `DEVVM_VCPUS=8`, `DEVVM_RAM_MB=16384`, `DEVVM_DISK_GB=80` (`defaults.env:14-16`); applied
  at `create` (`--vcpus`, `--memory`, qemu-img disk, `devvm:4590-4610`; for containers
  `--cpus`, `--memory`, `devvm:4234`).
- Upper limits `DEVVM_MAX_VCPUS`, `DEVVM_MAX_RAM_MB`, `DEVVM_MAX_DISK_GB`, empty by
  default; from `site.env` or the environment only, a project cannot raise them
  (`devvm:1631`).
- `--gpu` (containers only): Podman with a CDI specification `nvidia.com/gpu=all`, Docker
  with the `nvidia` runtime (`devvm:4109-4131`); a libvirt machine refuses it (`devvm:4404`).

### G. Libvirt connection and network

- `DEVVM_LIBVIRT_URI`, default `qemu:///system`; `DEVVM_NETWORK`, default `default`
  (`defaults.env:57-58`). `qemu:///session` is possible (the code treats it as the case in
  which libvirt runs virtiofsd as the user, `devvm:2255`). `DEVVM_POOL_DIR` (from
  `site.env`, asked by `setup`; default `/var/lib/libvirt/images/devvm`, or
  `~/.local/state/devvm` where libvirt is absent, `devvm:456-460`) holds base images,
  disks, host keys, definitions.

### H. Host operating system (prerequisite lines and helper names)

- `host_family` from `/etc/os-release`: `ubuntu`, `debian`, `el` (rhel/fedora-like)
  (`devvm:53-60`). It changes the install line printed for missing packages (`devvm:65-74`;
  Ubuntu 22.04 has no virtiofsd package) and the QEMU user: `qemu` on el, `libvirt-qemu`
  elsewhere (`devvm:77`).
- The tests run in a host of each family (section 4).

### I. Which parts `setup-dev` installs (ordinary machines)

- Values: `git`, `screenshots`, `claude`, `kaizen`, `mattpocock`, `openspec`
  (`SETUP_DEV_ALL`, `devvm:6355`); `kaizen` and `mattpocock` need `claude`
  (`SETUP_DEV_NEEDS`, `devvm:6356`).
- Default: all six (`DEVVM_SETUP_DEV_PARTS` empty = every part, `defaults.env:96`;
  `guest/setup-dev.sh:17`).
- Chosen: `DEVVM_SETUP_DEV_PARTS` then `--parts LIST`, the latter read last; `-NAME`,
  `+NAME`, bare names (only those), and the sets `default` and `all` (`devvm:6360-6470`).
  A project may extend the list. Not used on an agent machine.
- Claude token: `DEVVM_CLAUDE_TOKEN_FILE` (site.env, opt-in) passes a file on stdin
  (`devvm:6525-6535`); `setup-dev --claude-token-file FILE` on an agent machine.

### J. Access and output switches

- `DEVVM_SSH_FORWARD_AGENT` (default `0`; `1` allows `ssh -A` with a warning; site.env
  only; never into an agent machine) (`devvm:1026`).
- `DEVVM_VM_NAME`, `DEVVM_VM_PREFIX` and `-n/--vm`, `devvm use`: which machine a command
  acts on; default `<prefix><branch>` of the checkout (`devvm:1080-1100`, `branch_vm`).
  Precedence in the code: option, environment, `use` file, settings, branch.
- `DEVVM_VM_USER` (default `dev`, gets the host user's uid/gid, `devvm:1103`).
- `DEVVM_PACKAGES` (default `git curl ca-certificates @docker`), by the guest's own names.
- `DEVVM_TEST_COMMAND` (empty), used by `devvm test`.
- `DEVVM_NEXT_HINTS` (default `1`; `0` hides the "Next:" lines for a caller that runs the
  next step itself).

### K. Settings files (layering, not a variant of the machine)

- Order, each overriding the previous (`devvm:4-8`): `defaults.env` next to the script,
  `~/.config/devvm/site.env` (written by `setup`), the project's `.devvm/config.env`
  (written by `init`), the environment. Lines read from `site.env` alone: `DEVVM_MAX_*`,
  `DEVVM_SSH_FORWARD_AGENT`, `DEVVM_AGENT_DEFAULT`, `DEVVM_AGENT_ACCOUNT`,
  `DEVVM_ENROL_*`, `DEVVM_CONTAINER_TOOLS` (or the environment), `DEVVM_CLAUDE_TOKEN_FILE`
  for the agent-machine warning.
- Project extensions: `.devvm/provision.sh` runs as the VM user at create;
  `.devvm/commands.sh` defines `project_cmd_<name>` functions that become further commands
  (`devvm:1436-1460`, dispatch `devvm:6578`); withheld for agent machines and unread
  definitions.

## 3. Commands and entry points

Entry points: `devvm` (the command, `-n VM` / `--vm VM` before the command),
`install.sh`, `tools/image-entry`, `tools/check_private_data.py`, `tests/run.sh`,
`.githooks/`. Dispatch of the commands: `devvm:6556-6595`.

| Command | One line |
| --- | --- |
| `setup` | Ask and write `~/.config/devvm/site.env` (pool, SSH key, agent default and account). |
| `init` | Write `.devvm/config.env` for the project. |
| `update` | Update devvm itself (`git pull` in its clone). |
| `version`, `--version` | Print devvm's version (`git describe`); the commit, its date, and whether it is on `stable` of origin. |
| `help`, `-h`, `--help` | Print the usage. |
| `ls` | List every machine on the host with its backend. |
| `use [VM\|--clear]` | Set (or show, or clear) the VM of this checkout instead of the one named after the branch. |
| `create` | Download and verify the base image, make and start the machine, share the checkout, wait, take snapshot `clean`. Options `--no-wait`, `--no-agent`, `--agent`, `--image`, `--backend`, `--gpu`, `--from` (with `--commit`, `--work`, `--branch`, `-y`, `--trust-unread-definition`). |
| `wait` | Wait until cloud-init and the project's provisioning have finished. |
| `ssh [CMD...]` | Log in or run CMD, in the workspace; forwards no agent, X11 or local command. |
| `cp VM:SRC DEST` / `cp SRC VM:DEST` | Copy a file or folder in or out, as `docker cp` does. |
| `ip` | Print the machine's address. |
| `status [-v]` | Show state, size, workspace, snapshots (agent machines: also enrolment values). |
| `start`, `stop` | Boot or restore (and wait for SSH); shut down and wait. |
| `save` | Save the state to disk and stop (libvirt only). |
| `snapshot [SNAP]`, `-u`, `-l`, `-d` | Create, update, list, delete snapshots (libvirt only). |
| `reset [-y] [SNAP]` | Revert to a snapshot (default `clean`), first listing what is unpushed in the VM (libvirt only). |
| `test [-y] [--no-reset] [--snapshot SNAP] [--] [ARGS]` | Reset, push the branch to an unshared VM, run `DEVVM_TEST_COMMAND` in the checkout; exits with its status. |
| `destroy [-y]` | Remove the machine, its disk and snapshots. |
| `images [SPEC]` | List the short names, or check a SPEC and say what it names; downloads nothing. |
| `prune` | Delete base images and devvm's container images that nothing uses. |
| `setup-dev` | Ordinary machine: copy git identity, install Claude Code, kaizen, Matt Pocock's skills, OpenSpec, screenshot tools (see axis I). Agent machine: run the site's enrolment. |
| `add-work REMOTE [--branch B]` | Agent machine made with `create --from`: clone one more work repository. |
| `push [--force] [REF]`, `fetch` | Only for machines without the share: send commits in, bring the VM's branches back. |
| project commands | Whatever `.devvm/commands.sh` defines. |

## 4. Continuous integration (`.github/workflows/tests.yml`)

Triggers: pull request, manual dispatch. Three jobs:

- `lint-unit` on `ubuntu-24.04`: `tests/run.sh private lint unit` (libvirt tests skip).
- `unit-hosts`, matrix `image` over containers: `debian:13`, `ubuntu:22.04`,
  `ubuntu:26.04`, `rockylinux/rockylinux:9`, `rockylinux/rockylinux:10`; the unit tests as
  an ordinary user with apt or dnf (host-family axis H).
- `e2e` on `ubuntu-26.04` with KVM, matrix `image` over `debian:13`, `ubuntu:24.04`,
  `rocky:9` (one guest of each family; axis B), with libvirt, virtiofsd, Podman and Docker
  installed, so that `tests/e2e/containers.sh` covers both container backends; the unit
  tests run once there, with `debian:13`.

Test switches: `DEVVM_E2E_IMAGE` (a SPEC, default `debian:13`), `DEVVM_E2E_POOL_DIR`,
`DEVVM_E2E_REQUIRED` (a missing prerequisite fails instead of skips) (`tests/e2e/lifecycle.sh`),
`TESTS_JOBS` (parallelism, default 4, `tests/run.sh`).

## 5. Not found, or not checked

- No plugin registry, no Python or other entry-point mechanism, no optional dependencies
  or extras (devvm is bash; the only Python files are `tools/check_private_data.py` and
  `tests/pty_drive.py`). The extension mechanism is the project's `.devvm/commands.sh` and
  `.devvm/provision.sh`.
- No editions or plans.
- No other architecture than x86-64.
- Not read in detail: how `DEVVM_MOUNTS` is handled for containers (sections
  `devvm:4169-4350`), and the exact `create --from` trust flow beyond the lines cited.
- `./devvm --help` printed the usage of this worktree; `./devvm images` printed the six
  names above. Nothing else was run.
