Derived by an agent (a sub-agent of the benefits run, Claude Opus 5.5) on 2026-12-22 from commit f9c3479 of modama-rdm/devvm main; valid for that commit; not a source. A later run checks it against the code before reusing it.

# What devvm is made of, from its code alone

Source: the worktree /home/dev/devvm/.worktrees/why-e (branch `why-e`), files `devvm`, `install.sh`, `defaults.env`, `images`, `cloud-init/`, `container/`, `guest/`, `.devvm/`, `.github/`, `tests/`, `tools/`, `.githooks/`. Not read: `README.md`, `design/`, any inventory. Run: `./devvm --help` (exit 0). Line numbers are of `devvm` unless a file is named. Not checked by sub-agent: whether any comment's claim holds at run time; only the branches in code were read.

## Top-level parts

- `devvm` (6595 lines of bash): the one command; everything below is chosen in it.
- `defaults.env`: generic settings, overridden in order by `~/.config/devvm/site.env` < the project's `.devvm/config.env` < the environment (`devvm:4-8`, sourced at `devvm:876-885`, `devvm:1001-1006`); the site's `DEVVM_MAX_*` and some site-only lines cannot be raised or set by a project (`devvm:999,1007`, `site_value` `devvm:1017`).
- `images`: table of guests by short name, keys for the libvirt backend (`url sha256 osinfo family eol`) and for the container backends (`oci`).
- `cloud-init/`: `user-data.tmpl`, `meta-data.tmpl` (rendered by `render`, `devvm:1937`), `docker-ce-rhel.asc` (Docker CE key for el guests, `devvm:1209`).
- `container/`: `Containerfile` (machine image built on the distribution's own image) and `devvm-start` (PID-1 child under tini/catatonit: runs cloud-init's stages, then sshd).
- `guest/setup-dev.sh`: runs in the guest for `devvm setup-dev` on an ordinary machine.
- `install.sh`: links `devvm` into `~/.local/bin`, cloning first if not run from a clone.
- `tools/image-entry`: prints an `images` line for a dated cloud-image build; `tools/check_private_data.py`: private-data check of tracked files.
- `.devvm/`: devvm's own project settings (`config.env`) and provisioning (`provision.sh`: makes the VM a nested devvm host).
- `.githooks/pre-push`; `.github/workflows/tests.yml`; `tests/` (`run.sh`, `lint.sh`, `lib.sh`, `pty_drive.py`, `unit/*.sh` (27 files), `e2e/{lifecycle,shares,containers}.sh`, `check_private_data_test.py`).

## Axes of variants

- **Backend (where a machine runs)**: `libvirt` (a VM) | `podman` | `docker` (a container). Default `libvirt` (`defaults.env:33`, `create_backend` `devvm:3894-3906`). Chosen at `create` by `--backend` or `DEVVM_BACKEND`, fixed for the machine's life; for `create --from` recorded in the stored definition (`devvm:3503-3504`, read back at `devvm:4456-4461`). Existing machines: backend found per name at start-up (`machine_find` `devvm:349`, `backend` `devvm:1590`); dispatch at `devvm:4462-4465`. Containers refuse snapshot, reset, save, test with reset (`devvm:4794`, `5037`, `5358`, `6085`). Podman vs Docker differ in: `--userns=keep-id` (Podman, `devvm:4247`), a separate network with ICC off and a forwarding check (Docker, `devvm:4240`, `4287`), GPU options (`devvm:4108-4133`), `ip` form (`127.0.0.1:PORT` vs `ADDRESS:22`, usage text).
- **Container tools asked**: any subset of `podman docker`; default both (`defaults.env:40`). Site.env or environment only (`devvm:886-907`). A left-out tool is neither asked nor listed (`container_tool_check` `devvm:4010`).
- **libvirt availability at run time**: libvirt present and answering | prerequisites missing but a container tool installed (`LIBVIRT_OFF`, containers only, `devvm:830-839`) | missing and no container tool (stop with install hint) | installed but not answering (`libvirt_probe` `devvm:282`, `LIBVIRT_SILENT`/`LIBVIRT_DOWN`; project commands withheld `devvm:1441-1455`). `setup` likewise offers a container-only pool `~/.local/state/devvm` when libvirt is missing (`devvm:460-466`).
- **libvirt connection**: `DEVVM_LIBVIRT_URI`, default `qemu:///system` (`defaults.env:42`); code branches on `qemu:///system` vs anything else (e.g. `qemu:///session`): pool reachability check (`devvm:4496`), who serves shares (`devvm:2259`, `2946`), the share warning (`devvm:2220`). Network: `DEVVM_NETWORK`, default `default` (`defaults.env:43`, `ensure_network` `devvm:3227`).
- **Who serves a shared folder (virtiofsd)**: devvm's own virtiofsd as the user (`own`) | libvirt's (`libvirt`, as root on system, as the user on session). Own only on `qemu:///system`, non-root user, and a virtiofsd with `--translate-uid`, `--migration-on-error`, `--readonly` (`own_virtiofsd` `devvm:2255-2266`); binary looked up at `/usr/libexec/virtiofsd` or `/usr/lib/qemu/virtiofsd` (`devvm:2268-2275`). Recorded per share; status words at `devvm:2936-2968`.
- **AppArmor check for share sockets**: on (`1`, default, `defaults.env:28`) | off (`0`); also skipped when the kernel lacks `af_unix` mediation or libvirt's security model is not apparmor (`share_aa_check` `devvm:2375-2380`).
- **Guest image (`--image SPEC` / `DEVVM_IMAGE`)**: default `debian:13` (`defaults.env:49`). Three forms (`image_spec` `devvm:1212`): short name of `images` | cloud image URL `https://…#sha256=…&family=…[&osinfo=…]` (libvirt only) | OCI reference (contains `/`, containers only). Short names: `debian:13`, `ubuntu:22.04`, `ubuntu:24.04`, `ubuntu:26.04`, `rocky:9`, `rocky:10` (`images:18-23`). libvirt resolution `image_entry` `devvm:1226`; container resolution `container_image_entry` `devvm:4033`. Old variables `DEVVM_IMAGE_BASE_URL/RELEASE/VARIANT`, `DEVVM_OS_VARIANT` stop create (`devvm:4379-4389`). osinfo falls back to `linux2024` (`devvm:1288`, `image_osinfo` `devvm:1403`).
- **Guest family**: `debian` | `ubuntu` | `el` (`images` key `family`; checked `devvm:1292`; for an OCI image read from the image's os-release, `container_family` `devvm:4071`). Branches: what `@docker` installs (`image_docker_packages` `devvm:1354`), admin group `wheel` vs `sudo` (`devvm:1364`), Docker CE repo and key for el (`devvm:3087`, `3102`), one restart after updates on el (`devvm:1372`), Containerfile apt-get vs dnf, tini vs catatonit (`container/Containerfile:15-31`), setup-dev's package tool (`guest/setup-dev.sh:69`). Architecture: amd64/x86_64 only, no branch (all image URLs amd64; `guest/setup-dev.sh:125`).
- **Host family**: `debian` | `ubuntu` | `el` | other (empty) from `/etc/os-release` `ID`/`ID_LIKE` (`host_family` `devvm:54`). Branches: install line (Ubuntu 22.04 without virtiofsd package, `devvm:65-75`), QEMU user `qemu` vs `libvirt-qemu` (`devvm:77`), how to start libvirt (`devvm:138`). SELinux enforcing adds a pool label hint (`devvm:104`). Linux only; no other OS branch.
- **Machine kind**: ordinary | agent machine. `--agent`/`--no-agent` at `create` (`create_kind` `devvm:4369`); agent only with `--from` (`devvm:4439-4443`); default ordinary, agent where `DEVVM_AGENT_DEFAULT=1` in site.env (`devvm:1031`, `3496-3499`, `4444`). Mark in libvirt metadata (`vm_mark` `devvm:193`) or container label `devvm.agent` (`container_mark` `devvm:338`). Agent: no shared workspace (`devvm:1067`), no bind mounts (`devvm:2042`), `setup-dev` runs the site's enrolment (`devvm:6491-6500`, `setup_dev_agent` `devvm:6124`).
- **Project source**: the current checkout's `.devvm/` | a stored definition from `create --from REMOTE` (in the pool, `DEF_DIR`, `devvm:953-955`, `981-994`) | none (agent machine whose definition is gone, or libvirt silent).
- **Workspace delivery**: shared read-write by virtiofs at `DEVVM_WORKSPACE_ROOT/<folder>` (`DEVVM_SHARE_WORKSPACE=1`, default, `defaults.env:67-68`) | not shared, commits by `push`/`fetch` into `~/DEVVM_VM_REPO` (`0`; forced for `--from` and agent machines, `devvm:1063-1067`, `4450`). `plan_mounts` `devvm:1989`; `require_unshared` `devvm:5602`.
- **Extra mounts (`DEVVM_MOUNTS`)**: `type=bind` (host folder by virtiofs, default type) | `type=volume` (folder on the machine's disk); each `readonly` or not (`devvm:2007-2070`). Default none (`defaults.env:79`).
- **GPU**: none (default) | `--gpu`: containers only, NVIDIA; Docker `--gpus all` with runtime `nvidia`, Podman CDI `nvidia.com/gpu=all` (`container_gpu_args` `devvm:4108-4133`); libvirt refuses (`devvm:4403`, `4467`).
- **setup-dev parts**: subset of `git screenshots claude kaizen mattpocock openspec`; default all; `kaizen` and `mattpocock` need `claude` (`devvm:6355-6356`, `setup_dev_parts` `devvm:6367`). From `DEVVM_SETUP_DEV_PARTS` then `--parts` (`defaults.env:92`). Claude token: none (log in) | `DEVVM_CLAUDE_TOKEN_FILE` (ordinary) | `--claude-token-file` (agent) (`devvm:6514-6534`).
- **Enrolment parameters (agent machines)**: `DEVVM_ENROL_REMOTE/COMMIT/SCRIPT/PARAMS` from site.env only, or `--enrol-*` (`devvm:1037-1048`, `6477-6481`).
- **Run as**: the user | under sudo (`SUDO_USER`: files and tools as the invoking user, `devvm:16-24`); member of group `libvirt` or not (`devvm:29`, `127-130`); for Docker, group `docker` (`devvm:3948-3960`).
- **VM name source**: `-n/--vm` | `DEVVM_VM_NAME` in the environment | `devvm use` per checkout | `DEVVM_VM_NAME` in settings | `DEVVM_VM_PREFIX` + branch (default; prefix defaults to `<repo name>-`) (`devvm:1076-1106`).
- **Release state of devvm** (`--version`): release (on `stable` of origin) | candidate | unknown (`version_line` `devvm:801-817`). Install: from a clone | cloned into `DEVVM_INSTALL_DIR` from `DEVVM_GIT_URL` (`install.sh:9-20`).
- **Other switches**: `DEVVM_SSH_FORWARD_AGENT` 0/1, site.env only, never into an agent machine (`defaults.env:23`, `devvm:1027`, `cmd_ssh` `devvm:1838`); `DEVVM_NEXT_HINTS` 1/0 (`defaults.env:103`); sizes `DEVVM_VCPUS/RAM_MB/DISK_GB` with optional site caps `DEVVM_MAX_*` (`defaults.env:11-19`, `check_limits` `devvm:1632`); `DEVVM_PACKAGES` (`@docker` placeholder), `DEVVM_VM_USER`, `DEVVM_TEST_COMMAND`.
- **Project extension points**: `.devvm/config.env` (settings), `.devvm/provision.sh` (run once by cloud-init, `devvm:3110`), `.devvm/commands.sh` defining `project_cmd_<name>` and `project_cmd_test` (`devvm:1456-1459`, dispatch `devvm:6581-6585`, `6069`).
- **Test suites**: `private` | `lint` | `unit` | `e2e` | `all` | a FILE; default `private lint unit` (`tests/run.sh:24-80`). e2e settings `DEVVM_E2E_POOL_DIR`, `DEVVM_E2E_IMAGE`, `DEVVM_E2E_REQUIRED`.
- **CI matrix** (`.github/workflows/tests.yml`): `lint-unit` on ubuntu-24.04; `unit-hosts` in containers `debian:13`, `ubuntu:22.04`, `ubuntu:26.04`, `rockylinux/rockylinux:9`, `rockylinux/rockylinux:10` (`:38`); `e2e` on ubuntu-26.04 with guests `debian:13`, `ubuntu:24.04`, `rocky:9` (`:71`), plus Podman and Docker for `tests/e2e/containers.sh`. Runs on pull requests and by hand only.

## Commands and entry points

`devvm [-n VM|--vm VM] COMMAND` (option parse `devvm:737-742`; early dispatch `devvm:820-826`; main dispatch `devvm:6557-6595`; usage `devvm:1462`).

- `setup`: ask and write `~/.config/devvm/site.env` (pool, SSH key, agent default, agent account).
- `init`: write `.devvm/config.env` for the project.
- `update`: `git pull` in devvm's clone.
- `version`: `git describe`; `--version`: commit, date, release or candidate.
- `help | -h | --help`: usage text (plus the project's commands).
- `ls`: every machine on the host with its backend; marks this checkout's.
- `use [VM|--clear]`: pin or show the machine of this checkout.
- `create [--no-wait] [--no-agent] [--image SPEC] [--backend B] [--gpu]`: make, start, wait, snapshot `clean` (VM).
- `create --from REMOTE [--commit REV] [--work REMOTE] [--branch BRANCH] [-y] [--trust-unread-definition] [--agent|--no-agent] ...`: machine from a remote's `.devvm/`, work repo cloned in the guest.
- `wait`: until cloud-init and provisioning finish.
- `ssh [CMD...]`: log in or run in the workspace.
- `cp VM:SRC DEST` / `cp SRC VM:DEST`: copy out of or into the machine.
- `ip`: address of the machine.
- `status [-v]`: state, size, workspace, shares, snapshots.
- `start` / `stop` / `save`: boot or restore or resume; shut down; save state to disk (VM only).
- `snapshot [SNAP] | -u [SNAP] | -l | -d SNAP...`: snapshots (VM only).
- `reset [-y] [SNAP]`: revert to a snapshot after listing what is unpushed (VM only).
- `test [-y] [--no-reset] [--snapshot SNAP] [--] [ARGS...]`: reset, push, run `DEVVM_TEST_COMMAND`.
- `destroy [-y]`: remove machine, disk, snapshots.
- `images [SPEC]`: list short names or check a SPEC.
- `prune`: delete unused base images and devvm's unused container images.
- `setup-dev [--parts LIST]` (ordinary) / `setup-dev [--claude-token-file F] [--enrol-* ...]` (agent): developer tools or the site's enrolment.
- `add-work REMOTE [--branch B]`: clone another work repository into an agent machine made with `--from`.
- `push [--force] [REF]` / `fetch`: move commits to and from an unshared machine.
- Any other lowercase word: a project command from `.devvm/commands.sh`.

Other entry points: `install.sh`; `tools/image-entry NAME URL FAMILY OSINFO EOL`; `tools/check_private_data.py`; `tests/run.sh [SUITE|FILE...]`; `.githooks/pre-push`; in the guest `guest/setup-dev.sh NAME EMAIL [--parts LIST] [--claude-token-stdin]`, `container/devvm-start` (container init), `.devvm/provision.sh` (devvm's own project).
