Derived by an agent (a sub-agent of the benefits run, Claude Opus 5.5) on 2026-12-22 from commit f9c3479 of modama-rdm/devvm main; valid for that commit; not a source. A later run checks it against the code before reusing it.

# devvm: inventory of what it offers (first step of a benefits argumentation for README.md)

Worktree `/home/dev/devvm/.worktrees/why-e`, branch `why-e` at `f9c3479` (= `upstream/main`, 121 commits, one of them the merge of the history import). Not reviewed by a person.

## Sources read

**Code read in full**
- `devvm` lines 1-2260 (start-up, prerequisites, container lookup, setup, init, update, version, settings and their layering, naming, image table, SSH options, mounts, N10 checks, warning for libvirt's virtiofsd), 2936-5700 (status lines of shares, guest setup script, cloud-init user-data, next steps, network, `create --from`, trust, `add-work`, agent mark, create locks and clean-up, all container functions, `create`, `wait`, snapshots, unpushed report, `reset`, `status`, `destroy`, `start`, `save`, `stop`, `use`, `ls`, `prune`, `push`, `fetch`, start of `cp`), 5988-6595 (`cp_in`, `cmd_cp`, `test`, `setup-dev` on agent machines and ordinary VMs, parts, command dispatch). The command dispatch (820-826 and 6557-6595) and every `cmd_*` function were read in full.
- `defaults.env`, `images`, `install.sh`, `cloud-init/user-data.tmpl`, `cloud-init/meta-data.tmpl`, `container/Containerfile`, `container/devvm-start`, `guest/setup-dev.sh`, `.devvm/config.env`, `.devvm/provision.sh`, `tools/image-entry`, `.github/workflows/tests.yml`, `.githooks/pre-push`, `tests/run.sh`.
- `design/requirements.md` in full.

**Code read only in part (searched, comments read)**
- `devvm` 2260-2935: the internals of "shared folders served as the user" (socket checks, pool checks, AppArmor rule check read in full at 2348-2404, `share_start`/`share_stop`, `shares_fix` and the snapshot repair). Read: the comment blocks and `own_virtiofsd`, `share_aa_*`. Not read line by line: `share_base_check`, `share_dir_prepare`, `shares_fix*`, `fs_to_sockets`.
- `devvm` 5700-5987: the internals of `cp` (`cp_target` rest, `cp_links`, the scripts that run in the VM, `cp_out`); comments only.
- `tools/check_private_data.py`: docstring and patterns (lines 1-40).
- Tests: names of all test functions (`grep '^test_'`), and in `tests/e2e/*.sh` the devvm commands they call (counted); no test body read in full. A variant that only a test body shows may be missing.
- `design/spec.md`: lines 1-131 (components, settings, naming) and 1252-1456 (privileges, CLI conventions, install, tests and CI, open questions); the sections on create, shares, ssh, snapshots, cp, setup-dev and containers were not read.
- `README.md`: lines 1-662 and 662-1236 read; used as a list of claims to verify, not as a source of the shape.

**Searched for variants in the parts not read:** every `DEVVM_*` name in `devvm`, `defaults.env`, `install.sh`, `guest/`, `container/`; every `case` on host family, guest family, backend and tool; the CI matrix; the entry points (`devvm`, `install.sh`, `tools/*`, `.githooks/pre-push`, `tests/run.sh`, `project_cmd_*`).

**Run**
- `./devvm --help` in the worktree (output used for the command list); `devvm --help` outside any git repository: exit 0.
- `tests/run.sh unit` (as user `dev`, in groups `adm sudo libvirt docker`): `29 files, 661 passed, 0 failed, 0 skipped`, "All passed". Differs from CI: CI's lint-unit job runs as a runner user outside the libvirt group, and the unit-hosts job as `tester` in containers of five host images.
- `git log`, `git show` on `why-e` for the history.

**Not run:** `tests/run.sh lint`, `private`, `e2e`; no machine was created, started or changed; no `ls`, `status`, `images`; no container tool; no web page. No issue or pull request was read with `werkstatt-read`: no large change's commit names a modama-rdm/devvm issue without giving its reason in the commit (the issues named by large commits are of uellue-bot/devvm, which the rules forbid; their reasons stand in the commits or in `design/requirements.md`).

**Behaviour taken from a text only** (marked "documented, not verified" below): what Docker 26/29, Podman 5.4.2, Ubuntu 24.04's QEMU, Rocky 10's nftables and AppArmor on Ubuntu 26.04 do, as the README and comments in the code report trials.

State words: **built** = on the default branch (`upstream/main`); **specified, not built**; **proposal**; **documented, not verified**. Scope: "all" only where the code takes one path for every backend/guest/host, or a test shows each.

---

## A. Install, update, version

| Item | What it does for its user | State | Scope | Source |
|---|---|---|---|---|
| `install.sh` | Puts the `devvm` command on the user's PATH from a git clone, without root; clones first if run outside a clone | built | all hosts; settings `DEVVM_GIT_URL`, `DEVVM_INSTALL_DIR`, `DEVVM_BIN_DIR` | `install.sh` 1-48 |
| Never overwrites a foreign file | Refuses to replace a `devvm` in the bin folder that is not its own link | built | all | `install.sh` 33-36 |
| Install hints | Says when the bin folder is not on PATH, when virt-install is missing, and that `devvm setup` comes next | built | all | `install.sh` 41-48 |
| `devvm update` | Updates devvm by fast-forward pull of its clone; a clone pinned at a tag/commit is left as is and says so | built | all | `devvm` 783-791 |
| `devvm version` | Prints the installed version (`git describe`) | built | all | `devvm` 792-795 |
| `devvm --version` | Prints the running commit, its date, and whether it is a release or a candidate, without network | built | all | `devvm` 801-818 |
| Runs from a symlink | Finds its own files beside the resolved script, so a link on PATH works | built | all | `devvm` 12 |

## B. Site setup and settings

| Item | What it does | State | Scope | Source |
|---|---|---|---|---|
| `devvm setup` | Asks once for the pool folder, the login key, whether new machines are agent machines by default and the agent account, then writes the user's site file | built | all hosts; without libvirt but with Podman/Docker it asks no libvirt question and offers `~/.local/state/devvm` | `devvm` 446-591 |
| Re-running setup is safe | Offers the current values, keeps every other line, writes once, says which lines changed or that nothing did | built | all | `devvm` 617-656 |
| Setup stops cleanly | Every stop says it did not complete, why, that nothing was written, and what to do (e.g. `ssh-keygen -t ed25519`, `sudo chown`) | built | all | `devvm` 434-439, 488-555 |
| Setup answers cannot become code | Paths must be absolute without quotes/whitespace/control characters; values written in single quotes; a link at the site file is refused | built | all | `devvm` 448-452, 524-536, 593-598 |
| Setup ends with the next step | "Next: ... run: devvm create" (with `--backend` where only a container tool exists), "Then," after a step it names first | built | all; off with `DEVVM_NEXT_HINTS=0` | `devvm` 569-590 |
| Layered settings | defaults < site < project `.devvm/config.env` < environment, one variable name everywhere (`DEVVM_*`) | built | all | `devvm` 857-1007; `defaults.env` 1-3 |
| Site limits | `DEVVM_MAX_VCPUS/RAM_MB/DISK_GB` cap machine size; a project cannot raise them | built | all backends (disk not for containers) | `devvm` 999-1006, 1632-1647 |
| Site-only lines | Agent forwarding permission, agent default/account, enrolment, shared token line are read from the site file alone; a project or environment value is ignored or stops devvm | built | all | `devvm` 1014-1056 |
| `devvm init` | Writes a starting `.devvm/config.env` for a project | built | all | `devvm` 701-725 |
| Defaults | 8 vCPUs, 16 GB RAM, 80 GB disk, Debian 13, user `dev`, shared checkout at `/workspaces`, libvirt backend, packages `git curl ca-certificates @docker` | built | all | `defaults.env` |
| Size asked at create | Shows cores, memory, disk with where each comes from; at a terminal each can be changed and Enter confirms; without a terminal it says it takes them | built | all backends (no disk for containers) | `devvm` 1653-1716 |

## C. Machine names and addressing

| Item | What it does | State | Scope | Source |
|---|---|---|---|---|
| One machine per branch/worktree by default | Names the machine `<repo>-<branch>`, so each worktree gets its own disk, snapshots and refs | built | all | `devvm` 1069-1106, 728-734 |
| `-n VM` / `--vm` / `DEVVM_VM_NAME` | Addresses any other machine from anywhere | built | all | `devvm` 736-745, 1081-1091 |
| `devvm use VM` / `--clear` | Keeps one machine for a checkout across branches; stored per worktree, never committed | built | all | `devvm` 5418-5451, 931-939 |
| `devvm ls` | Lists every machine on the host, VMs and containers, with backend, state, IP, disk use and snapshots; marks this checkout's | built | all backends | `devvm` 5453-5548 |
| Name check | Refuses names that are not safe as domain, file stem, hostname and ssh alias | built | all | `devvm` 1115-1116 |
| Helpful "no VM" | Says how to create, `use`, or reach a listed machine with `-n`, depending on where the name came from | built | all | `devvm` 1610-1627 |
| Branch names that differ only in punctuation collide | Two branches can map to one name; not detected | built (accepted limitation) | all | requirements, "Known limitations" |

## D. Guest image and provisioning

| Item | What it does | State | Scope | Source |
|---|---|---|---|---|
| Six named guests | `debian:13`, `ubuntu:22.04`, `24.04`, `26.04`, `rocky:9`, `rocky:10`, each pinned to a dated build and sha256 | built | libvirt (URL+sha256) and containers (`oci=`) | `images` |
| `--image SPEC` / `DEVVM_IMAGE` | Chooses the guest per machine or per project/site | built | all backends | `devvm` 4409-4421, 4452 |
| Any cloud image by URL | Uses a qcow2 by https URL with sha256 and family; credentials only via `~/.netrc` | built | libvirt only | `devvm` 1226-1299 |
| OCI image reference | Builds a container machine on any Debian/Ubuntu/Rocky image reference | built | podman, docker only | `devvm` 4033-4066, 4071-4082 |
| `devvm images [SPEC]` | Lists short names or checks a SPEC without downloading | built | libvirt check only (uses `image_entry`) | `devvm` 1393-1400 |
| Verified download | Downloads https only, checks sha256, keeps no mismatching file; one download per image at a time | built | libvirt | `devvm` 1304-1336 |
| Base image shared by checksum | Stores base images once per checksum under `<pool>/base` | built | libvirt | `devvm` 1298 |
| Disk smaller than image refused | Stops before making the disk if `DEVVM_DISK_GB` is below the image size | built | libvirt | `devvm` 1341-1351 |
| Unknown osinfo tolerated | Falls back to `linux2024` and says so | built | libvirt | `devvm` 1403-1412 |
| Old image variables stop create | `DEVVM_IMAGE_BASE_URL` etc. no longer read; create stops while set | built | all | `devvm` 4379-4388 |
| `@docker` per family | Installs the family's Docker (Debian/Ubuntu packages; Docker CE from Docker's repo with a shipped key on Rocky) | built | libvirt guests; left out in containers | `devvm` 1352-1362, 3084-3097; `cloud-init/docker-ce-rhel.asc` |
| `DEVVM_PACKAGES` | Adds packages by the guest's own names | built | all | `devvm` 3072-3083 |
| Admin group per family | VM user gets passwordless sudo, in `sudo` (Debian/Ubuntu) or `wheel` (Rocky), plus `docker`, `adm` | built | all | `cloud-init/user-data.tmpl`; `devvm` 1364-1366 |
| Host user's uid/gid in the guest | Files in shared folders belong to the same user on both sides | built | all | `devvm` 1107-1113; template |
| Host's git identity | Copied into the guest at create (not for agent machines) | built | ordinary machines | `devvm` 3031-3038 |
| Login starts in the workspace | Interactive logins and `devvm ssh CMD` start in the checkout | built | all | `devvm` 1803-1809, 3029-3030 |
| Project provisioning `.devvm/provision.sh` | Runs once as the VM user after packages; failure fails `create` with the log's end | built | all backends | `devvm` 3110-3125, 4715-4745 |
| Rocky restart after updates | Restarts an el guest once when cloud-init installed a kernel it needs (Docker on Rocky 10) | built | libvirt, el guests | `devvm` 1372-1389 |
| `tools/image-entry` | Prints the table line for a new dated build from the distribution's checksum file | built | maintainers | `tools/image-entry` |
| `devvm prune` | Deletes base images no disk or setting uses and older than 7 days; and devvm's container images no container uses | built | libvirt images; podman/docker images | `devvm` 5555-5590, 4351-4366 |
| End-of-support dates | A unit test fails once a guest's support date has passed, so stale entries are removed | built | maintainers | `images` header ("eol"), `tests/unit/image.sh` (name only) |

## E. Create and lifecycle

| Item | What it does | State | Scope | Source |
|---|---|---|---|---|
| `devvm create` | Downloads, creates, boots, waits for cloud-init and provisioning, takes snapshot "clean", prints next steps | built | libvirt; containers without snapshot | `devvm` 4408-4673 |
| `--no-wait` + `wait` | Returns once booting; `wait` finishes and reports progress and time | built | all backends | `devvm` 4631-4634, 4715-4745 |
| Says what it shares before making | Lists every shared folder, writable or read-only, and volumes, or "shares no folder" | built | all backends | `devvm` 2076-2092 |
| Name must be free everywhere | Refuses a name held by libvirt, Podman or Docker, also when one of them does not answer | built | all backends | `devvm` 3907-3945 |
| One create per name; one virt-install per pool | Parallel creates do not collide | built | libvirt (virt-install lock); create lock all backends | `devvm` 3834-3875 |
| Network started | Starts libvirt's network before create, start and reset, with a hint if the host is on its subnet | built | libvirt | `devvm` 3227-3242 |
| Failed create leaves no disk | Removes the disk (and an unmarked agent VM) of a failed run | built | libvirt | `devvm` 3806-3832 |
| Interrupted container create | Removes the container before it started; after it started, says how to finish or remove | built | podman, docker | `devvm` 4133-4153 |
| `devvm start` | Boots, restores a saved, or resumes a paused machine and waits for SSH; sets the guest clock after restore/resume | built | libvirt; containers start/unpause | `devvm` 5272-5350 |
| `devvm stop` | Shuts down and waits until off | built | all backends | `devvm` 5373-5414 |
| `devvm save` | Writes memory to disk and stops, freeing RAM/CPU, surviving a host reboot | built | libvirt only (refused for containers) | `devvm` 5355-5370 |
| `devvm status [-v]` | State, IP, size, workspace, shares, enrolment, snapshots; `-v` adds details | built | all backends | `devvm` 5124-5235 |
| `devvm destroy [-y]` | Removes machine, disk, snapshots (keeps base image and, for ordinary VMs, host key) | built | all backends | `devvm` 5237-5270, 4322-4347 |
| `devvm ip` | Prints the address (VM IP, `127.0.0.1:PORT` for Podman, `ADDR:22` for Docker) | built | all backends | `devvm` 6563, 1720-1724, 3974-3984 |
| `wait` tolerates key passphrase | Asks once instead of looking hung | built | all | `devvm` 4681-4745 |

## F. Snapshots and reset

| Item | What it does | State | Scope | Source |
|---|---|---|---|---|
| `snapshot [SNAP]`, `-u`, `-l`, `-d` | Create, update, list (name and time), delete snapshots; refuses names starting with `-` | built | libvirt only | `devvm` 4759-4857 |
| Live snapshot refused where QEMU cannot | With a share on hosts lacking vhost-user migration (Ubuntu 24.04), refuses and prints stop/snapshot/start | built | libvirt with shares | `devvm` 4859-4884 |
| `devvm reset [-y] [SNAP]` | Reverts to a snapshot (default "clean"), discards a saved state, sets the clock or boots and waits | built | libvirt only | `devvm` 5035-5114 |
| Unpushed-work check before reset | Lists changed files, commits on no remote, detached commits, stashes, and branches not fetched to the host, and asks; bounded in time and size | built | libvirt (reset/test) | `devvm` 4909-5033 |
| Confirmation without terminal fails | Says to use `-y` | built | all | `devvm` 392-400 |

## G. Test runs

| Item | What it does | State | Scope | Source |
|---|---|---|---|---|
| `devvm test [-y] [--no-reset] [--snapshot SNAP] [--] [ARGS]` | Resets, pushes the branch to an unshared VM, runs the project's test command in a login shell in the checkout, exits with its status | built | libvirt with reset; containers and from-remote machines with `--no-reset` only | `devvm` 6064-6117 |
| `DEVVM_TEST_COMMAND` | The project's test command, set once in `config.env` | built | all | `defaults.env`; `devvm` 6093-6100 |
| Project's own `project_cmd_test` wins | Older projects keep their test command | built | all | `devvm` 6068-6072 |

## H. Shared folders and mounts

| Item | What it does | State | Scope | Source |
|---|---|---|---|---|
| Shared checkout (default) | The checkout is read-write in the machine at `/workspaces/<folder>`; commits in the VM are commits on the host | built | libvirt (virtiofs), containers (bind mount) | `devvm` 1989-2006; `defaults.env` |
| Linked worktrees and submodules work inside | Shares the main repo's git dir at its host path and adds links so `git status` works | built | shared checkout | `devvm` 1996-2005, 3047-3068 |
| `gc.worktreePruneExpire=never` | git in the VM does not prune the host's other worktrees | built | shared checkout | `devvm` 3039-3043 |
| `DEVVM_MOUNTS` (devcontainer syntax) | More host folders (rw/ro) and VM-local volumes; devcontainer variables substituted | built | all backends (bind refused for agent machines) | `devvm` 1966-2074 |
| Missing source refused | Stops create/start/reset with where the mount is set and what to do | built | all backends | `devvm` 2057-2062, 2122-2147 |
| Shares served as the user | devvm runs one virtiofsd per share as the user: root in the VM cannot leave root-owned or setuid-root files or device nodes on the host | built | libvirt on `qemu:///system`, devvm not run as root, virtiofsd 1.13+ | `devvm` 2229-2266, 2495-2531 |
| Fallback warning | Where devvm cannot serve shares itself, create/start/reset warn that root in the VM can leave setuid-root files | built | libvirt `qemu:///system` with old virtiofsd or devvm as root | `devvm` 2206-2227 |
| Old VMs switched | A VM made before is switched (definition and snapshots) at its next start while off | built | libvirt | `devvm` 2618-2905 (comments) |
| AppArmor rule named | Where AppArmor mediates unix sockets, stops once and prints the two `sudo` lines that allow devvm's sockets; `DEVVM_APPARMOR_CHECK=0` skips | built | libvirt hosts with AppArmor unix mediation (Ubuntu 26.04) | `devvm` 2334-2404 |
| Status per share | `status` shows each share, writable or read-only, served by whom, running or stopped | built | libvirt | `devvm` 2936-2967 |
| Start only through devvm | A VM with shares does not come up through `virsh start`/autostart | built (accepted limitation) | libvirt with own virtiofsd | `devvm` 2234-2236; requirements |
| No POSIX ACLs/chattr on shares | Volumes cover that | built (accepted limitation) | libvirt shares | README 299-301; requirements |

## I. Without a shared checkout: push and fetch

| Item | What it does | State | Scope | Source |
|---|---|---|---|---|
| `DEVVM_SHARE_WORKSPACE=0` | A machine that shares nothing; commits travel via the host | built | all backends | `defaults.env`; `devvm` 1992 |
| `devvm push [--force] [REF]` | Pushes a branch (or `origin/BRANCH`) into the VM's checkout, creating it and its submodules on first push; `--force` after rebase | built | unshared machines not made from a remote | `devvm` 5614-5656 |
| `devvm fetch` | Fetches the VM's branches into the host as `<vm>/*` | built | same | `devvm` 5658-5671 |
| Upstream credentials stay on the host | The VM never holds credentials for upstream | built | all | `devvm` 1916-1932 |

## J. SSH and access safeguards

| Item | What it does | State | Scope | Source |
|---|---|---|---|---|
| Verified host key | devvm generates the machine's host key and checks it strictly; a re-created machine keeps its identity | built | all backends | `devvm` 1413-1421, 1780-1785, 4581-4584 |
| No agent/X11/local command forwarding | Every connection sets them off and checks `ssh -G`; refuses a user config that would forward | built | all backends (shared `vm_ssh`/`vm_git`) | `devvm` 1828-1898 |
| `ssh -A` only by site opt-in | Allowed with a warning when `DEVVM_SSH_FORWARD_AGENT=1` in the site file; never into agent machines | built | all | `devvm` 1864-1882 |
| No connection sharing | Ignores the user's ControlMaster so devvm commands end independently | built | all | `devvm` 1422-1426 |
| Key beside public key used | Uses the private key next to the configured public key wherever it lives | built | all | `devvm` 1427-1434 |
| `devvm ssh [CMD]` | Logs in or runs a command in the workspace; ssh options passed (e.g. `-L`) | built | all | `devvm` 1794-1801 |
| Text from the VM sanitised | What the VM prints reaches the terminal as printable ASCII only | built | all | `devvm` 377-383 |
| Port forwardings, `-K`, sockets via `-R` | Not refused | built (accepted) | all | README 466-480 |

## K. Copying files

| Item | What it does | State | Scope | Source |
|---|---|---|---|---|
| `devvm cp VM:SRC DEST` / `SRC VM:DEST` | Copies a file or folder in or out with `docker cp` rules; `:PATH` for this checkout's VM | built | all backends; running machine | `devvm` 5673-6062 |
| Safe copy out | Unpacks into a new folder as the user, checks it, refuses links in the destination, FIFOs, devices, unreadable entries | built | all | `devvm` 5673-5987 (comments) |
| No options, no VM-to-VM, no `~` | Says so instead of guessing | built | all | `devvm` 6013-6034 |
| No size/time bound out of a VM | A VM can fill the destination disk | built (open question 9) | all | spec open question 9 |

## L. A machine from a Git remote

| Item | What it does | State | Scope | Source |
|---|---|---|---|---|
| `devvm -n VM create --from REMOTE [--commit REV] [--work REMOTE] [--branch B]` | Makes a machine from a remote's `.devvm/`, without a local checkout; the machine clones its work repository itself | built | all backends | `devvm` 3463-3660, 4642-4673 |
| Trust question | Shows remote, owner, commit, files or the diff since last trusted; asks; remembers per remote and content | built | all | `devvm` 3573-3653 |
| `--trust-unread-definition` | Trusts without reading, recorded as "unread"; `-y` never answers the trust question | built | all | `devvm` 3588-3604 |
| Definition checks | Refuses links, submodules, odd names, >100 files, >1 MiB, binary or non-UTF-8 files; only plain remote forms | built | all | `devvm` 3283-3297, 3353-3393 |
| Agent account named | Says when a remote belongs to the configured agent account | built | GitHub remotes | `devvm` 3305-3338 |
| Stored definition | Kept in the pool; current folder's `.devvm/` never read for that machine | built | all | `devvm` 941-955, 983-986 |

## M. Agent machines

| Item | What it does | State | Scope | Source |
|---|---|---|---|---|
| `create --agent --from` | Makes a machine for a coding agent that shares no folder and gets no forwarded agent, git identity or shared Claude token | built | libvirt (metadata mark), podman/docker (label) | `devvm` 4431-4450, 3788-3799, 4248 |
| Agent by default | `DEVVM_AGENT_DEFAULT=1` in site file; `--no-agent` for ordinary | built | all | `devvm` 1030-1031, 3493-3499 |
| Mark fails closed | Unwritten mark removes the VM; unreadable mark stops the command; unmarked agent VM usable only by status/destroy | built | libvirt; containers via label | `devvm` 177-222, 1166-1180, 3801-3832 |
| New host key per agent machine | `destroy` removes it; `create` never reuses one | built | all backends | `devvm` 4574-4580, 5266 |
| `add-work REMOTE [--branch]` | Clones further work repositories into an agent machine; status lists them | built | agent machines made with `--from` | `devvm` 3717-3786 |
| `setup-dev` on agent machines | Runs the site's enrolment (remote, full commit, script, params) in the machine, fetched on the host, unpacked root-owned; output sanitised; values kept per machine | built | agent machines | `devvm` 6119-6288 |
| Per-machine Claude token | `--claude-token-file` sent on stdin; others-readable file refused | built | agent machines | `devvm` 6176-6183, 6279-6285 |
| Passphrase asked once | At a terminal, one ssh master for the whole setup-dev | built | agent machines | `devvm` 6292-6322 |

## N. Machines in containers

| Item | What it does | State | Scope | Source |
|---|---|---|---|---|
| `--backend podman|docker` / `DEVVM_BACKEND` | Makes the machine a container; same commands afterwards | built | podman, docker | `devvm` 3894-3906, 4170-4320 |
| No systemd, no extra privilege | tini/catatonit runs cloud-init's stages once, then sshd | built | podman, docker | `container/Containerfile`, `container/devvm-start` |
| Image built per version | `localhost/devvm-<name>:<hash>` once per Containerfile/base | built | podman, docker | `devvm` 4067-4093 |
| Podman: sshd on 127.0.0.1 only | Port published on loopback | built | podman | `devvm` 4235-4244 |
| Docker: own network, no published port | Each machine on `devvm-<name>` without inter-container traffic | built | docker | `devvm` 4240-4242, 4287-4293 |
| FORWARD policy warning | Warns when LAN hosts may reach a Docker machine | built | docker | `devvm` 4155-4167 |
| Writable shares refused where root maps to root | Docker without userns, rootful Podman, or unknown: create refuses writable shares; start warns, status flags old ones | built | docker, rootful podman | `devvm` 2149-2205, 4200-4206, 2968-2986 |
| Rootless Podman maps ids | `--userns=keep-id`; files root writes belong to a subordinate id | built | rootless podman | `devvm` 4245-4247 |
| `--gpu` | Gives a container all NVIDIA GPUs, checking the toolkit first and naming the missing step | built | podman (CDI), docker (`--gpus all`); refused for libvirt | `devvm` 4107-4132, 4402-4406 |
| GPU for VMs | | specified, not built ("not yet") | libvirt | `devvm` 4402; requirements F16 |
| Refusals with advice | snapshots, reset, save, test with reset, Docker inside: refused, naming what to do | built | podman, docker | `devvm` 1599-1607, 4220-4230 |
| Tool selection | `DEVVM_CONTAINER_TOOLS` leaves a tool out on purpose; a tool that does not answer is skipped and named | built (lean, not the principal's word per F16) | all | `devvm` 885-912; requirements F16 |
| Works without libvirt | With only Podman/Docker installed, devvm runs; libvirt commands say what is missing | built | hosts without libvirt | `devvm` 827-855 |

## O. Development setup (Claude Code and tools)

| Item | What it does | State | Scope | Source |
|---|---|---|---|---|
| `devvm setup-dev` | Copies git identity, installs Claude Code, the kaizen plugin, Matt Pocock's skills, OpenSpec with Node.js 22 (checksum-verified), and screenshot tools | built | ordinary machines | `devvm` 6471-6537; `guest/setup-dev.sh` |
| `--parts` / `DEVVM_SETUP_DEV_PARTS` | Chooses parts (`git, screenshots, claude, kaizen, mattpocock, openspec`, `default`, `all`, `+`/`-`); says what it installs and why | built | ordinary machines | `devvm` 6353-6469 |
| Shared Claude token | `DEVVM_CLAUDE_TOKEN_FILE` sent on stdin, stored mode 600, exported from `.bashrc` | built | ordinary machines | `devvm` 6525-6535; `guest/setup-dev.sh` 32-46 |
| PATH and telemetry | `~/.local/bin` on PATH in every shell; `OPENSPEC_TELEMETRY=0` | built | all guests | `guest/setup-dev.sh` 48-60, 140-147 |
| Screenshot tools per family | apt on Debian/Ubuntu; dnf+EPEL+CRB on Rocky; says what Rocky 10 lacks | built | all three families | `guest/setup-dev.sh` 62-104 |
| Next-step hint | Suggests `snapshot dev` to keep the setup across resets | built | libvirt (containers: ssh only) | `devvm` 6538-6550 |

## P. Project extension

| Item | What it does | State | Scope | Source |
|---|---|---|---|---|
| `.devvm/config.env` | Project settings, committed | built | all | `devvm` 1001-1005 |
| `.devvm/provision.sh` | Runs once in a new machine | built | all | see D |
| `.devvm/commands.sh` | `project_cmd_<name>` becomes `devvm <name>`; `PROJECT_USAGE` lines in help; helpers `vm_run`, `vm_ssh`, `vm_git`, `cmd_push` etc. | built | all; not read when libvirt is silent for an unseen machine | `devvm` 1436-1460, 6581-6588 |
| Trust model | A checkout's `.devvm/` runs unasked, like a Makefile | built (documented) | checkouts | README 1160-1162 |

## Q. Host prerequisites and diagnostics

| Item | What it does | State | Scope | Source |
|---|---|---|---|---|
| Prerequisite hints in order | Names the install line for the host family, then the libvirt group, then `devvm setup` | built | Debian, Ubuntu (22.04 without virtiofsd), Rocky (dnf); other families get Debian's line | `devvm` 48-166 |
| libvirt not running | Names `systemctl start libvirtd` or Rocky's sockets | built | Debian/Ubuntu vs el | `devvm` 130-145 |
| Pool reachability | Names the first folder QEMU's user cannot search, before any download | built | `qemu:///system` | `devvm` 80-101, 4496-4499 |
| SELinux label hint | Prints `semanage`/`restorecon` for a pool outside libvirt's folder | built | SELinux enforcing | `devvm` 102-110 |
| Pool not writable | Stops setup and create with `sudo chown` | built | all backends | `devvm` 546-555, 3834-3850 |
| Runs under sudo as the user | Files, downloads, git and SSH stay the invoking user's | built | all | `devvm` 15-24 |
| System PATH | Ignores conda etc. on PATH that would break virt-install | built | all | `devvm` 1185-1186 |
| Docker forward policy on Rocky 10 | DOCKER-USER rules for libvirt's bridge | documented, not verified | Rocky 10 with Docker and nftables | README 37-44 |

## R. CLI conventions

| Item | What it does | State | Scope | Source |
|---|---|---|---|---|
| Help anywhere | `help`, `-h`, `--help` print usage on stdout with exit 0, also outside a repository | built (run: exit 0) | all | `devvm` 827-830, 1094 |
| Commands refuse stray arguments | | built | all | `devvm` 402-407 |
| Unknown command | Usage first, error last, exit 1 | built | all | `devvm` 6589-6593 |
| Hints repeat `-n NAME` | When the name came from `-n` or the environment | built | all | `devvm` 3215-3222 |
| Enter means yes for steps the user started; `[y/N]` for destroy/reset/trust | | built | all | `devvm` 501-509, 1700-1707 |
| `DEVVM_NEXT_HINTS=0` | Leaves out "Next:" hints for tools that drive devvm | built | setup, agent create, add-work | `defaults.env`; `devvm` 589, 3179, 3784 |
| Per-command help | | proposal (deferred) | — | spec open question 4 |

## S. Quality and devvm's own development

| Item | What it does | State | Scope | Source |
|---|---|---|---|---|
| `tests/run.sh [private|lint|unit|e2e|all|FILE]` | Private-data check, shellcheck, 661 unit tests (no VMs), e2e with real VMs/containers | built | maintainers | `tests/run.sh` |
| Pre-push hook | Checks what a push publishes for private data, then runs tests | built | maintainers | `.githooks/pre-push` |
| `tools/check_private_data.py` | Refuses tokens, keys, private IPs, denylisted text | built | maintainers | `tools/check_private_data.py` |
| CI matrix | lint+unit on ubuntu-24.04; unit on 5 host images; e2e on ubuntu-26.04 with 3 guests (Debian, Ubuntu, Rocky), Podman and Docker | built | PRs and manual runs | `.github/workflows/tests.yml` |
| Self-hosting | devvm's own `.devvm/` makes its VM a devvm host (nested KVM) | built | devvm repository | `.devvm/config.env`, `.devvm/provision.sh` |
| Passphrase-key tests | e2e drives ssh/wait/setup-dev at a pseudo terminal with a passphrase key | built | e2e | `tests/pty_drive.py` (name only); requirements "Ways of working" |

---

## History per area

Sizes: files, lines (+/−), test files touched (+lines). "Trailer": the commit message carries an agent's `Co-Authored-By` (Claude Opus 5.5 or Sonnet 5.5). Last change from `git log -L :<function>:devvm` or the file's log.

Overall: 121 commits; 111 carry a Claude trailer (99 Opus, 12 Sonnet: `cee2fca` to `de906d8`), `05370d4` also the bot account; 10 carry none: `1b229a0`, `f361f24`, `dfeb3b7`, `c5e978f`, `7cccbeb`, `69f6307`, `24e2e76`, `ec460ce`, `c6c3ecf`, `428b81b` (all by the owner's personal account).

| Area | Last changed | Introduced by (size) | Reason given | Trailer |
|---|---|---|---|---|
| A Install/version | `install.sh` d219dc6 2026-12-12; `version_line` 0e260b3 2026-12-08 | c071b47 (4 files, +81/−12, no tests); `--version` 0e260b3 (6, +241/−10, 2 test files +134) | "The command is named for what it does, not for its language. install.sh links it into ~/.local/bin ..."; 0e260b3: "devvm --version names the commit." | yes |
| B Settings/setup | `cmd_setup` 61a8dba 2026-12-16; `defaults.env` 130ad28 2026-12-16 | e11fd57 (6, +266, no tests); order/limits 00393ca (8, +346/−61, 5 test +121); names c735692 (4, +182/−181, none) | e11fd57: "Generic settings live in defaults.env, site-specific ones (storage location, SSH key) in the gitignored site.env."; 00393ca: "The site's DEVVM_MAX_VCPUS/RAM_MB/DISK_GB cap the VM size; create refuses a larger VM and a project cannot raise them."; c735692: "Exported variables of the calling shell with generic names such as NETWORK, PACKAGES or VM_NAME no longer override devvm's settings." | yes |
| C Names | `cmd_ls` e5b80b7 2026-12-15; `cmd_use` 583c118 2026-11-04 | 1b229a0 (6, +433/−53, none); `use` 583c118 (6, +271/−44, 2 test +145) | 1b229a0: "Allow managing multiple VMs, by default one per git branch"; 583c118: "for a VM that outlives its branch" | 1b229a0 no; 583c118 yes |
| D Guest image | `image_entry` 05370d4 2026-12-15; `images` 05370d4 | e11fd57 (Debian 13 only); fef2820 (12, +624/−64, 5 test +357); families 25c7d30 (11, +357/−43, 6 test +169) | fef2820 subject: "create --image SPEC and DEVVM_IMAGE: the guest from a table of short names or a URL"; 25c7d30: "Guest side (Werkstatt's change "distros", decisions 8 to 11)"; the why is in requirements ("support both as a host and as a guest all supported stable versions of Debian, Ubuntu and Rocky") | yes |
| E Lifecycle | `cmd_create` 16d685b 2026-12-17; `cmd_stop` f9c3479 2026-12-17 | e11fd57; wait/snapshot b9afb11 (2, +111/−23, none); save 1f8991c (6, +341/−31, 2 test +186) | b9afb11: "With a key that needs a passphrase, every probe failed authentication, so it looked hung for about five minutes."; 1f8991c: "it frees RAM and CPUs and survives a host reboot" | yes |
| F Snapshots/reset | `cmd_reset` f9c3479 2026-12-17 | e11fd57 (snapshot); cee2fca (3, +76/−3, 1 test +13); a69c447 (9, +576/−23, 5 test +362) | cee2fca: "snapshot -u updates an existing snapshot, -l lists, -d deletes."; a69c447: "look into the VM first and list what a revert would lose" | yes (cee2fca Sonnet) |
| G Test runs | `cmd_test` 05370d4 2026-12-15 | 5baa2a1 (13, +740/−15, 9 test +629) | "resets the VM, pushes the branch to an unshared VM, and runs DEVVM_TEST_COMMAND ... it exits with the tests' status." | yes |
| H Shared folders | `shares_fix` f9c3479 2026-12-17 | c3df199 (4, +356/−33, none); served as user 61a8dba (12, +1260/−84, 8 test +699) | c3df199: "create shares the checkout read-write over virtiofs at /workspaces/<folder>"; 61a8dba: "root in a VM could leave setuid-root programs and device nodes in a writable shared folder (N10)" | yes |
| I push/fetch | `cmd_push` ab04b59 2026-12-15 | 1b229a0 (push/fetch first appear; reason none recorded beyond "Allow managing multiple VMs"); `--force` ab04b59 (5, +55/−9, 1 test +24) | ab04b59: "After an amend or rebase on the host, `push` could not update the VM's branch" | 1b229a0 no; ab04b59 yes |
| J SSH safeguards | `ssh_check_forwarding` 05370d4 2026-12-15; `ssh_master_open` e36f7d5 2026-12-15 | host key 1b229a0; d28c2d8 (10, +560/−12, 5 test +391); b88a14f (6, +88/−34, 2 test +58) | d28c2d8: "Every connection devvm makes sets ForwardAgent, ForwardX11 and PermitLocalCommand to no ..."; b88a14f: "create sat silent though the VM was ready" | 1b229a0 no; others yes |
| K cp | `cmd_cp` 433fce8 2026-12-08 | 4b2b2e2 (6, +1514/−2, 2 test +896) | "devvm cp follows docker cp's six rules for files, folders and FOLDER/." | yes |
| L create --from | `create_from_remote` 05370d4 2026-12-15 | ea69005 (6, +1566/−41, 2 test +811) | "clones the remote's .devvm/ definition, shows it and asks whether you trust it before anything is made." | yes |
| M Agent machines | `setup_dev_agent` e36f7d5 2026-12-15; `cmd_add_work` dea9441 2026-12-08 | 433fce8 (12, +2939/−124, 8 test +1870); add-work 203cc68 (6, +437/−2, 2 test +273); enrolment options 2e7ae06 (5, +292/−26, 1 test +188) | 433fce8: "An agent machine has no shared folder, no forwarded agent and no personal git identity"; 2e7ae06: none recorded beyond "Refs uellue-bot/devvm#7" (reason in requirements F11: "so that `werkstatt create` can name the enrolment without editing `site.env`") | yes |
| N Containers | `container_create` f0a4ef0 2026-12-15 | 05370d4 (20, +3398/−144, 11 test +1748) | "makes a machine in a container instead of a VM; every later command finds the backend from the machine." | yes (+ bot account) |
| O setup-dev | `cmd_setup_dev` 4d217cf 2026-12-15; `guest/setup-dev.sh` 56b75ed 2026-12-15 | 1b229a0 (`guest/setup-dev.sh`); token be74a09 (4, +60/−3, none); kaizen fab53b7 (3, +31/−5, none); parts 56b75ed (9, +570/−70, 3 test +284) | be74a09: "Re-created VMs then need no login."; 56b75ed: "A user who wanted only the git identity had no way to ask for it." | 1b229a0 no; others yes |
| P Project extension | commands.sh handling 05370d4 2026-12-15 | 8d96122 (5, +331/−289, none) | "devvm/ no longer contains anything specific to this repository, so that it can be used for other projects" | yes |
| Q Host diagnostics | `pool_unreachable`/`prerequisites_hint` c175f47 2026-12-16 | 08a64cd (10, +510/−29, 5 test +355); families 25c7d30 | 08a64cd: "create starts the default network first and removes its disk when it fails; hints name -n NAME ..."; 0e260b3: "hints ... come in the order they are needed" | yes |
| R CLI conventions | `create_size` 2a7b092 2026-12-15; `DEVVM_NEXT_HINTS` 40f197a 2026-12-15 | a15003f (2, +16/−6, none); 00393ca; 2649ab5 (7, +142/−25, 3 test +88) | 2649ab5: "a developer who skims the README and then follows only what devvm prints reached a VM ..."; 2a7b092: "confirm a step the person started: Enter means yes" | yes |
| S Quality/CI | `tests.yml` 428b81b 2026-12-17 | 5baa2a1 (tests); e71de32 (1, +58); 81cb6a7 (13, +700/−25, 7 test +386); matrix 69f6307 (1, +50/−5) | e71de32: "Checked locally with act (lint-unit job)"; 81cb6a7: "tests/run.sh (lint and unit) took 118 s."; 69f6307 and 428b81b: none recorded | e71de32 Sonnet; 81cb6a7 yes; 69f6307, 428b81b no |

---

## Variants found, per axis

- **Backend:** libvirt (default), podman, docker (`--backend`, `DEVVM_BACKEND`), fixed for the machine's life; `DEVVM_CONTAINER_TOOLS` subsets podman/docker.
- **Machine kind:** ordinary, agent (`--agent`/`--no-agent`, `DEVVM_AGENT_DEFAULT`); unmarked agent (status/destroy only).
- **Origin:** from a checkout; from a Git remote (`create --from`).
- **Workspace:** shared checkout; unshared with push/fetch; cloned in the VM (from remote); plus `DEVVM_MOUNTS` bind (rw/ro) and volume.
- **Guest:** debian:13, ubuntu:22.04/24.04/26.04, rocky:9/10; cloud image by URL (family debian/ubuntu/el, libvirt only); OCI reference (containers only).
- **Guest family behaviour:** debian/ubuntu/el for Docker packages, admin group, el restart, setup-dev package tool (apt/dnf+EPEL+CRB/other).
- **Host family:** debian, ubuntu (22.04 without virtiofsd package), el (Rocky: qemu user, socket units, SELinux), other (Debian's line).
- **Who serves shares:** devvm's own virtiofsd as the user; libvirt's virtiofsd as root (warning); session libvirt as user; container bind mount.
- **Container id mapping:** rootless Podman (writable shares OK); rootful Podman or Docker without userns (writable shares refused); Docker rootless/userns-remap (allowed); unknown (refused).
- **Container networking:** Podman loopback port; Docker own network.
- **Container init:** tini (Debian, Ubuntu, Rocky 9 via EPEL), catatonit (Rocky 10).
- **GPU:** docker `--gpus all`, podman CDI, libvirt refused.
- **libvirt URI:** `qemu:///system` (default) vs other.
- **AppArmor:** unix mediation on (rule required, `DEVVM_APPARMOR_CHECK`) vs off.
- **Snapshots:** live vs refused with a share on old QEMU/virtiofsd; offline snapshot reset boots.
- **setup-dev:** six parts with `default`/`all`/`+`/`-`; ordinary vs agent (enrolment).
- **SSH key:** without passphrase; in agent; passphrase at a terminal (prompt once in `wait`, ControlMaster in agent setup-dev); no terminal (refused with `ssh-add`).
- **Invocation:** user in libvirt group; root; under sudo; without libvirt (container tools only).
- **CI matrix:** lint-unit ubuntu-24.04; unit-hosts debian:13, ubuntu:22.04, ubuntu:26.04, rocky 9, rocky 10; e2e on ubuntu-26.04 with debian:13, ubuntu:24.04, rocky:9.

## Differences between text and code

1. README "Usage" (lines 203-205): `devvm --help` outside a git repository "fails ... (a known defect)". Code allows help without a branch (`devvm` 1094, fixed in b2b96c8); run outside a repository: exit 0. README out of date.
2. `design/spec.md` "Tests and CI": "Actions are pinned to major tags (`actions/checkout@v7`), not commit SHAs". The workflow pins `actions/checkout@3d3c42e…` (a commit SHA, v7.0.1).
3. `design/spec.md` "Tests and CI" names lint+unit on ubuntu-24.04 and e2e on ubuntu-26.04 only; the workflow also has the unit-hosts matrix (5 host images) and an e2e matrix of 3 guests with Podman and Docker (69f6307). The spec's components table lists only `e2e/lifecycle.sh` (also `containers.sh`, `shares.sh` exist) and none of `container/`, `tools/`, `images`, `.githooks/`.
4. `design/spec.md` "Privileges": the packages looked for are `virsh`, `virt-install`, `qemu-img`; the code also requires `setfacl` (`devvm` 116-124), as README and requirements N7 say.
5. `design/spec.md` header says "as of 2026-11-04"; its content runs to 2026-12-17.
6. README "Configuration" (line 130): pool "traversable by the `libvirt-qemu` user"; on Rocky the code names `qemu` (`devvm` 77-79). The README says so elsewhere (line 319).
7. README "Prerequisites": Ubuntu 22.04 hosts "supported"; requirements say Ubuntu 22.04 as a host "only in unit tests in a container, not with VMs", and CI runs it only in unit-hosts.
8. `devvm init` writes the comment "# Debian packages installed in the VM" (`devvm` 714); packages are the guest family's own names since 25c7d30.
9. Usage text of `create --image` names a short name or a cloud image URL; the code also takes an OCI reference for containers (`devvm` 4040-4046), which the README says and the help does not.
10. `ls -a` is accepted and changes nothing (`devvm` 5457-5459); the help does not mention it (consistent with requirements F16, noted only).
