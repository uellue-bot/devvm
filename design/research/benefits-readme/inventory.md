# Inventory of what devvm offers (step 2 of the benefits argumentation)

Written by a sub-agent (Opus) from the brief `brief-inventory.md`; not reviewed by a person.
Worktree at `fee07f5` (branch of 2026-12-17).

**Sources read.** Code read in full: `defaults.env`, `install.sh`, `images`, `tools/image-entry`, `guest/setup-dev.sh`, `container/Containerfile`, `container/devvm-start`, `.devvm/config.env`, `.devvm/provision.sh`. Code of `devvm` (5699 lines) read in parts: the head (lines 1-230: settings order, `sudo`, prerequisites, agent mark, container tools), `cmd_setup`, `check_limits`, `cmd_create`, `create_from_remote`, the ssh section (`ssh_check_forwarding` and neighbours), shared folders and the root/setuid checks (`check_shares` to `warn_shares`), project commands (`commands.sh`), `unpushed_report`/`cmd_reset`, `cmd_test`, `setup_dev_agent`, `ssh_master_open`, `cmd_status`, `cmd_destroy`, `cmd_start`/`save`/`stop`, `cmd_use`, `cmd_ls`, `cmd_prune`, `cmd_push`, the `cp` functions; mostly through their comments and messages, not line by line. `cloud-init/user-data.tmpl`: its comments and keys only. Run: `./devvm --help` and `./devvm <command> --help` for every command (read-only), and `devvm --help` outside a repository. Tests: the names of every test function in `tests/unit/*.sh` and `tests/e2e/*.sh`, the head of `tests/e2e/lifecycle.sh`, one test body (`test_help_outside_a_git_repository`), and the job matrix of `.github/workflows/tests.yml`; no test was run. Specifications: `design/requirements.md` sections Users, F11 to F17, N1 to N10, Operating conditions, Known limitations (read); `design/spec.md` headings and its Open questions (read). `README.md`: headings, the opening, and grep for single claims. History: `git log --since=2026-12-12 --shortstat`, the bodies of the large commits named in the brief and of the commits that added each test file. Tracker items (8, with `werkstatt-read`): uellue-bot/devvm#28, #29, #7, #3, #5; uellue-bot/werkstatt#107, #108; modama-rdm/devvm#23. Behaviour taken from a text only: everything marked "documented, not verified" below. Not run: no `create`, no machine, no test suite, no CI; behaviour of containers and GPUs comes from code and test names, not from a run.

Legend of the "Who" column: **Dev** developer; **DevA** developer with a coding agent; **TR** test runner; **TFC** tester of a fixed commit; **LL** developer with a long-lived VM; **AP** agent that pushes by itself; **HO** host owner; **DD** devvm developer; **FV** first visitor of the public README; **AIM** agents inside agent machines; **EN** Werkstatt's enrolment.

State: **built** (on the default branch), **specified, not built**, **proposal**, **documented, not verified** (only a text backs it).

---

## 1. Install, update, version

| Item | What it does for its user | Who | State | Scope | Source |
|---|---|---|---|---|---|
| One-line install without root | Links the `devvm` command into `~/.local/bin` from a clone (cloning it first if needed), and says what to do next (PATH, missing `virt-install`, `devvm setup`). | FV, Dev, HO | built | all hosts | `install.sh`; `tests/unit/install.sh` |
| Install of a fixed version | A clone checked out at a tag or commit is linked as it is, without pulling. | Dev, EN | built | all | `install.sh`; `test_install_from_a_detached_clone`, `test_a_first_install_does_not_pull` |
| `devvm update` | Updates devvm itself with a fast-forward pull of its clone. | Dev | built | all | `cmd_update` |
| `devvm version` / `--version` | Says which commit runs, its date, and whether it is a release (on `stable`) or a candidate, without the network and without libvirt. | Dev, EN | built | all | `cmd_version`, `version_line`; `test_version_*` (F12) |

## 2. Site setup and settings

| Item | What it does for its user | Who | State | Scope | Source |
|---|---|---|---|---|---|
| `devvm setup` | Asks a few questions once (storage folder, SSH key, agent-machine default, agent account) and writes the personal site settings; Enter keeps or accepts. | Dev, HO, FV | built | all; without libvirt it asks only what containers need | `cmd_setup`; `tests/unit/setup.sh` |
| Checked storage folder | Stops `setup` and `create` with what to do when the folder cannot be written or traversed by QEMU, and prints the SELinux labelling lines on Rocky. | Dev, HO | built | libvirt; SELinux hint on Rocky | `cmd_setup`, `pool_unreachable`, `selinux_pool_hint` |
| Missing prerequisites named in order | Says which host packages are missing with the install line for the host's family, then the `libvirt` group, then `setup`. | FV, Dev | built | install line for Debian, Ubuntu (22.04 own line), Rocky; Debian line elsewhere | `prerequisites_hint`, `host_install_line`; `tests/unit/hints.sh` |
| Layered settings | Defaults < site < project < environment, so a project carries its own VM settings and a one-off override needs no file edit. | Dev, HO | built | all | `defaults.env`, head of `devvm`; `test_precedence_defaults_site_project_env` |
| Site size limits | The host owner caps vCPUs, RAM and disk per VM; a project cannot raise them. | HO | built | all backends at `create` | `check_limits`; `test_site_limits_refuse_a_larger_vm`, `test_a_project_cannot_raise_the_site_limits` |
| Size confirmed at create | At a terminal, create shows each size with where it was set, lets you change it and confirms; without a terminal it says the values. | Dev | built | all | `create_size` (uellue-bot/devvm#22) |
| `devvm init` | Creates `.devvm/config.env` for a project. | Dev | built | all | `cmd_init` |
| Settings only the site can set | Agent forwarding, the agent-machine default, container tools and limits cannot be loosened by a project's files or (for some) the environment. | HO, Dev | built | all | `SITE_ENV` read-only, `site_value`; `test_a_checkouts_commands_cannot_allow_dash_a` |
| Next-step hints switchable | `DEVVM_NEXT_HINTS=0` leaves out "Next:" lines for a tool that runs the next step itself. | EN | built | `create --agent`, `add-work`, `setup` | `defaults.env`; `test_no_next_hints_after_create_with_devvm_next_hints_0` |

## 3. Machine names and finding a machine

| Item | What it does for its user | Who | State | Scope | Source |
|---|---|---|---|---|---|
| One VM per branch or worktree | Each checkout gets its own machine, named after project and branch, with no name to invent. | Dev | built | all; a detached HEAD gets none | `branch_vm`, `default_prefix`; `test_vm_name_from_branch`, `test_linked_worktree_uses_main_repository_name` |
| `-n VM` / `DEVVM_VM_NAME` | Acts on any machine by name, also from outside its checkout. | Dev, LL | built | all | head of `devvm`; `test_option_n_selects_vm` |
| `devvm use` | Keeps one VM for a checkout across branch switches, per worktree. | LL | built | all | `cmd_use`; `tests/unit/use.sh` |
| `devvm ls` | Lists every machine on the host, of all backends and projects, agent machines too, marks this checkout's with `*` and says how to reach a listed one. | Dev, LL, AP | built | libvirt, Podman, Docker | `cmd_ls`; `test_ls_lists_vms_and_containers_in_one_table` (modama-rdm/devvm#23) |
| One name space | A name is unique across libvirt, Podman and Docker; a name held twice stops devvm and is marked in `ls`. | Dev | built | all backends | `machine_find`; `test_a_name_in_libvirt_and_a_container_stops_devvm` |
| Same-looking branch names collide | `a/b` and `a-b` map to the same VM name, undetected. | Dev | built (accepted limitation) | all | requirements, Known limitations |

## 4. Creating a machine

| Item | What it does for its user | Who | State | Scope | Source |
|---|---|---|---|---|---|
| `devvm create` | Downloads the base image, makes and starts the machine, waits for provisioning and takes snapshot "clean", in one command. | Dev, FV | built | libvirt (snapshot); containers without snapshot | `cmd_create`, `create_finish` |
| Ready guest | User with your uid/gid, passwordless sudo, Docker and the project's packages, from cloud-init. | Dev, DevA | built | Docker: libvirt guests of all families (Rocky: Docker CE); not in containers | `cloud-init/user-data.tmpl`, `image_docker_packages`, `defaults.env` |
| Project packages and provisioning | `DEVVM_PACKAGES` and `.devvm/provision.sh` run in each new machine; a failed provisioning fails `create` with the end of the log. | Dev | built | all | `defaults.env`, `cmd_wait`; N6 |
| `devvm wait` | Waits until cloud-init and provisioning are finished, saying what it waits for. | Dev | built | all | `cmd_wait` |
| `--no-wait` | Returns after the start, for scripts. | Dev | built | ordinary machines; refused with `--from` | `cmd_create` |
| Clean-up on failure | An interrupted or failed create leaves no disk or half machine behind and says so. | Dev | built | libvirt, containers | `create_cleanup`, `container_create_cleanup`; `test_create_interrupted_*` |
| Early refusals | Bad image spec, too small a disk, unreachable pool, inactive network: stopped before anything is downloaded or made. | Dev | built | libvirt (pool, network, disk); all (spec) | `cmd_create`; `test_create_refuses_a_bad_spec_before_anything`, `test_a_disk_smaller_than_the_image_is_refused` |
| One virt-install at a time per pool | Parallel creates do not trip over each other. | Dev, EN | built | libvirt | `virt_install_lock` (8ea7c00) |
| Next-step hints | Every create ends with the next command, repeating `-n NAME` where given. | FV, Dev | built | all | `next_steps`; `tests/unit/hints.sh` |

## 5. Guest images

| Item | What it does for its user | Who | State | Scope | Source |
|---|---|---|---|---|---|
| `--image SPEC` / `DEVVM_IMAGE` | Chooses the guest by short name (`debian:13` default, `ubuntu:22.04`, `24.04`, `26.04`, `rocky:9`, `rocky:10`). | Dev, FV | built | libvirt and containers (key `oci`) | `images`, `image_entry`; `tests/unit/image.sh` |
| Own cloud image by URL | Any qcow2 with its sha256 and family (`debian`, `ubuntu`, `el`); unknown osinfo falls back. | Dev | built | libvirt only (OCI reference: containers) | `image_spec`, `image_osinfo`; `test_a_url_with_checksum_and_family` |
| Pinned, checksum-verified images | Each short name is a dated build with its sha256; a download that differs is not used. | Dev, HO | built | libvirt | `images`, `image_download`; `test_a_download_with_another_checksum_is_not_used` (N3) |
| End-of-support dates | A unit test fails once a release's support ended, so the table keeps only supported guests. | DD | built | table | `images` key `eol`; `test_every_entry_is_complete_and_supported` |
| `devvm images [SPEC]` | Lists the short names, or checks a spec as create would, without downloading. | Dev | built | all | `cmd_images` |
| `devvm prune` | Deletes base images no disk or setting uses and not touched for 7 days, and unused devvm container images. | Dev, HO | built | libvirt pool; Podman, Docker images | `cmd_prune`, `container_prune` |
| `tools/image-entry` | Prints a new table line from the distribution's checksum file over HTTPS. | DD | built | Debian, Ubuntu, Rocky | `tools/image-entry` |
| Screenshot tools on Rocky 10 | Xvfb and xdotool are missing; setup-dev says the hallway test by eye cannot run there. | DevA | built (limitation) | Rocky 10 | `guest/setup-dev.sh` |

## 6. Shared folders and mounts

| Item | What it does for its user | Who | State | Scope | Source |
|---|---|---|---|---|---|
| Shared checkout | The checkout is in the VM read-write at `/workspaces/<folder>`: edit on the host, run in the VM. | Dev, DevA | built | libvirt (virtiofs) and containers (bind); not agent machines | `plan_mounts`, `defaults.env` (F2) |
| Same owner on both sides | Files in shared folders belong to you on host and in the VM. | Dev | built | libvirt; rootless Podman keep-id | cloud-init uid/gid; `--userns=keep-id` |
| Linked worktrees and submodules work | `git` in the VM works for a linked worktree, its git directory shared too. | Dev | built | shared checkout | `guest_git_links`; `test_linked_worktree_shares_git_dir` (F3) |
| `DEVVM_MOUNTS` | More host folders (rw or read-only) and VM-local volumes, in devcontainer `mounts` syntax with its variables. | Dev | built | all; agent machines volumes only | `plan_mounts`; `tests/unit/mounts.sh` (F4) |
| Missing mount source stops | create, start and reset refuse when a shared folder is gone, naming where it is set. | Dev | built | libvirt | `check_shares`; `test_start_and_reset_refuse_when_a_shared_folder_is_gone` |
| Setuid warning for writable shares | Warns that root in the VM can leave a root-owned setuid program in a writable shared folder. | Dev, HO | built | libvirt on `qemu:///system` only | `warn_writable_shares` (N10) |
| Writable share refused where root is root | Refuses a writable shared folder for Docker (and rootful Podman) where ids are not mapped; start warns for older machines. | Dev, HO | built | Docker, rootful Podman | `refuse_unmapped_share`, `ids_unmapped_reason`; `test_docker_refuses_a_writable_shared_folder` |
| Unprivileged virtiofsd | devvm would run virtiofsd as the user, closing the setuid gap for VMs. | HO | specified, not built | libvirt | N10 "the later fix" |
| Mounts fixed at create | Changing mounts means re-creating the machine. | Dev | built (limitation) | all | requirements, Known limitations |

## 7. Unshared mode: push and fetch

| Item | What it does for its user | Who | State | Scope | Source |
|---|---|---|---|---|---|
| `DEVVM_SHARE_WORKSPACE=0` | A VM that shares nothing with the host gets commits by `push` instead. | TFC, DevA | built | all backends | `defaults.env` (F5) |
| `devvm push [--force] [REF]` | Pushes a branch into the VM's checkout, with submodules; `--force` after an amend or rebase. | TFC | built | unshared machines; refused for a shared one | `cmd_push`; `tests/unit/push_fetch.sh` |
| `devvm fetch` | Brings the VM's branches back as `devvm-<name>/*` for review on the host. | TFC, DevA | built | unshared machines | `cmd_fetch` |

## 8. Access: SSH

| Item | What it does for its user | Who | State | Scope | Source |
|---|---|---|---|---|---|
| `devvm ssh [CMD]` | Logs in or runs a command, both in the workspace. | Dev | built | all; containers through a port on 127.0.0.1 | `cmd_ssh`, `vm_ssh` |
| Verified host key | The host key is made on the host, so the first login is verified; a re-created VM keeps it. | Dev | built | ordinary machines; agent machines get a new one | `write_known_hosts`, `cmd_create` (N2) |
| No credentials forwarded | No agent, X11 or local command on any devvm connection, whatever `~/.ssh/config` says. | Dev, DevA, HO | built | all | `ssh_check_forwarding`; `tests/unit/ssh_options.sh` (N1) |
| `-A` only by site opt-in | Agent forwarding refused unless `site.env` allows it, then with a warning; never into an agent machine. | Dev, HO | built | all | `defaults.env`, `ssh_check_forwarding` |
| No shared SSH master | devvm's connections do not hang on your other SSH sessions. | Dev | built | all | b88a14f (N2) |
| Passphrase asked once | setup-dev at a terminal asks for a key's passphrase once, no ssh-agent needed. | Dev, EN | built | setup-dev | `ssh_master_open` (F11) |
| Key with a passphrase recognised | start/wait tell "needs a passphrase" from "no SSH". | Dev | built | all | `probe_ssh`; `tests/unit/ssh_probe.sh` |
| `devvm ip` | Prints the address (container: 127.0.0.1:PORT). | Dev | built | all | `vm_ip`, `container_addr` |

## 9. Lifecycle

| Item | What it does for its user | Who | State | Scope | Source |
|---|---|---|---|---|---|
| `start` / `stop` | Start (boot, restore, resume) and shut down, each waiting until done. | Dev, LL | built | all; containers start/stop | `cmd_start`, `cmd_stop`; `test_start_and_stop_a_container` |
| `save` | Frees RAM and CPUs, survives a host reboot; start restores it. | LL | built | libvirt only | `cmd_save` (F13) |
| Clock set after restore/reset | The guest clock is set from the host after a restore or revert. | Dev | built | libvirt | `sync_clock` |
| Network started when needed | start and reset start libvirt's inactive network. | Dev | built | libvirt | `ensure_network` (modama-rdm/devvm#17) |
| `status [-v]` | State, size, workspace, snapshots, checkouts, GPU and enrolment used. | Dev, AP | built | all | `cmd_status` |
| `destroy [-y]` | Removes the machine, disk and snapshots after asking; keeps base image and host key (agent machine: key goes). | Dev | built | all | `cmd_destroy`, `container_destroy` |

## 10. Snapshots and reset

| Item | What it does for its user | Who | State | Scope | Source |
|---|---|---|---|---|---|
| Snapshot "clean" at create | A known state to go back to, right after provisioning. | Dev, TR | built | libvirt only | `create_snapshot_clean` |
| `snapshot` create/update/list/delete | Named snapshots of the VM. | Dev | built | libvirt only | `cmd_snapshot`; `tests/unit/snapshots.sh` (F7) |
| `reset [-y] [SNAP]` | Reverts to a snapshot in seconds. | Dev, TR | built | libvirt only | `cmd_reset` |
| Unpushed work listed before reset | Lists changed files, unpushed commits and stashes in the VM's repositories and asks before discarding. | Dev, DevA | built | repositories directly in the VM user's home | `unpushed_report`; `tests/unit/unpushed.sh` |
| Live snapshot refused where QEMU fails | Names the commands to snapshot while off. | Dev | built | Ubuntu 24.04 hosts with a share | 11694ff; README Prerequisites |
| Containers refuse snapshots, reset, save | Says what to do instead. | Dev | built | Podman, Docker | `container_refuse`; `test_snapshots_reset_and_save_are_refused` |

## 11. Test runs

| Item | What it does for its user | Who | State | Scope | Source |
|---|---|---|---|---|---|
| `devvm test [ARGS]` | Resets to "clean", pushes the branch to an unshared VM, runs the project's test command, exits with its status. | TR, Dev | built | libvirt; containers only with `--no-reset`; machines from a remote only `--no-reset` | `cmd_test`; `tests/unit/test_command.sh` (F8) |
| `--snapshot`, `--no-reset`, `-y` | Choose the starting state, skip the reset, or skip the question. | TR | built | as above | `cmd_test` |

## 12. Copying files

| Item | What it does for its user | Who | State | Scope | Source |
|---|---|---|---|---|---|
| `devvm cp` | Copies a file or folder in or out by `docker cp`'s rules, over the verified SSH connection. | TFC, Dev, AP | built | all backends | `cmd_cp`, `cp_in`, `cp_out`; `tests/unit/cp.sh` (F14) |
| Safe copy out | Unpacks into a new folder first, refuses links leading out and stops at a link in the destination; text from the VM shown as plain ASCII. | Dev, HO | built | out of a machine | `cp_links`, `cp_out` |
| No bound on size | A VM can fill the destination disk. | Dev | open question | cp out | spec Open question 9 |

## 13. Project configuration

| Item | What it does for its user | Who | State | Scope | Source |
|---|---|---|---|---|---|
| `.devvm/config.env` | Project settings committed with the project. | Dev | built | all | head of `devvm` (F9) |
| `.devvm/provision.sh` | Project provisioning run once in each new machine. | Dev | built | all | cloud-init `user_data_extra` |
| `.devvm/commands.sh` | Project-specific devvm commands (`project_cmd_<name>`), listed in help. | Dev | built | all; withheld when libvirt cannot say whether the VM is an agent machine | `project_commands_withheld`; `test_usage_lists_project_commands` |
| Trust model of a checkout | A checkout's `.devvm/` runs unasked, like a Makefile. | Dev | built | checkouts | N9 |

## 14. A machine from a Git remote

| Item | What it does for its user | Who | State | Scope | Source |
|---|---|---|---|---|---|
| `create --from REMOTE` | Makes a machine without a local checkout; the VM clones its work repository itself. | AP, EN | built | all backends | `create_from_remote`; `tests/unit/from_remote.sh` (uellue-bot/devvm#3) |
| Trust question for the remote's `.devvm/` | Shows the definition and asks once whether you trust exactly that content, again with the diff when it changed. | AP, Dev | built | `--from`; `--trust-unread-definition` skips it | `create_from_remote`, `trust_answered` (N9) |
| `--commit`, `--work`, `--branch` | Pin the definition's commit and name the work repository and branch separately. | AP | built | `--from` | `create_from_remote` |
| Stored definition | The machine keeps its definition, image, backend and GPU choice for later commands. | AP | built | `--from` | `definition_write` |
| `.devvm/` trust question for a checkout | Would ask for a checkout's `.devvm/` too. | Dev | proposal (lean: not now) | checkouts | spec Open question 7, d3-c |

## 15. Agent machines

| Item | What it does for its user | Who | State | Scope | Source |
|---|---|---|---|---|---|
| `create --agent --from` | A machine marked for life that shares nothing, gets no forwarded agent, no git identity and no shared Claude token. | AP, EN, HO | built | libvirt (mark in metadata) and containers (label) | `vm_mark`, `container_mark`; `tests/unit/agent_machine.sh` (F15) |
| Fail-closed mark | A mark that cannot be written leaves no machine; one that cannot be read stops the command; no project file or environment can change it. | HO, EN | built | all | `vm_mark`; `test_a_mark_that_cannot_be_read_stops_the_command` etc. |
| Agent default per workstation | `DEVVM_AGENT_DEFAULT=1` in site.env makes agent machines the default; `--no-agent` for an ordinary one. | HO | built | site.env only | `cmd_create`; `test_the_default_of_the_site_makes_an_agent_machine` |
| New host key on re-create | A re-created agent machine cannot be taken for the old one. | HO | built | agent machines | `cmd_destroy` (N2) |
| `setup-dev` runs the site's enrolment | Runs a pinned enrolment commit with the machine's own Claude token on stdin, options kept per machine and shown by status. | EN, AIM, HO | built | agent machines | `setup_dev_agent`; `tests/unit/enrolment.sh` |
| `add-work REMOTE` | Clones one more work repository into an agent machine and passes it to the enrolment. | AP, AIM | built | agent machines made with `--from` | `cmd_add_work`; `tests/unit/add_work.sh` |
| Agent account named | `setup` records the bot's login; create says when a remote belongs to it. | HO | built | site.env | `cmd_setup` |

## 16. Development setup (Claude Code)

| Item | What it does for its user | Who | State | Scope | Source |
|---|---|---|---|---|---|
| `setup-dev` | Copies your git identity and installs Claude Code, the kaizen plugin, Matt Pocock's skills, OpenSpec with Node.js, and terminal-screenshot tools. | DevA | built | ordinary machines; Debian/Ubuntu/Rocky guests (apt or dnf) | `guest/setup-dev.sh`, `cmd_setup_dev` (F11) |
| `--parts` / `DEVVM_SETUP_DEV_PARTS` | Choose or leave out parts (e.g. only git identity). | DevA, Dev | built | ordinary machines | `setup_dev_parts`; `tests/unit/setup_dev_parts.sh` |
| Shared Claude token, opt-in | A token file in site.env makes Claude log in without asking in every VM. | DevA | built | ordinary machines only | `DEVVM_CLAUDE_TOKEN_FILE`, `guest/setup-dev.sh` |
| Tools on PATH for `devvm ssh CMD` | `~/.local/bin` and the token reach non-login shells. | DevA | built | all guests | `guest/setup-dev.sh` |
| OpenSpec telemetry off | Set for every shell. | DevA | built | where openspec is installed | `guest/setup-dev.sh` |
| Node.js verified | Latest 22 LTS from nodejs.org, checksum checked, into `~/.local`. | DevA | built | amd64 guests | `guest/setup-dev.sh` |

## 17. Machines in containers

| Item | What it does for its user | Who | State | Scope | Source |
|---|---|---|---|---|---|
| `--backend podman\|docker` | Makes a container instead of a VM; later commands work the same. Default `libvirt`. | Dev, AP, EN | built | Podman, Docker | `container_create`, `defaults.env`; `tests/unit/containers.sh`, `tests/e2e/containers.sh` (F16) |
| Works without libvirt | On a host with only Podman or Docker, devvm still works and `setup` asks nothing libvirt needs. | Dev, FV | built | hosts without libvirt | `LIBVIRT_OFF`; `test_ls_on_a_host_without_libvirt` |
| Image built from the distribution | devvm builds its machine image on the distribution's own container image, with cloud-init and sshd, no systemd. | Dev | built | Debian, Ubuntu, Rocky images | `container/Containerfile`, `container/devvm-start` |
| `--gpu` | Gives a container all host NVIDIA GPUs after checking the toolkit (Docker runtime, Podman CDI). | Dev, AP | built | Podman, Docker; refused for VMs | `container_gpu_args`; `test_gpu_*` |
| GPU in VMs | Passthrough for libvirt. | Dev | specified, not built (plan only) | libvirt | F16 "not yet for VMs"; uellue-bot/werkstatt#108 |
| Tools that do not answer | create refuses while an installed tool does not answer; `DEVVM_CONTAINER_TOOLS` leaves one out. | Dev, HO | built | Podman, Docker | `container_tools_probe`; `test_create_refuses_while_a_tool_does_not_answer` |
| Docker forward-policy note | Says when LAN hosts could reach a Docker machine's ports. | HO | built | Docker, devvm as root | `docker_forward_check` |
| Not in containers | No snapshots, reset, save, systemd services or Docker inside. | Dev | built (refused with what to do) | Podman, Docker | F16, `container_refuse` |

## 18. CLI behaviour and messages

| Item | What it does for its user | Who | State | Scope | Source |
|---|---|---|---|---|---|
| `devvm --help` anywhere | Help on stdout, exit 0, also outside a repository. | FV, Dev | built | all | `usage`; `test_help_outside_a_git_repository` |
| Per-command help | `devvm <cmd> --help` prints an error (or the whole usage for `snapshot`), not scoped help. | Dev | specified, not built (deferred) | all | spec Open question 4; observed run |
| Arguments checked | Commands refuse arguments they do not take; a missing VM is said at once. | Dev | built | all | `no_args`; `test_commands_reject_arguments_they_do_not_take` (N5, N6) |
| Questions default sensibly | Confirming steps take Enter as yes; guarding ones (destroy, reset, trust) stay no; without a terminal they fail and say how to skip. | Dev | built | setup, create, destroy, reset, test | `confirm`, `setup_ask` (F17) |
| devvm's own words | libvirt errors are replaced by devvm messages with what to do (start libvirt, group, packages). | FV, Dev | built | all | `libvirt_start_hint` etc. (N5) |
| Works under sudo | Files, downloads and SSH stay the invoking user's. | Dev | built | all | head of `devvm` (N4) |
| No root for daily use | Membership in the `libvirt` group is enough. | Dev | built | libvirt `qemu:///system` | `in_libvirt_group` (N4) |

## 19. Developing devvm

| Item | What it does for its user | Who | State | Scope | Source |
|---|---|---|---|---|---|
| Self-hosting | devvm's own `.devvm/` makes its VM a devvm host with nested VMs, and `devvm test` runs devvm's tests there. | DD | built | libvirt with nested KVM | `.devvm/provision.sh`, `.devvm/config.env` |
| `tests/run.sh` | Private-data check, shellcheck and ~520 unit tests in about 20 s; e2e with real VMs and containers. | DD | built | unit: 5 host images in CI; e2e: guests debian:13, ubuntu:24.04, rocky:9 on ubuntu-26.04 | `tests/run.sh`, `.github/workflows/tests.yml` (N8) |
| pre-push hook | Runs the private-data check and the tests before every push. | DD | built | all | `.githooks/pre-push` (81cb6a7) |

---

## Per area: last change, introducing change, reason

Sizes are of the commit that introduced the area (files changed, lines added/removed, test files touched).

| Area | Last changed | Introduced by (size) | Reason given |
|---|---|---|---|
| 1 Install, update, version | 2026-12-14 (0ab22b7, install tests) | c071b47, 2026-11-03 | F12: "Installation and update from a git clone, without root" |
| 2 Setup and settings | 2026-12-15 (40f197a, 1274cba, 2a7b092) | e11fd57, 2026-10-27; `setup` tests 08a64cd (10 files, +510/-29, 5 test files) | 08a64cd: "First use on a fresh host: create, setup and the hints"; Refs uellue-bot/devvm#10 |
| 3 Names, `use`, `ls` | 2026-12-15 (c41f445, 2a7b092) | 1b229a0; `use` 583c118 (6 files, +271/-44, 2) | 583c118: "for a VM that outlives its branch"; ls: principal on modama-rdm/devvm#23: "`devvm ls` now lists every machine on the host" |
| 4 Create | 2026-12-15 (8c771bd) | e11fd57, 2026-10-27 (no tests) | e11fd57: "to run the deploy/ services and Docker-based tests isolated from the host" |
| 5 Guest images | 2026-12-15 (05370d4, key `oci`) | fef2820, 2026-12-12 (12 files, +624/-64, 5) | uellue-bot/werkstatt#107: "so that users are not limited to our choices" |
| 6 Shared folders | 2026-12-15 (f0a4ef0, 8c771bd, 4a6052e) | 1b229a0/c3df199; tests 5baa2a1 | N10 probe: "root made a copy of `/bin/sh` in the shared checkout that was `-rwsr-xr-x root:root` on the host"; principal: "Yes let's fix that here" |
| 7 Push, fetch | 2026-12-15 (ab04b59) | c3df199; tests 08a64cd | users table: "Keeps a long-lived VM that shares nothing with the host and receives commits by push" |
| 8 SSH | 2026-12-15 (b88a14f, a215cad, b2bd539) | d28c2d8, 2026-12-08 (10 files, +560/-12, 5) | d28c2d8: "Every connection devvm makes sets ForwardAgent, ForwardX11 and PermitLocalCommand to no"; b88a14f: "create sat silent though the VM was ready" |
| 9 Lifecycle | 2026-12-15 (240b1f5, 82a6dbc) | save: 1f8991c, 2026-11-04 (6 files, +341/-31, 2) | 1f8991c: "it frees RAM and CPUs and survives a host reboot" |
| 10 Snapshots, reset | 2026-12-15 (f0a4ef0) | snapshots tests 73857cd; unpushed a69c447, 2026-12-08 (9 files, +576/-23, 5) | a69c447: "look into the VM first and list what a revert would lose" |
| 11 Test runs | 2026-12-08 (a69c447) | 5baa2a1, 2026-11-03 (13 files, +740/-15, 9) | users table: "Runs the project's tests from a known VM state and gets their exit status" |
| 12 cp | 2026-12-15 (2a7b092) | 4b2b2e2, 2026-12-08 (6 files, +1514/-2, 2) | uellue-bot/devvm#5: "Without a shared folder there is no quick way to get one file out of a VM or into it"; owner: "follow docker here, as far as practical / applicable" |
| 13 Project configuration | 2026-12-15 | e11fd57 / 1b229a0 | Demand: settings, provisioning and commands committed with the project (F9) |
| 14 From a remote | 2026-12-15 (05370d4) | ea69005, 2026-12-08 (6 files, +1566/-41, 2) | uellue-bot/devvm#3: "For a VM that shares nothing, no host checkout is needed at all"; "push and fetch between host and VM are not needed for such a VM" |
| 15 Agent machines | 2026-12-15 (56b75ed, b88a14f) | 433fce8, 2026-12-08 (12 files, +2939/-124, 8); add-work 203cc68 (6 files, +437/-2, 2) | uellue-bot/devvm#7: "three things devvm does today put the user's identity into it, and one thing is missing" (a site's own enrolment) |
| 16 Development setup | 2026-12-15 (4d217cf, 56b75ed) | c071b47 era (be74a09, fab53b7) | F11: "logging in to claude over and over again was annoying"; 56b75ed: "A user who wanted only the git identity had no way to ask for it" |
| 17 Containers | 2026-12-15 (f0a4ef0) | 05370d4, 2026-12-15 (20 files, +3398/-144, 11) | uellue-bot/werkstatt#108: "Podman and Docker as backends of devvm beside libvirt, and a host GPU passed into a machine"; F16: "A switch specified in `create` for werkstatt and devvm, and after that it works the same" |
| 18 CLI behaviour | 2026-12-15 (b2b96c8, 2a7b092) | 2649ab5, 2026-11-07 (7 files, +142/-25, 3) | 2649ab5: "a developer who skims the README and then follows only what devvm prints reached a VM" |
| 19 Developing devvm | 2026-12-14 (69f6307 CI) | 5baa2a1 (13 files, +740/-15, 9); 81cb6a7 (13 files, +700/-25, 7) | 81cb6a7: "tests/run.sh (lint and unit) took 118 s" (now about 20 s), plus a private-data check and pre-push hook |

## Differences between text and code

1. README "Usage" (line 203) says `devvm --help` outside a git repository fails ("a known defect"); the code prints the usage with exit 0 (fixed in b2b96c8; `test_help_outside_a_git_repository`). The README is out of date.
2. README "Prerequisites" lists Ubuntu 22.04 as a supported host; `design/requirements.md`, Operating conditions, says "Ubuntu 22.04 as a host only in unit tests in a container, not with VMs". The code has its own install line for 22.04, CI runs unit tests in a 22.04 container only.
3. Help and README text of `ls` no longer mention `-a`; the code still accepts it and ignores it ("`-a` changes nothing"). uellue-bot/devvm#29 and werkstatt#108 still say `ls -a`.
4. uellue-bot/werkstatt#108 (lean 76) speaks of systemd and sshd in the container; the code has no systemd (tini/catatonit runs `devvm-start`), as decided later (round 137) and as F16 and the README say.
5. Per-command `--help` is not built: `devvm create --help` etc. print "Unknown option", `snapshot --help` prints the whole usage (spec Open question 4). Nothing in README claims otherwise; noted because a reader may expect it.
6. The opening of the README and `devvm`'s header comment describe "libvirt/KVM VMs"; since 05370d4 the code also makes Podman and Docker containers and runs without libvirt.
