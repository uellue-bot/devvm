# Inventory of what devvm offers (step 2 of the benefits argumentation)

Not reviewed by a person. Written from the worktree `why-c` at 82f856c, whose code is that
of `upstream/main` at f9c3479 (the branch adds only files under `design/research/`). "Built"
below means: in the code of the default branch.

## Sources read

**Code read in full:** `devvm` (6595 lines), `install.sh`, `defaults.env`, `images`,
`cloud-init/user-data.tmpl`, `cloud-init/meta-data.tmpl`, `container/Containerfile`,
`container/devvm-start`, `guest/setup-dev.sh`, `tools/image-entry`, `.devvm/config.env`,
`.devvm/provision.sh`, `.githooks/pre-push`, `.github/workflows/tests.yml`, `tests/run.sh`,
`tests/lint.sh`.

**Code read in part:** `tools/check_private_data.py` (the docstring and patterns, lines
1-60 of 248); `tests/lib.sh` (lines 1-60); `cloud-init/docker-ce-rhel.asc` (not opened,
a key). Tests: the names of all 590 unit tests and 8 e2e tests (every `test_*` of
`tests/unit/*.sh` and `tests/e2e/*.sh`); the bodies only of `tests/e2e/containers.sh`
(lines 1-75 and every `devvm` call), `tests/e2e/lifecycle.sh` and `tests/e2e/shares.sh`
(every `devvm` call and the headers), and `test_every_entry_is_complete_and_supported`
of `tests/unit/image.sh`. Behaviour attributed to a unit test below rests on its name;
its body was not read. Variants could hide in the unread test bodies and in the rest of
`check_private_data.py`; the code paths of `devvm` that select variants (options with a
fixed set of values, `case` on a family, tool or backend, settings, the CI matrix) were
all read.

**Taken from a text:** `design/requirements.md` (read in full), `design/spec.md`
(Components, Open questions, and a search for "not built", "proposal", "not yet",
"later", "to be filed"), `README.md` (read in full). Rows that only a text backs are
marked "documented, not verified".

**Run:** `./devvm --help`, `./devvm images`, `./devvm --version` (all read only; output
matches the usage text in the code). **Not run:** the unit tests, the e2e tests, any
command that makes or changes a machine. Whether CI passed on the default branch was not
checked. No issue or pull request was read: every introducing commit below gives its
reason in its own message, or only an issue number of a tracker these rules exclude.

**History:** `git log` of all 122 commits of this branch (121 of `upstream/main` and the
one that adds `design/research/benefits-readme/`), with the bodies of the 58 commits that
introduced an area or a large part of one; last changes per function with
`git log -L :FUNCTION:devvm` (approximate: it follows the lines of the function as they
are now).

## Areas

The areas follow the code's own seams: the commands of the usage text, the settings of
`defaults.env` and `site.env`, the backends and the separate files (`install.sh`,
`guest/setup-dev.sh`, `container/`, `images`, `tools/`, `tests/`, `.github/`).

Scope words: "libvirt" = a VM; "Podman", "Docker" = a machine in a container; "ordinary"
and "agent" = the kind of machine; "shared", "unshared" (`DEVVM_SHARE_WORKSPACE=0`) and
"from a remote" (`create --from`) = how the work reaches the machine. Guests and hosts
are named by family (debian, ubuntu, el = Rocky) or short name.

### I. Install, update, version

| ID | Item | What it does for its user | State | Scope | Source |
|---|---|---|---|---|---|
| I1 | `install.sh` | Puts the `devvm` command on the PATH from a clone, cloning first if run from elsewhere, without root. | built | all hosts; from a clone or a fresh clone; branch or fixed version | `install.sh`; tests `unit/install.sh` |
| I2 | Re-run updates | Running the installer again pulls the latest version; a clone at a tag or commit stays fixed. | built | clone on a branch; detached clone is not pulled | `install.sh` l.26-29; `test_a_first_install_does_not_pull`, `test_install_from_a_detached_clone` |
| I3 | Refuses to replace a foreign file | Does not overwrite a `devvm` in the bin folder that is not its own link. | built | all | `install.sh` l.33-36 |
| I4 | Next-step hints of the installer | Says when the bin folder is not on the PATH, when virt-install is missing, and that `devvm setup` comes next. | built | all | `install.sh` l.40-47 |
| I5 | `devvm update` | Updates devvm itself from its clone (`git pull --ff-only`). | built | clone on a branch; says "nothing to pull" at a fixed version | `devvm` `cmd_update`; `test_update_on_a_detached_clone` |
| I6 | `devvm version` | Prints the installed version (`git describe`). | built | all | `devvm` `cmd_version` |
| I7 | `devvm --version` | Says which commit runs, its date, and whether it is a release or a candidate, without the network. | built | all; needs no libvirt | `devvm` `version_line`; tests `test_version_*` |
| I8 | Runs through a symlink | Finds its own files next to the real script, so one clone serves every project. | built | all | `devvm` l.12 |

### S. Site setup and settings

| ID | Item | What it does for its user | State | Scope | Source |
|---|---|---|---|---|---|
| S1 | `devvm setup` | Asks once for the pool folder, the SSH key, whether machines are agent machines by default and the agent account, and writes the site file. | built | all hosts; libvirt or container-only hosts | `devvm` `cmd_setup`; `unit/setup.sh` (34 tests) |
| S2 | Setup writes once, after all answers | Nothing is written if setup stops; every stop says it did not complete, why, and what to do. | built | all | `setup_stop`; `test_every_stop_of_setup_says_it_did_not_complete` |
| S3 | Re-running setup keeps the file | Offers current values, keeps every line it does not ask about, says which lines changed or that nothing did. | built | all | `setup_update`; `test_a_second_run_keeps_the_lines_it_does_not_ask_about` |
| S4 | Setup without a terminal | Takes answers from standard input; an empty answer takes the offered value. | built | all | `setup_ask` |
| S5 | Setup checks the pool | Creates the pool, refuses one the user cannot write, warns about a parent folder QEMU cannot search, prints SELinux labelling lines. | built | pool check: all; QEMU reach and SELinux hint: libvirt hosts; SELinux: el hosts with enforcing | `cmd_setup` l.541-561, `pool_unreachable`, `selinux_pool_hint` |
| S6 | Setup on a host without libvirt | Goes on where Podman or Docker is installed and offers a pool outside libvirt's folders. | built | hosts with Podman or Docker | `cmd_setup` l.460-468; `test_setup_without_libvirt_goes_on_where_a_container_tool_is_installed` |
| S7 | Setup ends with the next command | Ends with "Next: … devvm create" (with `--backend` on a container-only host), after any step it names first. | built | all; `DEVVM_NEXT_HINTS=0` silences it | `cmd_setup` l.569-590 |
| S8 | Values written safely | Paths must be absolute without quotes, whitespace or control characters; values written in single quotes; a link at the site file is refused. | built | all | `cmd_setup` l.527-536, `setup_line` |
| S9 | Layered settings | Defaults < site < project < environment, the same `DEVVM_*` names in files and environment. | built | all | `devvm` l.857-1007; `test_precedence_defaults_site_project_env` |
| S10 | Site size limits | `DEVVM_MAX_VCPUS/RAM_MB/DISK_GB` cap any machine; a project cannot raise them. | built | all backends (disk only for libvirt) | `check_limits`, l.1000-1006; `unit/settings.sh` |
| S11 | Site-only lines | Agent forwarding, agent default, agent account, enrolment and the shared token line count only from the site file, never a project or the environment. | built | all | `site_value`, l.1017-1056; `test_a_project_does_not_allow_dash_a` and others |
| S12 | Settings are read-only once read | A project's `commands.sh` that assigns a guarded variable stops devvm. | built | when run as a command | `readonly` lines l.1052-1056, 1164, 1194 |
| S13 | `DEVVM_NEXT_HINTS=0` | Leaves out "Next:" hints for a tool that runs the next step itself. | built | create --agent, add-work, setup | `defaults.env` l.98-102 |
| S14 | Pool must be writable at create | A pool the user cannot write stops create before its first write, with the command to fix it. | built | all backends | `create_lock` l.3834-3851 |

### N. Machine names and selection

| ID | Item | What it does for its user | State | Scope | Source |
|---|---|---|---|---|---|
| N1 | One machine per branch or worktree by default | The machine's name follows the branch, so parallel worktrees get separate machines with no setup. | built | checkouts on a branch | `branch_vm`; `test_vm_name_from_branch` |
| N2 | Prefix from the repository | Machines are named `<repository>-<branch>`, the same for linked worktrees. | built | all | `default_prefix`; `test_linked_worktree_uses_main_repository_name` |
| N3 | `-n VM` / `--vm` / `DEVVM_VM_NAME` | Addresses any machine by name, from anywhere. | built | all | l.738-745, 1081-1106 |
| N4 | `devvm use VM` | Keeps a machine for a checkout across branches; stored per worktree in the git directory, never committed. | built | checkouts | `cmd_use`; `unit/use.sh` |
| N5 | Name precedence | Option, environment, `use`, settings, branch, in that order, and `status` says when `use` set it. | built | all | l.1076-1106; `test_precedence_option_environment_use_settings_branch` |
| N6 | Names unique across backends | A name held by libvirt, Podman or Docker is refused for a new machine; a name held twice stops devvm. | built | libvirt, Podman, Docker | `create_name_free`, `machine_find` |
| N7 | Name check | A machine name is letters, digits, `_ . -`; others refused. | built | all | l.1116 |

### C. Creating a machine (`create`, `wait`)

| ID | Item | What it does for its user | State | Scope | Source |
|---|---|---|---|---|---|
| C1 | `devvm create` | Makes, boots and provisions a machine in one command and waits until it is ready. | built | libvirt, Podman, Docker | `cmd_create`; e2e `lifecycle.sh`, `containers.sh` |
| C2 | Snapshot "clean" after create | A VM is ready with a state to return to. | built | libvirt only; left out with a message where QEMU refuses a live snapshot with a share | `create_finish`, `create_snapshot_clean`; `test_create_without_a_live_snapshot_says_how_to_take_clean` |
| C3 | Size shown with origins, asked at a terminal | Shows cores, memory, disk with where each value comes from; at a terminal each can be changed and Enter confirms. | built | all; disk only for libvirt; without terminal taken as shown | `create_size`; `unit/create.sh` (6 tests) |
| C4 | Says what it shares before it makes anything | Each shared folder writable or read-only, each volume, or that nothing is shared. | built | all | `print_shares`; `test_create_says_what_it_shares_before_it_creates` |
| C5 | Next steps printed | Ends with commands for interactive work and for test runs, spelled with `-n` where needed. | built | all; agent machines get enrolment hints; `DEVVM_NEXT_HINTS=0` | `next_steps`; `unit/hints.sh`, `create.sh` |
| C6 | `--no-wait` and `devvm wait` | Returns once booting; `wait` waits for SSH and cloud-init and reports progress. | built | all; refused for `create --from` | `cmd_wait`; `unit/ssh_probe.sh` |
| C7 | Failed provisioning fails create | A package or provisioning error is a create error, with the end of the cloud-init log. | built | all | `cmd_wait` l.4730-4743 |
| C8 | Clean-up of a failed create | A failed create leaves no disk, container or network behind and can be repeated. | built | libvirt, Podman, Docker | `create_cleanup`, `container_create_cleanup`; `test_failed_create_leaves_no_disk_and_can_be_repeated`, `test_a_failed_create_removes_its_container` |
| C9 | One create per name, one virt-install per pool | Parallel creates do not collide; a second virt-install waits. | built | lock per name: all; virt-install lock: libvirt | `create_lock`, `virt_install_lock`; `test_two_creates_at_once_run_virt_install_one_after_the_other` |
| C10 | Network started before the disk | An inactive libvirt network is started; one that cannot start stops create before a disk exists, with the usual cause named. | built | libvirt | `ensure_network`; `test_create_with_a_network_that_cannot_start_leaves_no_disk` |
| C11 | Pool reach checked before the download | A pool QEMU cannot reach stops create before downloading anything. | built | libvirt on `qemu:///system` | `cmd_create` l.4494-4499 |
| C12 | Disk smaller than the image refused | Says to raise `DEVVM_DISK_GB` instead of a guest that never boots. | built | libvirt | `image_disk_check` |
| C13 | Restart once where an el guest needs it | A Rocky guest whose updates need a reboot is restarted before "clean", and Docker checked. | built | libvirt, el guests | `image_restart_if_needed`; `test_an_el_guest_that_needs_it_is_restarted_before_the_snapshot` |
| C14 | Host key made on the workstation | The machine's SSH identity is known before the first connection and kept across re-creates. | built | ordinary machines; agent machines get a new one | `HOSTKEY`, `cmd_create` l.4581-4587 |
| C15 | VM user with the host user's ids | Files keep their owner on both sides. | built | libvirt, Podman (keep-id), Docker (same uid) | `VM_UID`, `user-data.tmpl`; e2e `containers.sh` checks uid |
| C16 | Passwordless sudo and Docker group in the guest | The VM user can administer the machine and use Docker without a password. | built | libvirt; containers get sudo but no Docker | `user-data.tmpl` |
| C17 | Old image variables refused | Settings of earlier versions stop create instead of silently giving another guest. | built | libvirt | `image_old_settings`; `test_old_variables_are_refused` |
| C18 | Git identity copied at create | The host's `user.name` and `user.email` are set in the guest. | built | ordinary machines; not agent machines | `guest_setup_script` l.3031-3038; `test_an_agent_machine_gets_no_git_identity_at_create` |
| C19 | Login starts in the workspace | A login, and `devvm ssh CMD`, start in the checkout. | built | shared and unshared | `ws_profile_line`; `test_ssh_command_runs_in_the_workspace` |

### G. Guest images

| ID | Item | What it does for its user | State | Scope | Source |
|---|---|---|---|---|---|
| G1 | Short names of guests | `debian:13`, `ubuntu:22.04/24.04/26.04`, `rocky:9/10`, chosen with `--image` or `DEVVM_IMAGE`. | built | libvirt (cloud image) and containers (OCI base) | `images`; `./devvm images` |
| G2 | Pinned, checksum-verified images | Each short name is a dated build with its sha256; a download that differs is not used. | built | libvirt | `image_download`; `test_a_download_with_another_checksum_is_not_used` |
| G3 | Any cloud image by URL | `https://…qcow2#sha256=…&family=…[&osinfo=…]`, credentials from `~/.netrc`, never in the URL. | built | libvirt only | `image_entry`; `unit/image.sh` |
| G4 | `devvm images [SPEC]` | Lists names or checks a SPEC as create would, making nothing. | built | all; outside a repository too | `cmd_images`; `test_images_as_a_command_outside_a_repository` |
| G5 | Shared base images by checksum | Two names of the same file share one download; concurrent downloads wait for each other. | built | libvirt | `BASE_IMAGE`, `image_download` lock |
| G6 | Unknown osinfo falls back | A host whose virt-install does not know the release uses `linux2024` and says so. | built | libvirt | `image_osinfo` |
| G7 | `@docker` per family | One package word gives each family its Docker (Debian, Ubuntu packages; Docker CE from Docker's repository on Rocky, with Docker's key shipped). | built | libvirt guests of each family | `image_docker_packages`, `user_data_extra`; `test_packages_and_admin_group_per_family` |
| G8 | Admin group per family | `sudo` or `wheel`. | built | debian, ubuntu, el | `image_admin_group` |
| G9 | End-of-support guard | A unit test fails once a table entry's standard support has ended, so stale guests are removed. | built | the table | `images` header; `test_every_entry_is_complete_and_supported` |
| G10 | `tools/image-entry` | Prints a table line for a new dated build, checksum from the distribution over HTTPS. | built | debian, ubuntu, el | `tools/image-entry` |
| G11 | `devvm prune` of base images | Deletes base images no disk or current setting uses and not touched in 7 days. | built | libvirt (and container images, K14) | `cmd_prune`; `test_prune_keeps_recent_images` |

### L. Lifecycle (`ls`, `status`, `start`, `stop`, `save`, `destroy`)

| ID | Item | What it does for its user | State | Scope | Source |
|---|---|---|---|---|---|
| L1 | `devvm ls` | One table of every machine on the host: backend, state, address, disk used, snapshots; `*` marks this checkout's. | built | libvirt, Podman, Docker | `cmd_ls`; `test_ls_lists_vms_and_containers_in_one_table` |
| L2 | `ls` says what it could not ask | A backend that did not answer, or was left out, is named; how to reach a listed machine is said. | built | all backends | `backends_unseen`, `cmd_ls` l.5508-5547 |
| L3 | `devvm status [-v]` | State, address, size, workspace, shares, snapshots; for remote-made machines remote, commit, checkouts and enrolment; `-v` adds the tool's details. | built | all backends | `cmd_status`; `test_status_of_a_container`, `test_status_shows_remote_and_commit` |
| L4 | `start` in every state | Boots, restores a saved VM, or continues a paused one, then waits for SSH. | built | libvirt; containers: start and unpause | `cmd_start`; `unit/save.sh`; e2e |
| L5 | `stop` waits until off | Shuts down and waits; resumes a paused VM first so it can shut down. | built | libvirt, Podman, Docker | `cmd_stop` |
| L6 | `save` | Writes memory and devices to disk and stops: frees RAM and CPUs, survives a host reboot; `start` restores and sets the clock. | built | libvirt only | `cmd_save`; e2e `lifecycle.sh`, `shares.sh` |
| L7 | Clock set after restore, resume, revert | The guest clock is current again. | built | libvirt | `sync_clock`; `test_reset_to_a_live_snapshot_sets_the_clock` |
| L8 | `start` starts the network | After a host reboot without autostart. | built | libvirt | `cmd_start` l.5321; `test_start_starts_an_inactive_network_first` |
| L9 | `destroy [-y]` | Removes machine, disk, snapshots, volumes; asks first; keeps the base image and (ordinary) host key. | built | libvirt, Podman, Docker | `cmd_destroy`, `container_destroy` |
| L10 | `devvm ip` | Prints the address to reach services. | built | libvirt (VM address), Podman (`127.0.0.1:PORT`), Docker (`ADDRESS:22`) | `vm_ip`, `container_addr` |
| L11 | Paused and saved states said | Commands that need SSH say "saved" or "paused" and what to do, instead of waiting. | built | libvirt | `require_ip`; `test_ssh_to_a_saved_or_paused_vm_says_so` |

### R. Snapshots and reset

| ID | Item | What it does for its user | State | Scope | Source |
|---|---|---|---|---|---|
| R1 | `snapshot [NAME]`, `-u`, `-l`, `-d` | Create, update, list (with time, without virsh's misleading column) and delete named states. | built | libvirt only | `cmd_snapshot`; `unit/snapshots.sh`; e2e |
| R2 | `reset [-y] [SNAP]` | Returns the machine to a snapshot, default "clean". | built | libvirt only | `cmd_reset` |
| R3 | Unpushed work listed before a reset | Lists changed files, commits on no remote, detached-HEAD commits, stashes and branches not fetched to the host, and asks; `-y` skips. | built | libvirt; repositories directly in the VM user's home | `UNPUSHED_SCRIPT`, `unpushed_report`; `unit/unpushed.sh` (23 tests); e2e |
| R4 | The look is bounded and safe | 30 s, 64 KiB, 20 lines, printable ASCII; a failed look asks too. | built | libvirt | `unpushed_report` |
| R5 | Saved state discarded on reset | Prevents restoring old memory over a reverted disk. | built | libvirt | `cmd_reset` l.5067-5070 |
| R6 | Reset to an offline snapshot waits for SSH | | built | libvirt | `cmd_reset` l.5074-5110 |
| R7 | Live snapshot with a share refused where QEMU cannot | Prints the stop, snapshot, start commands instead of stopping the VM itself. | built | libvirt hosts with an old virtiofsd/QEMU (Ubuntu 24.04 named) | `snapshot_take`; `test_a_refused_live_snapshot_is_refused_with_the_commands` |
| R8 | Option-like snapshot names refused | `snapshot --help` prints help, never makes a snapshot named so. | built | libvirt | `check_snapshot_name` |
| R9 | Snapshots repaired when shares switch | A VM made before devvm served its shares has its definition and snapshots switched, resumable after an interruption. | built | libvirt on `qemu:///system` with own virtiofsd | `shares_fix`; `unit/shares.sh` (about 20 tests) |

### X. Access and SSH safeguards (`ssh`, every connection)

| ID | Item | What it does for its user | State | Scope | Source |
|---|---|---|---|---|---|
| X1 | `devvm ssh [CMD]` | Logs in or runs a command in the workspace; ssh options pass through. | built | all backends | `cmd_ssh`; e2e |
| X2 | Verified host key | Every connection checks the key devvm made (`StrictHostKeyChecking=yes`), not trust-on-first-use. | built | all backends | `SSH_OPTS`, `write_known_hosts` |
| X3 | No agent, X11 or local command forwarded | Holds against the user's `~/.ssh/config`; every connection is first resolved with `ssh -G` and refused on a forwarding line. | built | all backends; git's connections too | `ssh_check_forwarding`; `unit/ssh_options.sh` (33 tests); e2e |
| X4 | `ssh -A` only where the site allows | Refused by default with what to do instead; `DEVVM_SSH_FORWARD_AGENT=1` in the site file allows it with a warning. | built | ordinary machines; never agent machines | `ssh_check_forwarding` l.1864-1882; e2e `lifecycle.sh` |
| X5 | No connection sharing | devvm's connections never become or use the user's ControlMaster, so other sessions cannot hold up a command. | built | all | `SSH_OPTS` l.1422-1426; `test_no_connection_shares_a_master_of_the_users_configuration` |
| X6 | The key beside the public key | ssh is given the private key at the public key's path without `.pub`; a missing one is explained. | built | all | `SSH_KEY`; `unit/ssh_key.sh` |
| X7 | Passphrase handling | `wait` asks once; `start` tells a passphrase from a VM without SSH; `ssh-add` is suggested. | built | all | `probe_ssh`, `cmd_wait`; `unit/ssh_probe.sh` |
| X8 | Text from the machine shown as data | Output that devvm relays is printable ASCII, so a machine cannot drive the terminal. | built | unpushed list, cp, clone output, enrolment, errors | `vm_text`; `test_c1_controls_and_bidi_overrides_do_not_reach_the_terminal` |
| X9 | Only the code sets a command prefix | `SSH_PREFIX` from the environment or a project is not used. | built | all | l.1013; `test_ssh_prefix_from_a_project_is_not_used` |

### M. Shared folders and mounts

| ID | Item | What it does for its user | State | Scope | Source |
|---|---|---|---|---|---|
| M1 | Shared checkout, like a devcontainer | The checkout is read-write at `/workspaces/<folder>`; commits in the VM are commits on the host. | built | libvirt (virtiofs), Podman (bind; Docker only read-only, K7); ordinary machines | `plan_mounts`; e2e |
| M2 | Linked worktrees and their submodules work | The main git directory is shared at its host path and relative links are placed, so `git status` works. | built | shared checkout | `plan_mounts` l.1996-2005, `guest_git_links`; `test_linked_worktree_with_submodules_in_vm` |
| M3 | Other worktrees not pruned | `gc.worktreePruneExpire never` in the guest. | built | shared checkout | `guest_setup_script` l.3039-3043 |
| M4 | `DEVVM_MOUNTS` in devcontainer syntax | Host folders (read-write or read-only) and volumes on the machine's disk, with devcontainer variables. | built | libvirt, Podman, Docker (volumes are the tool's named volumes) | `plan_mounts`, `expand_vars`; `unit/mounts.sh` |
| M5 | Missing mount source refused | At create, naming where `DEVVM_MOUNTS` is set; start, reset and test refuse while a shared folder is gone, and status flags it. | built | libvirt; containers via `check_shares` on start | `check_shares`; e2e `lifecycle.sh` |
| M6 | Shares served as the user | devvm runs one virtiofsd per share as the user, so root in the VM leaves no root-owned or setuid-root file and no device node on the host. | built | libvirt on `qemu:///system`, devvm run as a user, virtiofsd 1.13 or later | `own_virtiofsd`, `share_start`; `unit/shares.sh`; e2e `shares.sh` |
| M7 | Read-only enforced by the host | A read-only share stays read-only even after a remount in the VM. | built | libvirt (virtiofsd `--readonly`); containers (`:ro`) | `share_start`; e2e `lifecycle.sh` l.170-173 |
| M8 | Pool and socket checks | The pool must be the user's, local, and not writable by others; sockets live in a private folder in the pool. | built | libvirt with M6 | `share_base_check`, `share_dir_prepare` |
| M9 | AppArmor rule printed | Where AppArmor mediates unix sockets, start stops once and prints the two commands that allow devvm's sockets; `DEVVM_APPARMOR_CHECK=0` skips the check. | built | libvirt hosts with AppArmor `af_unix` (Ubuntu 26.04 named) | `share_aa_check`; `test_apparmor_without_the_rule_is_said_with_the_rule`; CI e2e step |
| M10 | Warning where shares are served as root | create, start and reset warn about writable shares where devvm cannot serve them itself. | built | libvirt on `qemu:///system` with older virtiofsd or devvm as root; not session libvirt | `warn_writable_shares`; `test_a_session_libvirt_does_not_warn` |
| M11 | Share status per folder | `status` says how each share is served and whether its process runs or is stopped. | built | libvirt | `share_status_lines` |
| M12 | Concurrent starts do not clash | Locks keep two devvm runs from ending each other's share processes or snapshot repairs. | built | libvirt | `shares_lock`, `snapshots_lock` |
| M13 | Mounts fixed at create | | built | all | README; code has no command to change them |
| M14 | No POSIX ACLs or chattr in shares | Volumes are offered for what needs them. | built (limitation) | libvirt shares | README l.275; spec |

### W. Moving work in and out (`push`, `fetch`, `cp`)

| ID | Item | What it does for its user | State | Scope | Source |
|---|---|---|---|---|---|
| W1 | Unshared mode with `push` | Pushes the host branch to `~/<repo>` in the VM over SSH; the VM never holds upstream credentials. | built | unshared ordinary machines, all backends; refused for shared and from-remote | `cmd_push`, `vm_git`; e2e `containers.sh` |
| W2 | `push --force` | Overwrites the VM's branch after an amend or rebase; the old commit stays in the VM's reflog. | built | as W1 | `cmd_push`; `test_push_force_passes_the_force_to_git` |
| W3 | `fetch` | Brings the VM's branches to the host as `<vm>/*`. | built | as W1 | `cmd_fetch` |
| W4 | Submodules on first push | The first push initialises submodules. | built | as W1 | `cmd_push` l.5652-5655 |
| W5 | `devvm cp` | Copies a file or folder in or out with `docker cp`'s rules. | built | all backends; running machines only | `cmd_cp`; `unit/cp.sh` (72 tests); e2e |
| W6 | Copy-out safety | Unpacks into a fresh folder as the user, drops setuid/setgid and ownership, stops on links in the destination, FIFOs, unreadable entries, clashes and links leading out, writing nothing. | built | copy out of any machine | `cp_out`, `cp_links` |
| W7 | No options, no globbing, no VM-to-VM | Said plainly instead of half-working. | built | all | `cmd_cp` |

### T. Test runs (`devvm test`)

| ID | Item | What it does for its user | State | Scope | Source |
|---|---|---|---|---|---|
| T1 | `devvm test [ARGS]` | Resets to "clean", runs `DEVVM_TEST_COMMAND` with the quoted arguments in a login shell in the checkout, exits with its status. | built | libvirt ordinary machines | `cmd_test`; `unit/test_command.sh`; e2e |
| T2 | `--no-reset`, `--snapshot`, `-y`, `--` | Quick iterations, another baseline, no question, devvm's options passed to the tests. | built | `--no-reset` on all backends; reset only libvirt | `cmd_test` |
| T3 | Unshared machines get a push first | The tests run the code as on the host. | built | unshared, not from-remote | `cmd_test` l.6107-6113 |
| T4 | Reset asks as reset does | | built | libvirt | `cmd_test` → `cmd_reset` |
| T5 | Project's own `test` command wins | A `project_cmd_test` keeps precedence. | built | all | `cmd_test` l.6068-6072 |
| T6 | Test on a container or remote-made machine needs `--no-reset` | Refused otherwise with the command to use. | built | Podman, Docker, from-remote | `cmd_test` l.6085-6092 |

### P. Project configuration (`.devvm/`, `init`)

| ID | Item | What it does for its user | State | Scope | Source |
|---|---|---|---|---|---|
| P1 | `.devvm/config.env` | A project commits its settings with its code. | built | all | l.1001-1005 |
| P2 | `.devvm/provision.sh` | Runs once in a new machine as the VM user after packages; a failure fails create. | built | all backends | `user_data_extra`; e2e checks `~/provisioned` |
| P3 | `.devvm/commands.sh` | Each `project_cmd_<name>` becomes `devvm <name>`, listed in the usage, with devvm's helpers. | built | all; not read while libvirt is silent about the machine | l.1436-1460, 6581-6588; `test_usage_lists_project_commands` |
| P4 | `devvm init` | Writes a starting `config.env`. | built | checkouts | `cmd_init` |
| P5 | `DEVVM_PACKAGES` | Extra guest packages by the guest's own names. | built | all; Docker names dropped in containers | `user_data_extra` |
| P6 | Trust model stated | A project's `.devvm/` is code; use devvm only in trusted repositories. | built (as text) | checkouts | README l.1163-1164 |

### F. A machine from a remote (`create --from`)

| ID | Item | What it does for its user | State | Scope | Source |
|---|---|---|---|---|---|
| F1 | `-n VM create --from REMOTE` | Makes a machine from a Git remote's `.devvm/`, without a checkout here; the machine clones its work repository itself. | built | libvirt, Podman, Docker | `create_from_remote`; `unit/from_remote.sh` (45); e2e `lifecycle.sh` |
| F2 | `--commit`, `--work`, `--branch` | Definition at a commit; a different work repository and branch. | built | as F1 | `create_from_remote` |
| F3 | Trust question | Shows remote, owner, commit and files (or the difference to the content trusted before) and asks; the answer is remembered per remote and content. | built | as F1 | `trust_answered`, `show_diff`; `test_changed_definition_shows_the_difference_and_asks` |
| F4 | `--trust-unread-definition` | Trusts without showing, recorded as "unread"; `-y` never answers the question; no terminal stops with both ways named. | built | as F1 | `create_from_remote` l.3588-3604 |
| F5 | Definition checked before the question | Links, submodules, odd names, NUL bytes, invalid UTF-8, more than 100 files or 1 MiB are refused; written files are checked against their ids. | built | as F1 | `definition_entries`, `definition_write` |
| F6 | Remote forms restricted | Only https, ssh, `USER@HOST:PATH` and absolute paths in plain characters; a path cannot be the work repository. | built | as F1, add-work, enrolment | `check_remote` |
| F7 | Owner named; agent account flagged | Says whose the remote is and warns when it is the agent account's fork. | built | as F1 | `remote_owner`; `test_question_for_the_agent_accounts_fork` |
| F8 | Stored definition is the machine's project | Later commands by name read only the stored copy, never the current folder; destroy removes it. | built | as F1 | `DEF_DIR` l.941-995; `test_later_commands_read_the_stored_definition_only` |
| F9 | Failed clone said with the command to run | The machine is ready without a checkout; status says so. | built | as F1 | `create_finish` l.4661-4671 |

### A. Agent machines

| ID | Item | What it does for its user | State | Scope | Source |
|---|---|---|---|---|---|
| A1 | `create --agent --from` | Makes a machine an agent works in that holds nothing of the user: no shared folder, no forwarded agent, no git identity, no shared token. | built | libvirt, Podman, Docker; from a remote only | `cmd_create` l.4431-4450; `unit/agent_machine.sh` (56); e2e |
| A2 | Site default `DEVVM_AGENT_DEFAULT` | `create --from` makes agent machines by default; `--no-agent` an ordinary one; create from a checkout then stops and names `--no-agent`. | built | all | l.1031, `cmd_create` l.4444-4449 |
| A3 | The mark, fail-closed | Written to libvirt metadata (or a container label), read before any project file; a mark that cannot be written leaves no machine; one that cannot be read stops the command. | built | libvirt (metadata), Podman, Docker (label) | `vm_mark`, `write_mark`, `container_mark` |
| A4 | Unmarked agent machine quarantined | Only `status` and `destroy` work on it. | built | libvirt | `UNMARKED_AGENT` l.1166-1181 |
| A5 | Bind mounts refused, volumes allowed | | built | agent machines | `plan_mounts` l.2042-2047 |
| A6 | New host key per agent machine | destroy removes it; create never reuses one. | built | agent machines | `cmd_destroy`, `container_create` |
| A7 | `setup-dev` runs the site's enrolment | A pinned commit of the site's enrolment is fetched on the workstation, unpacked root-owned in the machine and run with a fixed interface. | built | agent machines | `setup_dev_agent`; `unit/enrolment.sh` (36); e2e |
| A8 | Enrolment by options, kept per machine | `--enrol-*` options win over site lines; values kept and shown by `status`. | built | agent machines | `setup_dev_agent` l.6134-6149 |
| A9 | Token per machine on stdin | `--claude-token-file` passes the machine's own token on standard input; a file others can read is refused; the file stays. | built | agent machines | `setup_dev_agent` l.6176-6183, 6279-6285 |
| A10 | Enrolment bounded and readable | Time limits, size limit, printable ASCII, lines shown as they come. | built | agent machines | `enrol_ssh` |
| A11 | Passphrase once at a terminal | One ControlMaster for the run, closed at the end. | built | agent machines | `ssh_master_open`; `test_a_key_that_needs_a_passphrase_is_asked_for_once_at_a_terminal` |
| A12 | `add-work REMOTE [--branch]` | Clones further work repositories into an agent machine; the enrolment gets each. | built | agent machines made from a remote | `cmd_add_work`; `unit/add_work.sh`; e2e |
| A13 | Checkout cannot reach an agent machine | A checkout whose settings or branch name an agent machine is told to use `-n`. | built | agent machines | l.1152-1160 |

### K. Machines in containers

| ID | Item | What it does for its user | State | Scope | Source |
|---|---|---|---|---|---|
| K1 | `--backend podman|docker`, `DEVVM_BACKEND` | A machine in a container, used with the same commands. | built | Podman, Docker | `container_create`; `unit/containers.sh` (69); e2e `containers.sh` |
| K2 | Image built on the distribution's image | Built once per Containerfile version and base, with the backend's own tool. | built | short names' `oci` keys or an OCI reference of Debian, Ubuntu, Rocky | `container_image`, `Containerfile` |
| K3 | No systemd, no added privileges | tini or catatonit runs cloud-init's stages, then sshd. | built | Podman, Docker | `Containerfile`, `devvm-start`; `test_create_makes_a_docker_container_without_extra_privileges` |
| K4 | Provisioning resumes after an interruption | A container stopped during provisioning finishes it at the next start and says what was cut off. | built | Podman, Docker | `devvm-start`; e2e `test_podman_machine_stopped_during_provisioning` |
| K5 | sshd on 127.0.0.1 (Podman) | | built | Podman | `container_create` l.4240-4244 |
| K6 | Own network per Docker machine | No published port; no traffic between containers; FORWARD policy checked and warned. | built | Docker | `container_create`, `docker_forward_check` |
| K7 | Writable shares only where root is mapped | Refused where root of the container is root of the host (Docker without userns, rootful Podman, a tool that cannot be asked); start warns and status flags older machines. | built | Podman rootless: writable; Docker / rootful Podman: read-only | `ids_unmapped_reason`, `refuse_unmapped_share`; e2e |
| K8 | Docker inside left out | `@docker` and Docker packages dropped, said. | built | Podman, Docker | `container_create` l.4220-4230 |
| K9 | Snapshots, reset, save refused with what to do | | built | Podman, Docker | `container_refuse` |
| K10 | `--gpu` | All host NVIDIA GPUs in the container, after checking the toolkit's setup and naming the missing step. | built | Podman (CDI), Docker (`--gpus all`); not libvirt | `container_gpu_args`; unit tests; no e2e |
| K11 | Interrupted create says how to go on | | built | Podman, Docker | `container_create_interrupted` |
| K12 | Silent tools left out per run; `DEVVM_CONTAINER_TOOLS` | A tool that does not answer is skipped and named; create refuses until it answers or is left out on purpose; Docker group remedy fitted to the user. | built | Podman, Docker | `container_tools_probe`, `container_tool_remedy` |
| K13 | Works without libvirt | On a host with only Podman or Docker, every command works and only libvirt's create names what is missing. | built | container-only hosts | `prerequisites_missing` l.831-840 |
| K14 | prune of container images | | built | Podman, Docker | `container_prune` |
| K15 | Host key copied into the container and removed from the seed | | built | Podman, Docker | `container_create` l.4262-4303, `devvm-start` |

### D. Development setup (`setup-dev`)

| ID | Item | What it does for its user | State | Scope | Source |
|---|---|---|---|---|---|
| D1 | `setup-dev` | Copies the git identity, installs Claude Code, the kaizen plugin, Matt Pocock's skills, OpenSpec with Node.js 22 LTS, and terminal-screenshot tools. | built | ordinary machines, all backends | `guest/setup-dev.sh`; e2e `lifecycle.sh` l.214-232 |
| D2 | `--parts` / `DEVVM_SETUP_DEV_PARTS` | Chooses parts (`git, screenshots, claude, kaizen, mattpocock, openspec`) with `-`, `+`, `default`, `all`; says the set before installing. | built | ordinary machines | `setup_dev_parts`; `unit/setup_dev_parts.sh` (27) |
| D3 | Shared Claude token | `DEVVM_CLAUDE_TOKEN_FILE` sent on stdin, exported in the guest's `.bashrc`, so new VMs need no login; warns if others can read it. | built | ordinary machines with the claude part | `cmd_setup_dev` l.6525-6535 |
| D4 | PATH in every shell | `~/.local/bin` and `~/bin` added at the top of `.bashrc`. | built | ordinary machines | `guest/setup-dev.sh` l.52-60 |
| D5 | OpenSpec telemetry off | | built | openspec part | `guest/setup-dev.sh` l.141-147 |
| D6 | Node.js checksum-verified | Downloaded from nodejs.org and checked against SHASUMS256. | built | openspec part, amd64 guests | `guest/setup-dev.sh` l.118-134 |
| D7 | Screenshot tools per family | apt or dnf with EPEL and CRB; says where Rocky 10 lacks Xvfb and xdotool. | built | debian, ubuntu, el | `guest/setup-dev.sh` l.64-102 |
| D8 | Idempotent | Re-running skips what is installed and adds no duplicate lines. | built | ordinary machines | `guest/setup-dev.sh`; e2e l.228-230 |

### U. CLI conventions and first-use guidance

| ID | Item | What it does for its user | State | Scope | Source |
|---|---|---|---|---|---|
| U1 | Prerequisites named in the order to fix them | Install line for the host's family, then the libvirt group, then `setup`. | built | debian, ubuntu (22.04 without virtiofsd), el; other hosts get the Debian line | `prerequisites_hint`, `host_install_line`; `test_the_install_line_follows_the_hosts_family` |
| U2 | libvirt not running named with its start command | | built | debian/ubuntu (`libvirtd`), el (sockets) | `libvirt_start_hint` |
| U3 | Help needs nothing | `devvm`, `-h`, `--help`, `help` print the usage on stdout with status 0, also outside a repository. | built | all | l.829-830, 1094; `test_help_outside_a_git_repository` |
| U4 | Unknown command after the usage; arguments refused | Commands that take no arguments say so. | built | all | `no_args`; `unit/cli.sh` |
| U5 | One message for a missing machine | Depends on where the name came from, names how to reach another. | built | all | `require_vm` |
| U6 | Confirmations without a terminal fail and say how to skip | | built | destroy, reset, test | `confirm` |
| U7 | Enter means yes for steps the user started | Setup's agent question (first run) and create's size; guard questions stay `[y/N]`. | built | setup, create | `cmd_setup`, `create_size` |
| U8 | Hints repeat `-n NAME` | | built | all hints | `prog_for_vm` |
| U9 | Runs under sudo as the invoking user | Files, downloads and SSH stay the user's. | built | all | l.15-24 |
| U10 | System PATH for virt-install | Conda or other Pythons on PATH do not break it. | built | libvirt | l.1185-1186 |

### Q. Developing devvm, and the checks it ships

| ID | Item | What it does for its user | State | Scope | Source |
|---|---|---|---|---|---|
| Q1 | `tests/run.sh` suites | private, lint, unit (parallel), e2e, all. | built | — | `tests/run.sh` |
| Q2 | Unit tests without VMs | 590 tests with stubs for libvirt, SSH and container tools. | built | — | `tests/unit/` |
| Q3 | End-to-end tests with real machines | VM lifecycle, from a remote, agent machine, shares served as the user, Podman and Docker machines. | built | CI: Ubuntu 26.04 host; guests debian:13, ubuntu:24.04, rocky:9 | `tests/e2e/`, workflow `e2e` |
| Q4 | Tests with a passphrase-protected key | e2e drive ssh, wait and setup-dev at a pseudo terminal. | built | e2e | `tests/pty_drive.py`, commit a215cad |
| Q5 | Private-data check and pre-push hook | Tokens, private keys, private IPv4 addresses and a local denylist are refused before a push. | built | — | `tools/check_private_data.py`, `.githooks/pre-push` |
| Q6 | CI on pull requests | lint and unit on Ubuntu 24.04; unit in containers of debian:13, ubuntu:22.04, ubuntu:26.04, rocky 9 and 10 as a non-root user; e2e with three guests. | built | — | `.github/workflows/tests.yml` |
| Q7 | Self-hosting | `.devvm/` makes devvm's own VM a devvm host with nested KVM. | built | libvirt | `.devvm/provision.sh` |
| Q8 | `run_tests` last, lint check | A test file whose tests would not run fails lint. | built | — | `tests/lint.sh` |

### O. Documents a user gets

| ID | Item | What it does for its user | State | Scope | Source |
|---|---|---|---|---|---|
| O1 | README | Install, configuration, every command and its safeguards, what each backend widens. | built | — | `README.md` |
| O2 | Usage text | Every command and option in `devvm --help`, with project commands appended. | built | — | `usage` |
| O3 | Commented `defaults.env` and written `site.env` | Each setting explained where it is set. | built | — | `defaults.env`, `setup_write` |
| O4 | Requirements and specification | Why each behaviour is as it is, with sources. | built (reconstructed text) | — | `design/requirements.md`, `design/spec.md` |

### Z. Specified, proposed or documented only

| ID | Item | What it does for its user | State | Scope | Source |
|---|---|---|---|---|---|
| Z1 | GPU for VMs | | specified, not built ("not yet for VMs"; refused with a hint) | libvirt | requirements F16; `gpu_refused_for_libvirt` |
| Z2 | `test --no-reset` without the push | | accepted lean, not built (code and README push) | unshared | spec open question 1 |
| Z3 | Help per command | | proposal, deferred | — | spec open question 4 |
| Z4 | `create` checks `git status` in the VM | | proposal | shared worktrees | spec open question 3 |
| Z5 | A bound on `cp` out of a VM | | proposal (open) | cp | spec open question 9; README l.582-586 |
| Z6 | Trust question for a checkout's `.devvm/` | | proposal, lean "not now" | checkouts | spec open question 7 (d3-c) |
| Z7 | GPU by index; a supervisor for a second service in a container | | proposal | Podman, Docker | spec open question 11 |
| Z8 | Request to libvirt to map share ids | | to be filed by the principal | libvirt | requirements N10 |
| Z9 | Shares served as the user on Rocky hosts (SELinux), with linger and logout, with restricted user namespaces | | documented, not verified ("not tried") | el hosts and others | spec open question 12 |
| Z10 | Rocky 10 host with Docker: two `DOCKER-USER` rules | Advice only; devvm does not add them. | documented, not verified | el hosts with Docker | README l.37-44 |
| Z11 | Docker 26 versus 29 reach of libvirt VMs; Podman's reach of the host | | documented, not verified (probes named, no test) | Docker, Podman | README l.735-753, 807-813 |
| Z12 | Hosts Ubuntu 22.04 and 24.04, Rocky 9 and 10 "supported" | | documented; only unit tests run there (in CI containers); e2e only on an Ubuntu 26.04 host | hosts | README l.23-25; requirements "Operating conditions" |
| Z13 | About 100 GB per VM | | documented, not verified | libvirt | README l.129; setup text |

## Differences between text and code

| # | Text says | Code does | Where |
|---|---|---|---|
| TC1 | README: `devvm --help` outside a git repository fails with "Not in a git repository, no default VM" ("a known defect"). | Help, `ls`, `use` and `images` need no VM; `--help` outside a repository prints the usage with status 0 (fixed in b2b96c8, test `test_help_outside_a_git_repository`). | README l.203-205; `devvm` l.1094 |
| TC2 | README: the pool must be traversable by "the `libvirt-qemu` user". | On el hosts the user is `qemu`; setup and messages name it by family. | README l.129-131; `qemu_user` |
| TC3 | README "Developing devvm" and requirements N7: `python3` (standard library only) for the private-data check; N7 lists the host's dependencies. | `devvm prune` runs `python3` on the host to read `qemu-img`'s JSON; image downloads use `curl` on the host; neither is in README's prerequisites or N7. `guest/setup-dev.sh` uses `python3` in the guest for Node.js's index. | `devvm` l.5568, 1324; `guest/setup-dev.sh` l.120 |
| TC4 | `devvm init` writes the comment "Debian packages installed in the VM". | `DEVVM_PACKAGES` takes the guest family's own names (Debian, Ubuntu, Rocky). | `devvm` l.714; `defaults.env` l.69-74 |
| TC5 | spec.md "Components": `tests/` holds `e2e/lifecycle.sh`; no row for `container/`, `images`, `tools/`. Its header says "as of 2026-11-04". | There are also `tests/e2e/containers.sh`, `tests/e2e/shares.sh`, `container/`, `images`, `tools/image-entry`, `tools/check_private_data.py`; spec.md was last changed 2026-12-17. | spec.md l.1-17 |
| TC6 | README, Containerfile list: "openssh-server, sudo, cloud-init, tini, iproute2, curl, xz". | Also `ca-certificates` and, on Debian and Ubuntu, `lsb-release`; Rocky 9 replaces `curl-minimal`. | README l.703; `container/Containerfile` |
| TC7 | README "Machines in containers": after create, the machine is used with `add-work` among other commands. | `add-work` works only on an agent machine made with `create --agent --from`; on an ordinary container it is refused. | README l.667-668; `cmd_add_work` l.3740 |
| TC8 | spec open question 12: Ubuntu 26.04's virtiofsd version not tried. | CI's e2e job runs `tests/e2e/shares.sh` on an Ubuntu 26.04 runner with `DEVVM_E2E_REQUIRED=1`, which fails without `--translate-uid`; if CI passed, it was tried there. CI results were not checked. | spec.md l.1418-1420; workflow |
| TC9 | README "Prerequisites": hosts Debian 13, Ubuntu 22.04, 24.04, 26.04, Rocky 9 and 10 "are supported". | Code branches for these families; real VMs run only on an Ubuntu 26.04 runner in CI; requirements say Ubuntu 22.04 as a host is tried "only in unit tests in a container, not with VMs". | README l.23-25; requirements l.355 |
| TC10 | requirements F16: `create` refuses while a backend does not answer; "the lean of Werkstatt's item 98, not yet the principal's word". | Built as the lean describes. | requirements l.172-175; `create_name_free` |

No difference was found between the usage text printed by `./devvm --help` and the
option parsing of the commands.

## History per area

"Introduced" is the commit that first built the area's core; size is that commit's
files, lines added/removed, and test files and test lines it added (`git show
--numstat`). Reasons are quoted from the commit message; "only Refs" where the body
names nothing but an issue of a tracker these rules exclude.

| Area | Last changed | Introduced | Size (files, +/-, test files, test +) | Reason given |
|---|---|---|---|---|
| I Install, update, version | `version_line` 0e260b3 2026-12-08; `install.sh` d219dc6 2026-12-12 | c071b47 2026-11-03; `--version` 0e260b3 | 4, +81/-12, 0, 0; 0e260b3: 6, +241/-10, 2, +134 | c071b47: "The command is named for what it does, not for its language." 0e260b3: "The hints for missing prerequisites come in the order they are needed and name qemu-utils; devvm --version names the commit." |
| S Site setup and settings | `cmd_setup` 61a8dba 2026-12-16; `defaults.env` 130ad28 2026-12-16 | settings c735692 2026-11-03; limits 00393ca 2026-11-03; setup's agent questions 433fce8 | c735692: 4, +182/-181, 0, 0; 00393ca: 8, +346/-61, 5, +121 | c735692: "Exported variables of the calling shell with generic names such as NETWORK, PACKAGES or VM_NAME no longer override devvm's settings." 00393ca: "Hallway test fixes: settings order and site limits, clearer errors and output". requirements F10 quotes the owner: "an important point for a site is to set an upper limit for storage, CPU and RAM to not exhaust the host's resources." |
| N Names and selection | `cmd_use` 583c118 2026-11-04; selection code ea69005 2026-12-08 | 1b229a0 2026-11-02 (one VM per branch); `use` 583c118 | 1b229a0: 6, +433/-53, 0, 0; 583c118: 6, +271/-44, 2, +145 | 1b229a0: "Allow managing multiple VMs, by default one per git branch". 583c118: "for a VM that outlives its branch". |
| C Create | `cmd_create` 16d685b 2026-12-17 | e11fd57 2026-10-27; waits and snapshots b9afb11 2026-11-03 | e11fd57: 6, +266, 0, 0; b9afb11: 2, +111/-23, 0, 0 | e11fd57: "creates and manages a Debian 13 VM with Docker, provisioned via cloud-init, to run the deploy/ services and Docker-based tests isolated from the host." b9afb11: "With a key that needs a passphrase, every probe failed authentication, so it looked hung for about five minutes." |
| G Guest images | `image_entry` 05370d4 2026-12-15; `images` 05370d4 | fef2820 2026-12-12; families 25c7d30 2026-12-12 | fef2820: 12, +624/-64, 5, +357; 25c7d30: 11, +357/-43, 6, +169 | fef2820: "the guest from a table of short names or a URL". requirements quote the owner: "support both as a host and as a guest all supported stable versions of Debian, Ubuntu and Rocky … an option to insert a parameter or URL to specify the guest". |
| L Lifecycle | `cmd_start` 16d685b 2026-12-17; `cmd_stop` f9c3479 2026-12-17 | e11fd57; save 1f8991c 2026-11-04 | 1f8991c: 6, +341/-31, 2, +186 | 1f8991c: "it frees RAM and CPUs and survives a host reboot." |
| R Snapshots and reset | `cmd_reset` f9c3479 2026-12-17; `cmd_snapshot` 130ad28 2026-12-16 | cee2fca 2026-11-03; unpushed list a69c447 2026-12-08 | cee2fca: 3, +76/-3, 1, +13; a69c447: 9, +576/-23, 5, +362 | cee2fca: "snapshot -u updates an existing snapshot, -l lists, -d deletes." requirements F7 quote: "I have now a dev2 since dev was taken too early". a69c447: "list what a revert would lose". |
| X SSH safeguards | `ssh_check_forwarding` 05370d4 2026-12-15; `SSH_OPTS` b88a14f 2026-12-15 | d28c2d8 2026-12-08 | 10, +560/-12, 5, +391 | d28c2d8: "Every connection devvm makes sets ForwardAgent, ForwardX11 and PermitLocalCommand to no … devvm ssh -A is refused unless the site file allows it." requirements N1 quote the owner: "Make the state off, refused the default, and say how to enable when refused". |
| M Shared folders | `shares_fix` f9c3479 2026-12-17 | c3df199 2026-11-03; served as the user 61a8dba 2026-12-16 | c3df199: 4, +356/-33, 0, 0; 61a8dba: 12, +1260/-84, 8, +699 | c3df199: "share the checkout with the VM, like devcontainers". 61a8dba: "root in a VM could leave setuid-root programs and device nodes in a writable shared folder (N10)." requirements N10 quote: "LOVE IT! Please build like this." |
| W push, fetch, cp | `cmd_push` ab04b59 2026-12-15; `cp_out` dea9441 2026-12-08 | push/fetch 8d96122 2026-11-02; cp 4b2b2e2 2026-12-08 | 8d96122: 5, +331/-289, 0, 0; 4b2b2e2: 6, +1514/-2, 2, +896 | 4b2b2e2: "devvm cp follows docker cp's six rules for files, folders and FOLDER/." requirements F14 quote: "follow docker here, as far as practical / applicable". ab04b59: "After an amend or rebase on the host, `push` could not update the VM's branch". |
| T Test runs | `cmd_test` 05370d4 2026-12-15 | 5baa2a1 2026-11-03 | 13, +740/-15, 9, +629 | 5baa2a1: "resets the VM, pushes the branch to an unshared VM, and runs DEVVM_TEST_COMMAND … it exits with the tests' status." |
| P Project configuration | `cmd_init` 00393ca 2026-11-03; `.devvm/config.env` 5baa2a1 | 8d96122 2026-11-02 | 5, +331/-289, 0, 0 | 8d96122: "devvm/ no longer contains anything specific to this repository, so that it can be used for other projects". |
| F From a remote | `create_from_remote` 05370d4 2026-12-15 | ea69005 2026-12-08 | 6, +1566/-41, 2, +811 | ea69005: "clones the remote's .devvm/ definition, shows it and asks whether you trust it before anything is made." requirements N9 quote: "Maybe instead add a 'do you trust this folder / remote' question like Claude does it?" |
| A Agent machines | `setup_dev_agent` e36f7d5 2026-12-15; `vm_mark` 05370d4 | 433fce8 2026-12-08; enrolment options 2e7ae06; add-work 203cc68 | 433fce8: 12, +2939/-124, 8, +1870; 2e7ae06: 5, +292/-26, 1, +188; 203cc68: 6, +437/-2, 2, +273 | 433fce8: "An agent machine has no shared folder, no forwarded agent and no personal git identity". 2e7ae06: only Refs. 203cc68: "the enrolment gets one pair of checkout and upstream per repository". ef6347e quotes the owner: "They name the token file, we use it, end of story." |
| K Containers | `container_create` 05370d4 2026-12-15; `ids_unmapped_reason` f0a4ef0 2026-12-15 | 05370d4 2026-12-15 | 20, +3398/-144, 11, +1748 | 05370d4: "makes a machine in a container instead of a VM; every later command finds the backend from the machine." requirements F16 quote: "A switch specified in `create` for werkstatt and devvm, and after that it works the same". 4a6052e: "Root in a Docker container is root of the host". |
| D setup-dev | `cmd_setup_dev` 4d217cf 2026-12-15; `guest/setup-dev.sh` 56b75ed 2026-12-15 | token be74a09 2026-11-03; kaizen fab53b7; companions 7e503af; parts 56b75ed | be74a09: 4, +60/-3, 0, 0; fab53b7: 3, +31/-5, 0, 0; 7e503af: 6, +83/-8, 1, +8; 56b75ed: 9, +570/-70, 3, +284 | be74a09: "Re-created VMs then need no login." requirements F11 quote: "logging in to claude over and over again was annoying". 7e503af: "No opt-out, the owner's call". 56b75ed: "A user who wanted only the git identity had no way to ask for it." |
| U CLI conventions | `usage` 4b2b2e2 2026-12-08 (and later option lines); help outside a repository b2b96c8 2026-12-15 | 00393ca 2026-11-03; first-user hints 2649ab5 2026-11-07; prerequisites 08a64cd 2026-12-08 | 00393ca: 8, +346/-61, 5, +121; 2649ab5: 7, +142/-25, 3, +88; 08a64cd: 10, +510/-29, 5, +355 | 2649ab5: "a developer who skims the README and then follows only what devvm prints reached a VM, ran their tests, reset and destroyed it without going back to the docs. These changes fix the rough spots it found". |
| Q Developing devvm | `.github/workflows/tests.yml` 428b81b 2026-12-17; `tests/run.sh` 874280c 2026-12-09 | 5baa2a1 2026-11-03; CI e71de32 2026-11-03; checks 81cb6a7 2026-12-09; CI per family 69f6307 2026-12-14 | e71de32: 1, +58, 0, 0; 81cb6a7: 13, +700/-25, 7, +386; 69f6307: 1, +50/-5, 0, 0 | e71de32: "Checked locally with act (lint-unit job); the e2e job needs a real run." 81cb6a7: "tests/run.sh (lint and unit) took 118 s." 69f6307: subject only, "CI: lint and unit tests per host family, e2e with three guests"; the workflow cites "Werkstatt's change \"distros\", decision 16". |
| O Documents | README f9c3479 2026-12-17; spec.md f9c3479; requirements.md 987ac03 2026-12-16 | README e11fd57; design/ c9f72ab 2026-11-04 | c9f72ab: 2, +389, 0, 0 | c9f72ab: subject "design/: requirements and specification, reconstructed"; requirements.md: "Reconstructed on 2026-11-04 from the git history, the code, the README, GitHub issues and PRs". |
