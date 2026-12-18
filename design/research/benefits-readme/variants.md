# What devvm is made of, and where it comes in variants (step 5)

Not reviewed by a person. Written by a sub-agent from the code alone, in the worktree
`/home/dev/devvm/.worktrees/why-b`: `README.md`, `CLAUDE.md`, `design/`, issues and pull
requests were not read. Commands run: `./devvm --help` (output quoted below where used),
`grep`/`sed` over the files. Line numbers are of the files as they are in this worktree.

## Summary for people

devvm is one Bash script (`devvm`, 6595 lines) with a settings file, a table of guest images,
an installer, a guest-side setup script, a container image recipe and cloud-init templates.
It comes in variants along these axes:

| Axis | Values | Default | Chosen at |
|---|---|---|---|
| Backend (where the machine runs) | libvirt, podman, docker | libvirt | `devvm:3893-3906` (`create --backend`, `DEVVM_BACKEND`) |
| Kind of machine | ordinary, agent | ordinary (`DEVVM_AGENT_DEFAULT=0`) | `devvm:4430-4450`, `devvm:3494-3499` |
| Guest image | debian:13, ubuntu:22.04, ubuntu:24.04, ubuntu:26.04, rocky:9, rocky:10; or a URL (libvirt) / OCI reference (containers) | debian:13 | `images`, `defaults.env:49`, `devvm:1212-1299`, `devvm:4033-4064` |
| Guest family | debian, ubuntu, el | from the image entry | `devvm:1291`, `devvm:1353-1366`, `guest/setup-dev.sh:67-99`, `container/Containerfile:15-33` |
| Host family | debian, ubuntu, el, other | from `/etc/os-release` | `devvm:54-79` |
| Workspace access | shared folder (virtiofs), push/fetch | shared (`DEVVM_SHARE_WORKSPACE=1`) | `defaults.env:67`, `devvm:1063-1067`, `devvm:4450` |
| setup-dev parts (ordinary machine) | git, screenshots, claude, kaizen, mattpocock, openspec | all | `devvm:6355-6357`, `devvm:6358-6420` |
| setup-dev on an agent machine | the site's enrolment (remote, commit, script, params) | none; must be named | `devvm:1031-1050`, `devvm:6136-6152` |
| GPU | none, NVIDIA (containers only) | none | `devvm:4107-4131`, `devvm:4402-4405` |
| Container tools asked | podman, docker, both, none | "podman docker" | `defaults.env:40`, `devvm:885-905` |
| libvirt connection | any URI; qemu:///system behaves differently from a session URI | qemu:///system | `defaults.env:42`, `devvm:2217-2262`, `devvm:4495` |
| How devvm is run | as a user in group libvirt, as root, under sudo | as the user | `devvm:15-31` |
| Project extensions | `.devvm/config.env`, `.devvm/provision.sh`, `.devvm/commands.sh` | none | `devvm:1-8`, `devvm:996-1001`, `devvm:1436-1460`, `devvm:3109-3110` |
| Version channel | release (on stable), candidate, unknown | none | `devvm:796-817` |
| Tests | private, lint, unit, e2e, all; CI matrix of host and guest distributions | private lint unit | `tests/run.sh:24-80`, `.github/workflows/tests.yml:36-38,69-71` |

## Part for agents: the parts of the repository

- `devvm` (Bash): the command. Header `devvm:2`: "disposable libvirt/KVM development VMs, one per git branch or worktree". Settings order `devvm:4-8`: `defaults.env` < `~/.config/devvm/site.env` < the project's `.devvm/config.env` < environment; the site's `DEVVM_MAX_*` cannot be raised by a project (`devvm:994-1002`).
- `install.sh`: links `devvm` into `DEVVM_BIN_DIR` (default `~/.local/bin`); run from a clone links that clone, otherwise clones into `DEVVM_INSTALL_DIR` (default `~/.local/share/devvm`) from `DEVVM_GIT_URL` (default `https://github.com/modama-rdm/devvm`); a second run pulls (`install.sh:9-30`).
- `defaults.env`: the generic defaults (listed per axis below).
- `images`: the table of guests by short name, with keys `url sha256 osinfo family eol` for libvirt and `oci` for containers (`images:1-20`).
- `guest/setup-dev.sh`: runs in the machine for `devvm setup-dev` on an ordinary machine: git identity, Claude Code, kaizen plugin, Matt Pocock's skills, OpenSpec with Node.js, screenshot tools (`guest/setup-dev.sh:1-12`).
- `container/Containerfile`, `container/devvm-start`: the image of a machine in a container, built on the distribution's image; no systemd, tini or catatonit as PID 1, cloud-init stages then sshd (`container/Containerfile:1-12`, `container/devvm-start:1-13`).
- `cloud-init/user-data.tmpl`, `cloud-init/meta-data.tmpl`: the cloud-init seed; `cloud-init/docker-ce-rhel.asc`: Docker's RHEL repository key shipped with devvm (`devvm:1205-1210`).
- `tools/image-entry`: prints a line of `images` for a dated cloud image build, with its sha256 from the distribution's checksum file (`tools/image-entry:2-12`).
- `tools/check_private_data.py`: refuses tokens, private keys, private IPv4 addresses and denylisted text; modes: all tracked files, `--push=REMOTE`, `--files FILE...` (`tools/check_private_data.py:1-12`).
- `.githooks/pre-push`: runs the private-data check of a push, then `tests/run.sh` (`.githooks/pre-push:1-14`).
- `.devvm/config.env`, `.devvm/provision.sh`: devvm's own project settings: VM prefix `devvm-`, extra packages for nested libvirt, `DEVVM_TEST_COMMAND=./tests/run.sh`; `provision.sh` turns the VM into a devvm host for nested VMs (`.devvm/config.env:1-17`, `.devvm/provision.sh:2-3`).
- `.github/workflows/tests.yml`: CI on pull requests and manual dispatch only (`tests.yml:5-7`).
- `tests/`: `run.sh` (suites), `lint.sh`, `lib.sh`, `pty_drive.py`, `check_private_data_test.py`, 28 files in `tests/unit/`, 3 in `tests/e2e/` (`containers.sh`, `lifecycle.sh`, `shares.sh`).

## Entry points

### Commands of `devvm` (dispatch `devvm:820-826` for those without settings, `devvm:6557-6594` for the rest)

From `./devvm --help` (usage text `devvm:1462-1570`):

- `setup`: write the site settings to `~/.config/devvm/site.env` (pool, SSH key, agent default, agent account; `devvm:446-700`).
- `init`: create `.devvm/config.env` for the project (`devvm:701`).
- `update`: `git pull --ff-only` in devvm's clone; nothing at a fixed version (`devvm:783-791`).
- `version`: `git describe` of the clone (`devvm:792-795`).
- `--version`: the commit, its date, and whether it is a release (on stable of origin) (`devvm:796-817`).
- `help`, `-h`, `--help`: the usage.
- `ls`: every machine on the host with its backend; `*` marks this checkout's.
- `use [VM|--clear]`: set or show the VM of this checkout instead of the branch's.
- `create [...]`: download the base image, create and start the machine, wait, take snapshot `clean`; options `--no-wait --agent --no-agent --image SPEC --backend B --gpu`.
- `create --from REMOTE [...]`: a machine from a Git remote without a checkout here, after asking whether its `.devvm/` is trusted; `--commit --work --branch -y --trust-unread-definition`.
- `wait`: until cloud-init and the project's provisioning have finished.
- `ssh [CMD...]`: log in or run a command in the workspace; `-A` only with `DEVVM_SSH_FORWARD_AGENT=1`, never into an agent machine (`devvm:1794`, `devvm:1868-1869`).
- `cp`: copy files into or out of the machine, as `docker cp` does.
- `ip`: the machine's address.
- `status [-v]`: state, size, workspace, snapshots.
- `start`, `stop`, `save`: boot or restore; shut down; save state to disk (`save` refused for containers, `devvm:5358`).
- `snapshot [SNAP] | -u | -l | -d`: create, update, list, delete snapshots (refused for containers, `devvm:4794`).
- `reset [-y] [SNAP]`: revert to a snapshot after listing unpushed work (refused for containers, `devvm:5037`).
- `test [...]`: reset, push the branch to an unshared machine, run `DEVVM_TEST_COMMAND`; for a container only `--no-reset` (`devvm:6064-6090`).
- `destroy [-y]`: remove the machine, disk and snapshots.
- `images [SPEC]`: list the short names, or check a SPEC.
- `prune`: delete unused base images and devvm's unused container images.
- `setup-dev [...]`: on an ordinary machine, the parts of `guest/setup-dev.sh`; on an agent machine, the site's enrolment (`devvm:6471-6536`).
- `add-work REMOTE [--branch B]`: clone one more work repository into an agent machine made with `create --from` (`devvm:3722`).
- `push [--force] [REF]`, `fetch`: for machines with `DEVVM_SHARE_WORKSPACE=0`, move commits between the host checkout and the machine's checkout (`devvm:5614`, `devvm:5658`).
- Project commands: any other lowercase word runs `project_cmd_<word>` from the project's `.devvm/commands.sh`, which may add to the usage with `PROJECT_USAGE`; withheld where libvirt did not answer and the machine could be an agent machine (`devvm:1436-1460`, `devvm:6579-6594`).

### Other entry points

`install.sh`; `tools/image-entry NAME URL FAMILY OSINFO EOL`; `tools/check_private_data.py`; `.githooks/pre-push`; `tests/run.sh [SUITE|FILE...]`; `guest/setup-dev.sh` (run in the machine by devvm); `container/devvm-start` (the container's CMD); the CI workflow.

## Axes in detail

### Backend: libvirt, podman, docker

- Values and check: `create_backend` accepts `libvirt|podman|docker`, else stops (`devvm:3893-3906`). Default `DEVVM_BACKEND=libvirt` (`defaults.env:33`); `create --backend` overrides (`devvm:4423-4424`); a machine from a remote takes the backend recorded in its stored definition, `libvirt` if none (`devvm:4456-4461`); `create --from` records the backend from option or setting, never from the remote's `.devvm/` (`devvm:3500-3505`).
- Containers get no snapshots, reset or save (`devvm:1604`, `4794`, `5037`, `5358`), no Docker inside (packages `@docker`, `docker.io` etc. are dropped from `DEVVM_PACKAGES`, `devvm:4223-4228`), no systemd (`container/Containerfile:1-5`). Address: Podman `127.0.0.1:PORT`, Docker the container's address on port 22 (usage line of `ip`; `devvm:4243`).
- Without libvirt's prerequisites, devvm still runs if Podman or Docker is installed (`LIBVIRT_OFF`, `devvm:829-838`); `setup` then offers the pool `~/.local/state/devvm` instead of `/var/lib/libvirt/images/devvm` (`devvm:458-467`).

### Kind of machine: ordinary, agent

- The mark read from libvirt metadata or the container label `devvm.agent`: `agent`, `ordinary`, or `none` for no machine (`devvm:191-216`, `devvm:336-361`).
- An agent machine is made only from a remote (`create --agent --from REMOTE`); `DEVVM_AGENT_DEFAULT=1` in site.env makes agent the default, `--no-agent` overrides (`devvm:1031`, `devvm:4430-4449`, `devvm:3494-3499`). It shares nothing (`DEVVM_SHARE_WORKSPACE=0`, `devvm:1067`, `devvm:4450`), gets no forwarded SSH agent, and `setup-dev` runs the enrolment instead of `guest/setup-dev.sh` (`devvm:6492-6501`). Its host key goes on destroy (usage of `destroy`).
- `DEVVM_AGENT_ACCOUNT` (site.env): the login of the agent account; `create --from` warns when the remote belongs to it (`devvm:1029`, `devvm:3332-3334`).

### Guest image and guest family

- Short names in `images:15-20`: `debian:13` (debian), `ubuntu:22.04`, `ubuntu:24.04`, `ubuntu:26.04` (ubuntu), `rocky:9`, `rocky:10` (el); each with a dated cloud-image URL, sha256, osinfo, eol date and an OCI base image. Default `DEVVM_IMAGE=debian:13` (`defaults.env:49`); `create --image` overrides (`devvm:4418-4420`).
- SPEC forms (`devvm:1212-1218`): a short name; an `https://…#sha256=…&family=debian|ubuntu|el[&osinfo=ID]` URL for libvirt only (`devvm:1229-1262`); an OCI reference (contains `/`) for containers only (`devvm:1230-1232`, `devvm:4036-4047`), whose family is read from the built image's `/etc/os-release` (`devvm:4072-4075`, `devvm:4232`). `osinfo` defaults to `linux2024` (`devvm:1287`).
- Old settings `DEVVM_IMAGE_BASE_URL`, `DEVVM_IMAGE_RELEASE`, `DEVVM_IMAGE_VARIANT`, `DEVVM_OS_VARIANT` stop `create` (`devvm:4377-4389`).
- Family decides: the packages `@docker` stands for (debian `docker.io docker-compose docker-buildx`, ubuntu `docker.io docker-compose-v2 docker-buildx`, el Docker CE from Docker's repository, `devvm:1353-1362`, `devvm:3084-3096`, `defaults.env:51-56`); admin group `wheel` on el, `sudo` otherwise (`devvm:1364-1366`); a restart before snapshot `clean` on el when needed (`devvm:1367-1380`); Docker enablement in `runcmd` (`devvm:3098-3108`). In the guest, `setup-dev.sh` installs screenshot tools by apt (debian/ubuntu) or dnf with EPEL and CRB (el), and says Rocky 10 lacks Xvfb and xdotool (`guest/setup-dev.sh:67-99`). The container image uses apt-get or dnf, tini or catatonit (`container/Containerfile:15-33`).

### Host family: debian, ubuntu, el, other

- `host_family` from `/etc/os-release` ID and ID_LIKE (`devvm:48-62`). It changes only messages and names: the install line (Ubuntu 22.04 without `virtiofsd` package, Rocky's own names, `devvm:63-75`); QEMU's user `qemu` on el, `libvirt-qemu` otherwise (`devvm:76-79`); how to start libvirt (`devvm:138-145`); "(on Debian)" for an unknown host (`devvm:154`). SELinux enforcing adds a labelling hint for a pool outside `/var/lib/libvirt/images` (`devvm:102-110`); an AppArmor check for the sockets of shared folders can be turned off with `DEVVM_APPARMOR_CHECK=0` (`defaults.env:25-28`, `devvm:2378-2387`).
- virtiofsd: found at `/usr/libexec/virtiofsd` or `/usr/lib/qemu/virtiofsd` (`devvm:2267-2274`); devvm runs it itself on `qemu:///system` for a non-root user when it supports `--translate-uid`, `--migration-on-error`, `--readonly`, otherwise libvirt runs it (`devvm:2247-2262`).

### Workspace access: shared folder or push/fetch

- `DEVVM_SHARE_WORKSPACE=1` (default) shares the checkout read-write by virtiofs at `DEVVM_WORKSPACE_ROOT/<folder>` (`/workspaces`); `0` gives the machine its own checkout `~/DEVVM_VM_REPO`, filled by `devvm push` and read back by `devvm fetch` (`defaults.env:63-69`). Forced to 0 for agent machines (`devvm:1063-1067`, `devvm:4450`).
- `DEVVM_MOUNTS`: further mounts in devcontainer syntax, bind (virtiofs) or volume (`defaults.env:71-79`, `devvm:1945-2040`). In containers, a path with `:` or `,` is refused (`devvm:4183-4199`).

### setup-dev parts

- `SETUP_DEV_ALL=(git screenshots claude kaizen mattpocock openspec)`, kaizen and mattpocock need claude (`devvm:6355-6357`). The list `DEVVM_SETUP_DEV_PARTS` then `--parts`, with `-NAME`, `+NAME`, bare names (only those), `default`, `all` (`devvm:6358-6420`, `defaults.env:86-92`). Default: empty, all parts.
- Claude token: `DEVVM_CLAUDE_TOKEN_FILE` (site.env, opt-in) for ordinary machines, sent on stdin (`devvm:6517-6533`); for agent machines only `--claude-token-file` (`devvm:6129-6132`, `devvm:6503-6506`).

### Enrolment of an agent machine

- `DEVVM_ENROL_REMOTE`, `DEVVM_ENROL_COMMIT` (a full 40-digit commit id), `DEVVM_ENROL_SCRIPT`, `DEVVM_ENROL_PARAMS`: read from site.env only (others are ignored with a message), overridden by `--enrol-*`, then stored per machine (`devvm:1032-1050`, `devvm:6136-6158`). No default: remote, commit and script must be named.

### GPU

- `create --gpu` for podman and docker only; libvirt refused ("VFIO is not built for now", `devvm:4402-4405`, `devvm:4467`). Docker needs the runtime `nvidia` and gets `--gpus all`; Podman needs a CDI specification `nvidia.com/gpu=all` and gets `--device nvidia.com/gpu=all` (`devvm:4107-4131`). Recorded as label `devvm.gpu` (`devvm:4249`), shown by `status` (`devvm:5155`).

### Container tools asked

- `DEVVM_CONTAINER_TOOLS="podman docker"` by default (`defaults.env:35-40`); takes podman and docker only, from site.env or the environment (`devvm:885-905`). A tool that is installed but does not answer stops `create` unless left out (`devvm:3907-3943`). Docker's remedy differs for root, group members and non-members (`devvm:3944-3960`). Podman is meant rootless (`devvm:2177`).

### libvirt connection

- `DEVVM_LIBVIRT_URI=qemu:///system`, `DEVVM_NETWORK=default` (`defaults.env:42-43`). Not limited to a set of values, but `qemu:///system` is branched on: devvm serves virtiofsd as the user there and warns otherwise (`devvm:2217-2262`); the pool reachability check for QEMU's user (`devvm:4495`); the cloud-init ISO upload (`devvm:3858`).

### How devvm is run

- Under `sudo`, files, downloads and SSH belong to `SUDO_USER` (`devvm:15-24`); otherwise group `libvirt` or root is needed for `qemu:///system` (`devvm:25-31`, `devvm:155-160`).

### Resource and access settings

- `DEVVM_VCPUS=8`, `DEVVM_RAM_MB=16384`, `DEVVM_DISK_GB=80`; site limits `DEVVM_MAX_VCPUS/RAM_MB/DISK_GB` empty by default (`defaults.env:11-19`).
- `DEVVM_SSH_FORWARD_AGENT=0`, site.env only (`defaults.env:21-23`, `devvm:1027`).
- `DEVVM_NEXT_HINTS=1`; 0 leaves out "Next:" hints (`defaults.env:99-103`).
- `DEVVM_VM_PREFIX` defaults to `<repository name>-`; `DEVVM_VM_NAME` to the prefix plus branch (`defaults.env:5-10`).
- Site-only: `DEVVM_POOL_DIR`, `DEVVM_SSH_PUBKEY_FILE`, written by `setup` (`devvm:618`).

### Version channel

- `--version` says "a release" when HEAD is on `refs/werkstatt-update/release` or `origin/stable`, "a candidate" otherwise, or unknown without a stable ref (`devvm:796-817`). `update` pulls on a branch, does nothing at a fixed version (`devvm:783-791`; the same in `install.sh:21-24`).

### Tests and CI

- Suites of `tests/run.sh`: `private`, `lint`, `unit` (parallel, `TESTS_JOBS` default 4), `e2e`, `all`; default `private lint unit` (`tests/run.sh:2-12,24-80`).
- CI (`.github/workflows/tests.yml`): job `lint-unit` on ubuntu-24.04 (`:13-27`); job `unit-hosts`, unit tests in containers of `debian:13`, `ubuntu:22.04`, `ubuntu:26.04`, `rockylinux/rockylinux:9`, `rockylinux/rockylinux:10` as a non-root user (`:32-58`); job `e2e` on ubuntu-26.04 with KVM, guests `debian:13`, `ubuntu:24.04`, `rocky:9`, Podman and Docker installed for `tests/e2e/containers.sh`, unit tests once with the default guest (`:60-132`).
