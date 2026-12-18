# devvm: inventory of what it offers (step 2 of the benefits argumentation)

Not reviewed by a person. Written by a sub-agent in the agent machine `werkstatt-dev`, on
branch `why-b` (equal to `upstream/main` at f9c3479 plus this run's research files),
2026-12-18.

## Sources read

**Code read in full:** `defaults.env`, `images`, `install.sh`, `guest/setup-dev.sh`,
`container/Containerfile`, `container/devvm-start`, `cloud-init/user-data.tmpl`,
`cloud-init/meta-data.tmpl`, `tools/image-entry`, `.devvm/config.env`,
`.devvm/provision.sh`, `.githooks/pre-push`, `.github/workflows/tests.yml`,
`tests/run.sh`, `tests/lint.sh`.

**`devvm` (6595 lines):** read line by line: 1-2079 (start-up, settings, setup, init,
update, version, naming, images, usage, sizes, ssh, mounts), 2079-2093, 2159-2228,
2255-2275, 3005-3243 (setup script, user-data, hints, network), 3249-3300,
3463-3660 (create --from), 3722-3786 (add-work), 4008-4070, 4100-4673 (containers,
create, create_finish), 4715-4907 (wait, snapshots), 4983-5671 (unpushed report, reset,
status, destroy, start, save, stop, use, ls, prune, push, fetch), 6013-6595 (cp entry,
test, setup-dev, dispatcher). **Read only through their comments and function headers:**
2094-3004 (shares served as the user: sockets, AppArmor, locks, the snapshot repair),
3300-3462 and 3660-3721 (remote checks, definition checks, trust file), 3786-4007
(mark, clean-up, locks, container lookups), 4674-4714 (probe_ssh), 4909-4982 (the
script that looks for unpushed work), 5672-6012 (cp's internals). To find variants in
the parts not read in full, I searched the whole file for `case` branches, `DEVVM_*`
names, `--` options, `host_family`, `IMAGE_FAMILY`, `is_container`, `CREATE_AGENT`,
`own_virtiofsd` and the dispatcher (`grep`, results used below).

**Commands run** in `/home/dev/devvm/.worktrees/why-b`:
- `./devvm --help` (exit 0; the usage text quoted below as "help").
- `./devvm <command> --help` for each of the 25 commands: only `snapshot --help` prints
  the usage; the others refuse `--help` ("takes no arguments", "Unknown option", or act
  on the missing VM: `ssh`, `test`, `push` say "No VM devvm-why-b for this checkout").
- `./devvm --version`: "devvm f9c3479… of 2026-12-18, a candidate: not on stable of
  origin"; `./devvm version`: "devvm v0.0.2-55-gf9c3479".
- From `/tmp` (no repository): `devvm --help` exit 0, `devvm images` lists the six names.
- `tests/run.sh unit`: **661 passed, 0 failed, 0 skipped**, 28 files, "All passed".
  Local run as the user `dev` of this agent machine; CI runs the same suite as a user
  outside the group `libvirt` and in five host containers; whether this user is in the
  group `libvirt` was not checked.

**Not run:** `tests/run.sh lint`, `private`, `e2e` (real VMs and containers); no machine
was created. Every e2e claim below rests on the test bodies' names and CI's workflow, not
on a run here.

**Texts read:** `design/requirements.md` (whole), `design/spec.md` (lines 1-30 and
1252-1456: components, privileges, CLI conventions, install, tests and CI, open
questions; the rest only through its headings), `README.md` (whole), `CLAUDE.md`
(whole). Issues and pull requests: `werkstatt-read modama-rdm/devvm 8` (the issue of
26407fc) and `werkstatt-read modama-rdm/devvm 30` (the pull request of 05370d4; its text
is marked as data, an agent's draft). History: all 121 commits of `upstream/main`
(`git log --shortstat`, and the bodies of the commits that introduced or changed an
area).

**Behaviour taken from a text only** is marked "documented, not verified" in the State
column; those rows are listed again in area S.

Legend for the tables: **State**: built (on `upstream/main`), specified but not built,
proposal, documented, not verified. **Scope** uses the product's words: VM (libvirt),
container (Podman, Docker), ordinary machine, agent machine, machine from a remote,
shared checkout, no shared checkout. Unit tests are named by file (`tests/unit/X.sh`,
"U:X"), end-to-end tests by file and function ("E:X").

---

## A. Getting devvm: install, update, version

| ID | Name | What it does for its user | State | Scope | Source |
|---|---|---|---|---|---|
| I1 | `install.sh` | Puts the `devvm` command on your PATH from a git clone (cloning first if run outside one), without root; run again, it updates. | built | all hosts; never replaces a file that is not a link | `install.sh:1-48`; U:install |
| I2 | Install says what is next | After install, tells you if `~/.local/bin` is not on PATH, if virt-install is missing, and to run `devvm setup`. | built | all | `install.sh:44-48` |
| I3 | `devvm update` | Pulls the newest devvm into its clone; on a clone fixed at a tag or commit it says there is nothing to pull. | built | all | `devvm:783-791`; U:install (`test_update_on_a_detached_clone`) |
| I4 | `devvm version` | Prints the installed version (`git describe`). | built | all | `devvm:792-795, 825` |
| I5 | `devvm --version` | Says which commit runs, its date, and whether it is a release or a candidate, without network, libvirt or settings. | built | all; "release" judged from the clone's refs (`refs/werkstatt-update/release`, else `origin/stable`) | `devvm:796-818`; U:install (`test_version_of_a_release`, `…_candidate`, `…_without_a_stable_branch`) |
| I6 | Fixed version | Checking out a tag in the clone pins devvm; install and update keep working. | built | all | `install.sh:151-156`; `devvm:785-789`; U:install (`test_install_from_a_detached_clone`) |
| I7 | Works through a symlink | devvm finds its own files next to the resolved script and acts on the repository of the current folder, not its own. | built | all | `devvm:11-13, 697-699` |

## B. Site settings and configuration

| ID | Name | What it does for its user | State | Scope | Source |
|---|---|---|---|---|---|
| I8 | `devvm setup` | Asks once for the folder of images and disks, the SSH key that logs in, whether machines are agent machines by default and the agent account's login, then writes `~/.config/devvm/site.env`. | built | all hosts; two variants: libvirt host (pool default `/var/lib/libvirt/images/devvm`), host with only Podman or Docker (pool default `~/.local/state/devvm`, nothing of libvirt asked) | `devvm:441-591`; U:setup (34 tests) |
| I9 | Setup run again | Offers the current values, keeps every line it does not ask about, writes once and says which lines changed or that nothing did. | built | all | `devvm:614-656`; U:setup (`test_a_second_run_keeps_the_lines_it_does_not_ask_about`) |
| I10 | Setup stops plainly | Every early stop says that setup did not complete, why, that nothing was written, and what to do (e.g. `ssh-keygen -t ed25519`). | built | all | `devvm:432-439, 488-498`; U:setup (`test_every_stop_of_setup_says_it_did_not_complete`) |
| I11 | Pool checks at setup | Refuses a pool folder you cannot write to (with `sudo chown`), makes it searchable, names the first folder above it that QEMU cannot pass, and on SELinux-enforcing hosts prints the label commands. | built | libvirt hosts; the SELinux lines only with SELinux enforcing and a pool outside `/var/lib/libvirt/images`; QEMU's user `libvirt-qemu`, on Rocky `qemu` | `devvm:76-110, 541-561`; U:setup (`test_setup_names_the_qemu_user_and_selinux_lines_of_the_family`) |
| I12 | Setup ends with the next command | A complete setup ends "in a git checkout of your project, run: devvm create" (with `--backend` on a host without libvirt; "Then," after a step it named). | built | all; `DEVVM_NEXT_HINTS=0` in the environment leaves it out | `devvm:569-590`; U:setup (`test_a_complete_setup_ends_with_the_next_command`) |
| I13 | Layered settings | Settings come from devvm's defaults, then the site, then the project's `.devvm/config.env`, then the environment of one command; later wins. | built | all | `devvm:3-8, 857-1007`; `defaults.env:1-3`; U:settings (`test_precedence_defaults_site_project_env`) |
| I14 | Site limits | `DEVVM_MAX_VCPUS`, `…_RAM_MB`, `…_DISK_GB` in site.env cap every machine; a project cannot raise them; create refuses a larger one. | built | all backends; containers have no disk limit (no disk size) | `devvm:999-1006, 1629-1647, 4215`; U:settings (`test_a_project_cannot_raise_the_site_limits`) |
| I15 | Lines only the site sets | Agent forwarding, agent default, agent account, the enrolment and the shared token's line count from `site.env` alone; a project file that assigns them stops devvm. | built | all | `devvm:168-175, 1014-1056`; U:ssh_options, U:agent_machine |
| I16 | Names `DEVVM_*` only | Settings have the same `DEVVM_*` names in files and environment, so generic shell variables (`PACKAGES`) no longer change devvm. | built | all | `defaults.env`; commit c735692 |
| I17 | `devvm init` | Writes a starting `.devvm/config.env` for the project, with the VM prefix and commented examples. | built | in a git repository | `devvm:701-725` |
| I18 | Defaults | 8 cores, 16384 MB, 80 GB, Debian 13 with Docker, user `dev`, shared checkout at `/workspaces`, libvirt `qemu:///system` and network `default`, backend libvirt. | built | all | `defaults.env:11-103` |

## C. Naming and finding machines

| ID | Name | What it does for its user | State | Scope | Source |
|---|---|---|---|---|---|
| I19 | One machine per branch or worktree | Each checkout gets its own machine, named `<repository>-<branch>`, with its own disk, snapshots and fetched refs. | built | machines made from a checkout | `devvm:1069-1106, 727-734`; U:settings (`test_vm_name_from_branch`, `test_linked_worktree_uses_main_repository_name`) |
| I20 | `-n VM` | Addresses any other machine by name (also `--vm`, or `DEVVM_VM_NAME` in the environment). | built | all | `devvm:736-745, 1081-1088`; U:settings (`test_option_n_selects_vm`) |
| I21 | `devvm use` | Keeps one machine for a checkout across branches; `use` shows it, `use --clear` returns to the branch's machine; kept per worktree in the git directory, never committed. | built | checkouts | `devvm:931-939, 5416-5451`; U:use (11 tests) |
| I22 | Name precedence | `-n`, then the environment, then `use`, then settings, then the branch; the "No VM" message fits where the name came from. | built | all | `devvm:1076-1106, 1609-1627`; U:use (`test_precedence_option_environment_use_settings_branch`) |
| I23 | `devvm ls` | One table of every machine on the host, VMs and containers, with backend, state, address, disk use and snapshots; `*` marks this checkout's. | built | all backends; `-a` accepted, changes nothing | `devvm:5453-5548`; U:containers (`test_ls_lists_vms_and_containers_in_one_table`), U:hints |
| I24 | ls tells what it could not see | Names a backend that did not answer or that settings left out, and how to reach a listed machine when the checkout has none. | built | all | `devvm:5487-5547`; U:containers (`test_ls_names_a_tool_it_cannot_ask`) |
| I25 | One name space | A name is unique across libvirt, Podman and Docker; create refuses a taken name, and devvm stops where two backends hold one. | built | all backends | `devvm:307-365, 3907-3945`; U:containers (`test_a_name_in_libvirt_and_a_container_stops_devvm`) |
| I26 | Hints spell the name | A hint for the next command repeats `-n NAME` where you gave it. | built | all | `devvm:3215-3222`; U:create (`test_create_hint_names_the_vm_given_with_n`) |
| I27 | No default without a branch | On a detached HEAD or outside a repository, devvm asks for `-n`; help, `ls`, `use` and `images` still work. | built | all | `devvm:1092-1104`; U:settings (`test_detached_head_has_no_default_vm`) |
| I28 | Branch names that collide | Branches that differ only in non-alphanumeric characters (`a/b`, `a-b`) get the same machine name; not detected. | built (accepted limitation) | machines named by branch | `devvm:1073`; `design/requirements.md:390-391` |

## D. Creating a machine (VM)

| ID | Name | What it does for its user | State | Scope | Source |
|---|---|---|---|---|---|
| I29 | `devvm create` | Downloads and checks the guest image, makes a copy-on-write disk, starts the VM, waits for provisioning, takes snapshot "clean" and prints the next steps. | built | VM | `devvm:4408-4638, 4642-4673`; E:lifecycle (`test_lifecycle`) |
| I30 | Size asked and confirmed | Shows cores, memory and disk with where each value comes from; at a terminal each can be changed and Enter makes it; without a terminal it takes them and says so. | built | VM; container without disk | `devvm:1649-1716`; U:create (`test_create_at_a_terminal_lets_each_value_be_changed_and_asks`) |
| I31 | Says what it shares first | Before making anything, lists each shared folder (writable or read-only) and volume, or that nothing is shared. | built | all backends | `devvm:2076-2093`; U:create (`test_create_says_what_it_shares_before_it_creates`) |
| I32 | `create --no-wait` and `wait` | Returns once the VM boots; `wait` then waits for SSH and cloud-init, shows the log's end on a failure and reports Docker's version. | built | VM; container (`wait`); not with `--from` | `devvm:4631-4634, 4715-4745`; U:ssh_probe |
| I33 | Early, plain failures | Stops before the download where QEMU cannot reach the pool, where the network cannot start (with libvirt's message), where the disk is smaller than the image, or where the VM or disk exists. | built | VM | `devvm:4477-4499, 3224-3242, 1337-1351, 4544-4547`; U:create, U:image (`test_a_disk_smaller_than_the_image_is_refused`) |
| I34 | Nothing left behind | A failed or interrupted create removes its disk and the temporary folder with the host key, so it can simply run again. | built | VM | `devvm:4560-4573, 3801-3831`; U:create (`test_failed_create_leaves_no_disk_and_can_be_repeated`) |
| I35 | Parallel creates | One create per name at a time, and one virt-install per pool at a time, so several creates at once do not break each other. | built | VM | `devvm:3832-3875`; U:create (`test_two_creates_at_once_run_virt_install_one_after_the_other`) |
| I36 | Provisioning by cloud-init | The VM user gets your uid and gid, passwordless sudo, Docker and the adm group; the packages and the project's provisioning script run once. | built | VM and container; admin group `sudo`, on Rocky `wheel` | `cloud-init/user-data.tmpl`; `devvm:3070-3138, 1363-1366`; U:cloud_init |
| I37 | Docker per family | `@docker` in the packages installs the family's Docker: Debian's and Ubuntu's own packages, on Rocky Docker CE from Docker's repository with the key shipped in devvm. | built | VM; left out in containers | `devvm:1352-1362, 3084-3097, 1205-1211`; `cloud-init/docker-ce-rhel.asc`; U:cloud_init (`test_packages_and_admin_group_per_family`) |
| I38 | Restart of a Rocky guest | A Rocky guest whose updates need a restart is restarted once before "clean", and Docker is checked after it. | built | VM with family el | `devvm:1367-1389`; U:image (`test_an_el_guest_that_needs_it_is_restarted_before_the_snapshot`) |
| I39 | Shells start in the workspace | A login and `devvm ssh CMD` start in the shared checkout, as a devcontainer terminal does. | built | shared checkout | `devvm:3029-3030, 1803-1809`; U:hints (`test_ssh_command_runs_in_the_workspace`) |
| I40 | Git identity copied | Your git name and email go into an ordinary machine at create; with a shared checkout git in the VM does not prune the host's other worktrees. | built | ordinary machines; none in agent machines | `devvm:3031-3044`; U:agent_machine (`test_an_ordinary_vm_gets_the_git_identity_as_before`) |
| I41 | Next steps by use | After create, prints the next commands for interactive work and for test runs, fitted to the machine (shared, unshared, from a remote, container, agent). | built | all; `DEVVM_NEXT_HINTS=0` shortens the agent machine's | `devvm:3169-3213`; U:hints |

## E. Guest images

| ID | Name | What it does for its user | State | Scope | Source |
|---|---|---|---|---|---|
| I42 | Table of guests | Six guests by short name, each a dated build with its sha256: `debian:13`, `ubuntu:22.04`, `ubuntu:24.04`, `ubuntu:26.04`, `rocky:9`, `rocky:10`; also each one's container image. | built | VM (url, sha256, osinfo, family, eol); container (oci) | `images:1-23`; U:image (`test_every_entry_is_complete_and_supported`), U:containers (`test_every_short_name_has_a_container_image`) |
| I43 | `--image SPEC`, `DEVVM_IMAGE` | Chooses the guest per machine or per project, by short name or by a cloud image's URL with checksum and family. | built | VM: name or URL; container: name or OCI reference | `devvm:1199-1299, 4409-4421`; U:image |
| I44 | Verified downloads | An image is downloaded over https only, kept by its checksum, refused if the sha256 differs; two creates of one image share one download. | built | VM | `devvm:1300-1336`; U:image (`test_a_download_with_another_checksum_is_not_used`, `test_a_download_in_progress_is_waited_for`) |
| I45 | No credentials in URLs | A URL with a user or password is refused; a login comes from `~/.netrc`. | built | VM | `devvm:1238-1243, 1319-1324`; U:image (`test_a_url_with_credentials_is_refused`) |
| I46 | Unknown osinfo | Where the host's virt-install does not know the guest, devvm says so and uses `linux2024`. | built | VM | `devvm:1401-1412`; U:image |
| I47 | `devvm images [SPEC]` | Lists the short names, or checks a SPEC as create would and says what it names, downloading nothing; works outside a repository. | built | all | `devvm:1390-1400`; U:image (`test_images_as_a_command_outside_a_repository`) |
| I48 | End of support enforced | A unit test fails once a guest's standard support has ended, so the entry gets removed. | built | devvm's own tests | `images:12-13`; U:image |
| I49 | `tools/image-entry` | Prints a new table line for a dated build, its sha256 taken from the distribution's checksum file over https. | built | maintainers | `tools/image-entry` |
| I50 | Old variables refused | The variables that chose the image before `DEVVM_IMAGE` stop create while set, so a project does not get another guest unnoticed. | built | VM | `devvm:4377-4388`; U:image (`test_old_variables_are_refused`) |
| I51 | `devvm prune` | Deletes base images that no disk uses, that the current setting does not name and that were not touched for 7 days; and devvm's container images no container uses. | built | VM images; container images of each tool that answers | `devvm:5550-5590, 4349-4366`; U:image (`test_prune_keeps_recent_images`), U:containers |

## F. Machine lifecycle

| ID | Name | What it does for its user | State | Scope | Source |
|---|---|---|---|---|---|
| I52 | `start` | Makes the machine run in every state: boots it, restores a saved one or continues a paused one, then waits until SSH answers; starts libvirt's network if needed and sets the guest clock after a restore. | built | VM; container (start, unpause) | `devvm:5272-5350`; U:save, U:ssh_probe |
| I53 | `stop` | Shuts the machine down and waits until it is off (a paused VM is resumed first; gives up after 2 minutes). | built | VM; container | `devvm:5372-5414`; U:save (`test_stop_of_a_paused_vm_resumes_it_first`) |
| I54 | `save` | Writes the VM's memory to disk and stops it: frees RAM and CPUs, survives a host reboot; `start` restores running processes. | built | VM only; refused for containers | `devvm:5352-5370`; U:save (`test_save_and_start`) |
| I55 | `status [-v]` | Shows kind, state, address, size, workspace, shared folders, snapshots, and for a machine from a remote its definition, added repositories and enrolment; `-v` adds libvirt's details or a summary of the container. | built | all | `devvm:5124-5235`; U:containers (`test_status_of_a_container`), U:from_remote |
| I56 | `destroy [-y]` | Removes the machine, its disk, snapshots, volumes and stored definition after asking; keeps the base image and (for ordinary machines) the host key. | built | all | `devvm:5237-5270, 4322-4347`; U:agent_machine (`test_destroy_keeps_the_host_key_of_an_ordinary_vm`) |
| I57 | `ip` | Prints where the machine is reached (a VM's address; Podman `127.0.0.1:PORT`; Docker `ADDRESS:22`). | built | all | `devvm:6563, 1718-1724, 3971-3984`; U:containers (`test_ip_ssh_and_git_use_the_published_port`) |
| I58 | States explained | A shut-off, saved or paused machine is named as such, with the command that brings it back, instead of hanging. | built | VM | `devvm:1746-1778`; U:save (`test_ssh_to_a_saved_or_paused_vm_says_so`) |
| I59 | Keys with a passphrase | A key that needs its passphrase counts as "SSH is up" (with a hint at ssh-add); a host key mismatch fails at once. | built | all | `devvm:4675-4713`; U:ssh_probe (`test_start_with_a_key_that_needs_a_passphrase`) |

## G. Snapshots and reset

| ID | Name | What it does for its user | State | Scope | Source |
|---|---|---|---|---|---|
| I60 | `snapshot` | Takes (`snapshot NAME`), updates (`-u`), lists with time (`-l`) and deletes (`-d`) snapshots; "clean" by default; option-like names refused. | built | VM only | `devvm:4784-4857`; U:snapshots, U:cli (`test_snapshot_rejects_option_like_names`) |
| I61 | Live snapshot refused where QEMU cannot | Where QEMU cannot snapshot a running VM with a shared folder (Ubuntu 24.04's), devvm refuses and prints the three commands to take it while off; create then says it has no "clean". | built | VM with a shared folder on such hosts | `devvm:4859-4907`; U:snapshots (`test_a_refused_live_snapshot_is_refused_with_the_commands`) |
| I62 | `reset [-y] [SNAP]` | Returns the VM to a snapshot ("clean" by default), with its clock set; a snapshot taken while off boots and waits for SSH. | built | VM only | `devvm:5035-5122`; U:snapshots, U:save |
| I63 | Unpushed work listed before reset | Lists changed files, commits on no remote, a detached HEAD's commits, stashes and branches not fetched to the host, in the VM's repositories, and asks; `-y` for scripts. | built | VM; repositories directly in the VM user's home folder | `devvm:4909-5033`; U:unpushed (23 tests) |
| I64 | Safe report from the VM | The VM has 30 s and 64 KiB to answer; at most 20 lines, printable ASCII, each cut at 200 characters; no answer counts as "cannot look" and asks. | built | VM | `devvm:4977-4999`; U:unpushed (`test_a_stalled_vm_is_cut_off`, `test_c1_controls_and_bidi_overrides_do_not_reach_the_terminal`) |
| I65 | Reset discards a saved state | A saved memory state is removed before the revert, so it cannot be restored over the reverted disk. | built | VM | `devvm:5065-5070`; U:save (`test_reset_discards_a_saved_state_before_the_revert`) |
| I66 | What reset does not look at | Files outside repositories, repositories deeper than the home folder's first level, stale remote-tracking refs: lost without being listed. | built (accepted limitation) | VM | `design/spec.md:1414-1418` (open question 6); README:1080-1083 |

## H. Shared folders and mounts

| ID | Name | What it does for its user | State | Scope | Source |
|---|---|---|---|---|---|
| I67 | Shared checkout | Your checkout appears read-write in the VM at `/workspaces/<folder>`, files with the same owner on both sides; commits in the VM are commits on the host. | built | machines made from a checkout with `DEVVM_SHARE_WORKSPACE=1` (default); never agent machines | `devvm:1989-2006`; `defaults.env:63-69`; U:mounts (`test_workspace_and_mounts`) |
| I68 | Linked worktrees in the VM | A `git worktree` checkout, its submodules included, works in the VM as on the host. | built | shared checkout | `devvm:1996-2005, 3047-3068`; U:mounts (`test_linked_worktree_with_submodules_in_vm`); issue modama-rdm/devvm#8 |
| I69 | `DEVVM_MOUNTS` | Further host folders (read-write or read-only) and folders on the machine's own disk ("volumes"), in devcontainer `mounts` syntax with its variables. | built | all backends; bind mounts refused for agent machines | `devvm:1966-2074`; U:mounts (`test_variables_in_mounts`, `test_invalid_mounts`) |
| I70 | Missing folder caught | create names a missing mount source and where it is set; `start`, `reset` and `test` refuse while a shared folder is gone; `status` flags it. | built | VM | `devvm:2057-2062, 2121-2147, 5202-5204`; U:mounts (`test_start_and_reset_refuse_when_a_shared_folder_is_gone`) |
| I71 | Shared folders served as you | devvm runs one virtiofsd per shared folder as your user: what root in the VM writes there is yours, setuid runs as you, device nodes are refused. | built | VM on `qemu:///system`, devvm not run as root, virtiofsd with `--translate-uid`, `--migration-on-error` and `--readonly` (1.13 and later) | `devvm:2229-2620`; `design/spec.md` "Shared folders served as the user"; U:shares (52 tests); E:shares (`test_shares_served_as_the_user`) |
| I72 | Read-only that holds | A read-only shared folder stays read-only against root in the VM, also after a remount. | built | VM served as you | `devvm:2495-2532`; `design/requirements.md:305-307` (e2e test) |
| I73 | Pool safety check | Refuses to keep share sockets in a pool that is not yours, is on a network file system, or that others can write to, and says how to fix it. | built | VM served as you | `devvm:2297-2333`; U:shares (`test_a_pool_others_can_write_to_by_acl_or_group_or_on_nfs_is_refused`) |
| I74 | AppArmor rule named | Where AppArmor mediates unix sockets (Ubuntu 26.04), devvm stops once and prints the two commands that add the one rule; it runs no sudo itself; `DEVVM_APPARMOR_CHECK=0` skips the check. | built | VM served as you, hosts with AppArmor socket mediation | `devvm:2334-2404`; U:shares (`test_apparmor_without_the_rule_is_said_with_the_rule`) |
| I75 | Warning where libvirt serves as root | Where devvm cannot serve the folders itself, create, start and reset warn that root in the VM could leave a setuid-root program in a writable shared folder, and name the ways around it. | built | VM on `qemu:///system` with older virtiofsd (Ubuntu 22.04, 24.04), devvm as root, or a VM made before | `devvm:2206-2227, 2968-2987`; U:mounts (`test_start_warns_about_writable_shared_folders`, `test_a_session_libvirt_does_not_warn`) |
| I76 | Older VMs switched | A VM made by an earlier devvm is switched to folders served as you at its next start or reset, its snapshots included, resumably. | built | VM | `devvm:2618-2905`; U:shares (`test_start_switches_a_vm_made_before`, `test_a_resumed_repair_carries_on_where_the_definition_is_not_taken_over`) |
| I77 | Share status | `status` has a line per shared folder: served as you or by libvirt, running with its pid, or stopped. | built | VM | `devvm:2934-2967`; U:shares (`test_status_of_shares_that_are_not_running`) |
| I78 | Only through devvm | A VM with a shared folder served as you does not start through `virsh start` or autostart: it fails closed. | built (accepted limitation) | VM served as you | `devvm:2234-2236`; `design/requirements.md:380-383` |
| I79 | No ACLs on shares | The shared folder supports no POSIX ACLs or `chattr`; put such files on a volume. | built (accepted limitation) | VM shares | README:275-276; `design/requirements.md:375` |
| I80 | Mounts fixed at create | Shared folders and volumes are set when the machine is made; to change them, make it again. | built (accepted limitation) | all | `devvm:2275-2277`; README:268 |

## I. SSH and protection of the host

| ID | Name | What it does for its user | State | Scope | Source |
|---|---|---|---|---|---|
| I81 | Verified SSH | The machine's host key is made on your workstation and checked on every connection, not trusted on first use; a VM made again under the same name keeps it. | built | all backends; an agent machine gets a new key each time | `devvm:1413-1421, 1780-1785, 4581-4584, 4270-4276`; U:agent_machine (`test_destroy_removes_the_host_key_of_an_agent_machine`) |
| I82 | No agent, X11 or local command | Every connection devvm makes, git's included, switches off agent and X11 forwarding and local commands against your `~/.ssh/config`, checked with `ssh -G`; `-X`/`-Y` refused. | built | all backends | `devvm:1417-1421, 1828-1889, 1916-1932`; U:ssh_options (33 tests) |
| I83 | `ssh -A` only by site choice | `devvm ssh -A` is refused unless `site.env` allows it (then with a warning), and always into an agent machine; the refusal says how to move commits instead. | built | all; never agent machines | `devvm:1864-1882`; U:ssh_options (`test_dash_a_is_refused_by_default_and_the_message_says_how_to_allow_it`) |
| I84 | No shared connections | devvm's connections neither become nor use a ControlMaster of your SSH configuration, so another `devvm ssh … tail -f` cannot hold up create. | built | all | `devvm:1422-1426`; U:ssh_options (`test_no_connection_shares_a_master_of_the_users_configuration`) |
| I85 | Key beside the public one | devvm logs in with the private key beside the configured public key, wherever it lies. | built | all | `devvm:1427-1434`; U:ssh_key |
| I86 | `devvm ssh [CMD…]` | Logs in or runs a command; arguments starting with an option go to ssh unchanged (e.g. `-L 8080:localhost:8080`). | built | all | `devvm:1790-1801`; U:hints (`test_ssh_options_go_to_ssh_unchanged`) |
| I87 | No host credentials in the machine | No SSH keys, agent or credentials go in; commits travel through the host's git over SSH. The only exception is an opted-in Claude token. | built | all | `devvm:1916-1932`; `cloud-init/user-data.tmpl:3-5`; README:14-15 |
| I88 | No root for daily use | Membership in the group `libvirt` is enough; under `sudo`, files, downloads and SSH still belong to you. | built | VM hosts | `devvm:15-42`; `design/requirements.md` N4 |
| I89 | System PATH | devvm runs virt-install with the system's PATH, so a conda environment on yours does not break it. | built | VM hosts | `devvm:1185-1186` |
| I90 | Text from the machine as data | Names and output from inside the machine reach your terminal as printable ASCII only. | built | all | `devvm:377-388, 6333-6346`; U:unpushed, U:cp (`test_out_an_escape_character_does_not_reach_the_terminal`) |
| I91 | Questions that fit | A question that guards data (`destroy`, `reset`, trust) defaults to no; one that confirms a step you started (size, setup) to yes; without a terminal a guard fails and names `-y`. | built | all | `devvm:390-400, 501-512, 1700-1707`; U:hints (`test_confirm_without_a_terminal`) |
| I92 | Shared checkout reaches the host | The text warns that a VM can change files the host later runs (`.devvm/`, git hooks, Makefiles) through a writable shared checkout. | documented, not verified (a warning; no code acts on it) | shared checkout | README:283-301 |

## J. Moving code and files

| ID | Name | What it does for its user | State | Scope | Source |
|---|---|---|---|---|---|
| I93 | `push [--force] [REF]` | Pushes a host branch (or `origin/BRANCH`) to the checkout in the machine; the first push creates it with submodules; a rejected push names `fetch` and `--force`. | built | machines without a shared checkout, made from a checkout | `devvm:5613-5656`; U:push_fetch (`test_push_force_passes_the_force_to_git`, `test_rejected_push_names_fetch`) |
| I94 | `fetch` | Brings the machine's branches to the host as `<machine>/*`; says when there is no checkout yet. | built | as I93 | `devvm:5658-5671`; U:push_fetch |
| I95 | push and fetch refuse where pointless | Both refuse for a shared checkout and for a machine from a remote, saying why. | built | as named | `devvm:5601-5612`; U:from_remote (`test_push_and_fetch_refuse`) |
| I96 | `cp` | Copies one file or folder into or out of a machine by `docker cp`'s rules (`:PATH` for this checkout's machine, `VM:PATH` for another); no options, no copy between two machines. | built | all backends; machine running | `devvm:747-776, 5673-6058`; U:cp (72 tests) |
| I97 | Careful copy out | What comes out is unpacked as you into a new empty folder, checked (no FIFOs or devices, nothing unreadable, no setuid, no writing through a link already in the destination, no relative link leading out) before anything is written. | built | all backends | `devvm:5814-5987`; U:cp (`test_out_a_setuid_bit_is_not_kept`, `test_out_the_second_copy_through_a_link`) |
| I98 | No size bound on cp | A copy out of a machine has no limit in size or time. | built (open question whether a bound is wanted) | all | README:582-586; `design/spec.md:1432-1433` |

## K. Test runs

| ID | Name | What it does for its user | State | Scope | Source |
|---|---|---|---|---|---|
| I99 | `devvm test` | Resets the VM to "clean" (asking as reset does), runs the project's `DEVVM_TEST_COMMAND` with your arguments in the checkout in a login shell, and exits with its status. | built | VM from a checkout | `devvm:6060-6117`; U:test_command (14 tests); E:lifecycle |
| I100 | Test options | `-y`, `--no-reset`, `--snapshot SNAP`, `--`; arguments passed on quoted as given. | built | as I99; containers and machines from a remote only with `--no-reset` | `devvm:6073-6092`; U:test_command (`test_y_goes_to_reset_and_after_dashes_to_the_tests`) |
| I101 | Push before tests | Without a shared checkout, the branch is pushed first, also with `--no-reset`, so the tests run the host's code. | built | no shared checkout, made from a checkout | `devvm:6106-6113`; U:test_command (`test_unshared_vm_gets_a_push`) |
| I102 | A project's own `test` | A project's `project_cmd_test` keeps precedence over the built-in command. | built | projects with `commands.sh` | `devvm:6068-6072`; U:test_command (`test_project_command_takes_precedence`) |
| I103 | No test command said | Without `DEVVM_TEST_COMMAND`, `test` names `init` or the file to set it in. | built | all | `devvm:6093-6100`; U:cli (`test_test_command_without_configuration`) |

## L. Project configuration (`.devvm/`)

| ID | Name | What it does for its user | State | Scope | Source |
|---|---|---|---|---|---|
| I104 | `config.env` | Project settings committed with the project, over devvm's and the site's. | built | machines from a checkout; for a machine from a remote, the stored copy | `devvm:983-1005` |
| I105 | `provision.sh` | Runs once in a new machine as its user, after the packages; a failure makes `create` fail with the log's end. | built | all backends | `devvm:3110-3125, 4728-4741` |
| I106 | `commands.sh` | Adds project commands (`project_cmd_<name>` becomes `devvm <name>`), listed in the help; helpers such as `vm_run`, `vm_ssh`, `vm_git` available. | built | all | `devvm:1436-1460, 1568-1570, 6581-6588`; U:cli (`test_usage_lists_project_commands`) |
| I107 | Trust as with a Makefile | A checkout's `.devvm/` runs on the host and in the machine unasked; use devvm only in repositories you trust. | built (stated trust model) | checkouts | README:1163-1164; `design/requirements.md` N9 |
| I108 | Project code withheld when unsure | While libvirt does not answer and the machine is not seen, no `commands.sh` is read and no project command runs (it may be an agent machine). | built | VM hosts | `devvm:1436-1455`; U:agent_machine (`test_a_silent_libvirt_reads_no_checkout_and_runs_no_project_command`) |

## M. Machines from a Git remote (`create --from`)

| ID | Name | What it does for its user | State | Scope | Source |
|---|---|---|---|---|---|
| I109 | `create --from REMOTE` | Makes a machine from a Git remote with no checkout on the workstation; it clones its work repository (`--work`, `--branch`) itself, without credentials, before "clean". | built | all backends; name with `-n` | `devvm:3463-3660, 4642-4673`; U:from_remote (45 tests); E:lifecycle (`test_create_from_a_remote`) |
| I110 | Trust question | Shows remote, owner, commit and the files of its `.devvm/` (or the difference to what you trusted before) and asks before anything of it runs; remembered per remote and content; `-y` does not answer it. | built | all backends | `devvm:3573-3631, 3662-3671`; U:from_remote (`test_changed_definition_shows_the_difference_and_asks`, `test_y_does_not_answer_the_question`) |
| I111 | Without a terminal | Stops and names the two ways on: the same command at a terminal, or `--trust-unread-definition`. | built | all | `devvm:3592-3604`; U:from_remote (`test_no_terminal_stops_and_names_both_ways`, `test_trust_unread_definition`) |
| I112 | Hostile input checked | Remotes in four plain forms only (git's command-running transports refused), plain refs, a definition of at most 100 text files and 1 MiB without links or submodules, written from git's blobs and checked by id. | built | all | `devvm:3253-3257, 3283-3394, 3672-3693`; U:from_remote (`test_remotes_of_other_forms_are_refused_before_git`, `test_a_link_in_the_definition_stops_before_the_question`) |
| I113 | The agent account's remote named | When the remote belongs to the agent account of `site.env`, the question says what trusting it means; nothing is refused for its owner. | built | all | `devvm:3305-3339`; U:from_remote (`test_question_for_the_agent_accounts_fork`) |
| I114 | Stored definition | The trusted `.devvm/` is kept for the machine; every later command reads only it, `status` shows remote and commit, `destroy` removes it. | built | machines from a remote | `devvm:941-955, 1117-1127, 5162-5184`; U:from_remote (`test_later_commands_read_the_stored_definition_only`) |
| I115 | Failed clone said | If the clone fails, the machine is ready without a checkout, and create prints the clone command to run once it has credentials. | built | machines from a remote | `devvm:4659-4671`; U:from_remote (`test_a_failed_clone_ends_with_the_command_to_run`) |
| I116 | Backend and GPU recorded | The backend, image and GPU chosen at `create --from` are kept with the definition; a remote's `.devvm/` cannot choose where its machine runs. | built | all backends | `devvm:3500-3516, 3643-3645`; U:containers (`test_create_from_a_remote_records_the_backend`) |

## N. Agent machines

| ID | Name | What it does for its user | State | Scope | Source |
|---|---|---|---|---|---|
| I117 | `create --agent --from` | Makes a machine for a coding agent that holds nothing of yours: no shared folder, no forwarded agent, no git identity, no Claude token but the one named for it. | built | VM and container; only from a remote | `devvm:4431-4450, 2042-2047, 3031-3038`; U:agent_machine (56 tests); E:lifecycle (`test_agent_machine`), E:containers (`test_podman_agent_machine`) |
| I118 | Agent by default | `DEVVM_AGENT_DEFAULT=1` in `site.env` (asked by setup) makes `create --from` make agent machines; `--no-agent` an ordinary one. | built | site.env only | `devvm:1030-1031, 3495-3499, 4444-4449`; U:agent_machine (`test_the_default_of_the_site_makes_an_agent_machine`) |
| I119 | The mark, for life | A mark outside the machine (libvirt metadata, or a container label) says "agent machine"; it is read before any project file, survives reset, and fails closed. | built | VM (libvirt metadata); container (label `devvm.agent=1`) | `devvm:177-222, 336-346, 3788-3800`; U:agent_machine (`test_a_mark_that_cannot_be_read_stops_the_command`) |
| I120 | No machine left half-made | If the mark cannot be written or create is interrupted before it, the whole machine is removed; one without a mark allows only `status` and `destroy`. | built | VM | `devvm:1166-1181, 3801-3831`; U:agent_machine (`test_create_interrupted_before_the_mark_leaves_nothing_behind`) |
| I121 | New host key each time | An agent machine made again under a name gets a new host key, and `destroy` removes it. | built | all backends | `devvm:4574-4580, 5260-5266`; U:agent_machine |
| I122 | setup-dev runs the site's enrolment | Fetches the site's enrolment at a full commit id on the workstation (running nothing there), unpacks it root-owned in the machine and runs it through a fixed interface; its output is shown as printable ASCII, bounded in size and time; its status is setup-dev's. | built | agent machines | `devvm:6119-6288, 6324-6351`; U:enrolment (36 tests) |
| I123 | Enrolment named and kept | The enrolment can be named in `site.env` or with `--enrol-*` options; the values used are kept per machine and shown by `status`. | built | agent machines | `devvm:6134-6149, 6237-6243, 5185-5194`; U:enrolment (`test_a_later_call_without_options_uses_the_stored_values`) |
| I124 | Claude token per machine | `--claude-token-file` sends a token on standard input, refused if others can read the file; the file stays on the workstation; the shared token of other VMs is not used. | built | agent machines | `devvm:6127-6132, 6176-6183, 6279-6285`; U:enrolment (`test_a_token_file_others_can_read_is_refused`) |
| I125 | Passphrase asked once | At a terminal, a key with a passphrase is asked for once for the whole setup-dev; without a terminal, setup-dev stops before sending anything. | built | agent machines | `devvm:6200-6220, 6292-6322`; U:enrolment (`test_a_key_that_needs_a_passphrase_is_asked_for_once_at_a_terminal`) |
| I126 | `add-work REMOTE` | Clones a further work repository into an agent machine, refusing a name it holds; a failed clone is recorded and can be retried; setup-dev passes every checkout to the enrolment. | built | agent machines from a remote | `devvm:3700-3786, 6190-6198`; U:add_work (12 tests) |
| I127 | Settings from elsewhere ignored, and said | Enrolment lines from the environment or a project file are not used; setup-dev says it ignored them. | built | agent machines | `devvm:1032-1046`; U:enrolment (`test_the_environment_does_not_name_the_enrolment`) |

## O. Development setup in an ordinary machine (`setup-dev`)

| ID | Name | What it does for its user | State | Scope | Source |
|---|---|---|---|---|---|
| I128 | `setup-dev` | Copies your git identity and installs Claude Code, the kaizen plugin, Matt Pocock's skills, OpenSpec with Node.js 22 LTS (checksum checked, telemetry off) and the terminal screenshot tools; skips what is there. | built | ordinary machines, all backends | `guest/setup-dev.sh:1-157`; `devvm:6471-6537`; E:lifecycle |
| I129 | `--parts` | One list chooses the parts (`git`, `screenshots`, `claude`, `kaizen`, `mattpocock`, `openspec`), also in `DEVVM_SETUP_DEV_PARTS`; it says the set before installing; a plugin brings Claude Code with it. | built | ordinary machines | `devvm:6353-6469`; U:setup_dev_parts (27 tests) |
| I130 | Claude token for every VM | `DEVVM_CLAUDE_TOKEN_FILE` in `site.env` hands a Claude token into the machine on standard input, so new machines need no login; warns if others can read the file. | built | ordinary machines, opt-in | `devvm:6521-6535`; `guest/setup-dev.sh:32-47`; U:setup_dev_parts (`test_with_claude_the_token_is_sent`) |
| I131 | Tools on PATH in every shell | `~/.local/bin` goes on the PATH from `.bashrc`, so later shells and `devvm ssh CMD` find what setup-dev installed. | built | ordinary machines | `guest/setup-dev.sh:49-61` |
| I132 | Screenshot tools per family | Installs Xvfb, xterm, xdotool, ImageMagick with apt, or with dnf from EPEL and CRB; says where Rocky 10 lacks them. | built | Debian/Ubuntu; Rocky 9; Rocky 10 partly | `guest/setup-dev.sh:63-101` |
| I133 | Keep it across resets | After setup-dev, suggests `snapshot dev` and `reset dev` to keep what it installed. | built | VM (not containers) | `devvm:6538-6550`; U:containers (`test_setup_dev_names_no_snapshot_for_a_container`) |

## P. Machines in containers

| ID | Name | What it does for its user | State | Scope | Source |
|---|---|---|---|---|---|
| I134 | `--backend podman|docker` | Makes the machine a container instead of a VM (also `DEVVM_BACKEND`); fixed for its life; afterwards the same commands work. | built | Podman, Docker | `devvm:3890-3906, 4170-4320, 4454-4466`; U:containers (69 tests); E:containers (`test_podman_machine`, `test_docker_machine`) |
| I135 | Image built from the distribution's | devvm builds the machine's image from the distribution's own container image (or an OCI reference) once per version; a cloud image URL is refused. | built | containers; Debian, Ubuntu, Rocky bases | `devvm:4026-4092`; `container/Containerfile`; U:containers (`test_the_image_is_reused`) |
| I136 | No systemd, no privilege | tini (catatonit on Rocky 10) runs cloud-init's stages once, then sshd; no added capability; a machine stopped during provisioning carries on at its next start. | built | containers | `container/devvm-start`; `container/Containerfile`; U:devvm_start; E:containers (`test_podman_machine_stopped_during_provisioning`) |
| I137 | Reached only by SSH | Podman publishes sshd on 127.0.0.1 only; a Docker machine gets a network of its own, without traffic between containers, and publishes nothing. | built | containers | `devvm:4233-4244, 4287-4293`; U:containers (`test_a_docker_machine_on_its_own_network`) |
| I138 | Docker forward policy said | Before a Docker machine, devvm warns when the host's FORWARD policy is not DROP (or says how to check without root). | built | Docker | `devvm:4155-4167`; U:containers (`test_a_docker_create_names_the_forward_policy`) |
| I139 | No root files from a container | A writable shared folder is refused where root in the machine is root of the host (Docker without id mapping, Podman as root, or a tool that cannot be asked); `start` warns and `status` says "Unsafe" for older ones. | built | Docker, rootful Podman; rootless Podman maps root away | `devvm:2149-2204, 4200-4206, 5206-5212`; U:containers (`test_docker_refuses_a_writable_shared_folder`, `test_rootful_podman_gets_no_writable_shared_folder`) |
| I140 | Refusals with a way on | Snapshots, reset, save, test with reset and Docker inside are refused in one line each, naming what to do instead. | built | containers | `devvm:1599-1607, 4220-4230, 6085-6087`; U:containers (`test_snapshots_reset_and_save_are_refused`) |
| I141 | `--gpu` | Gives a container all of the host's NVIDIA GPUs (Docker's runtime, Podman's CDI), after checking the host's prerequisite and naming the missing command; refused for VMs. | built | containers; also agent machines | `devvm:4107-4132, 4402-4406`; U:containers (`test_gpu_with_docker_needs_the_nvidia_runtime`, `test_gpu_with_podman_needs_a_cdi_specification`) |
| I142 | Volumes as named volumes | A `type=volume` mount becomes the tool's named volume, removed by `destroy`. | built | containers | `devvm:4256-4260, 4336-4338`; U:containers (`test_destroy_removes_the_container_and_its_volumes`) |
| I143 | A tool that does not answer | A container tool or libvirt that does not answer is left out for the command and named; create refuses then; `DEVVM_CONTAINER_TOOLS` leaves a tool out on purpose. | built | all backends | `devvm:224-306, 885-912, 3907-3945`; U:containers (`test_a_tool_left_out_is_not_asked`) |
| I144 | Without libvirt | On a host with only Podman or Docker, `setup`, `ls` and container machines work; only `create --backend libvirt` names what is missing. | built | hosts without libvirt | `devvm:831-840, 456-468`; U:containers (`test_ls_on_a_host_without_libvirt`), U:setup |
| I145 | Interrupted create | An interrupted container create removes what it made before the start; after it, says how to finish or remove. | built | containers | `devvm:4133-4153, 4262-4309`; U:containers (`test_an_interrupted_create_says_how_to_go_on`) |
| I146 | Paths with `:` or `,` | Shared paths holding `:` or `,` are refused for a container, with the way on. | built | containers | `devvm:4184-4214`; U:containers (`test_a_path_with_a_colon_is_refused_for_a_container`) |

## Q. Host prerequisites and messages

| ID | Name | What it does for its user | State | Scope | Source |
|---|---|---|---|---|---|
| I147 | Missing prerequisites named in order | Names what is missing and the install line for your host's family first, then the `libvirt` group, then `devvm setup`. | built | hosts of family Debian, Ubuntu (22.04 without virtiofsd), el (Rocky); another family gets Debian's line, marked as such | `devvm:44-166`; U:hints (`test_the_install_line_follows_the_hosts_family`, `test_missing_packages_are_named_before_the_group`) |
| I148 | libvirt not running | Says libvirt is installed but not running and prints the command that starts it (Rocky: its sockets; elsewhere `libvirtd`). | built | VM hosts | `devvm:130-145, 273-293`; U:hints (`test_a_command_on_a_vm_names_how_to_start_libvirt`) |
| I149 | One message, no raw errors | A missing machine gives one message fitting where its name came from; libvirt's words are passed on only where they say why. | built | all | `devvm:1609-1627`; U:cli (`test_commands_on_a_missing_vm_say_so_once`) |
| I150 | Predictable CLI | Commands refuse arguments they do not take; help goes to stdout with status 0, also outside a repository; an unknown command's error comes after the usage. | built | all | `devvm:402-407, 828-830, 6579-6594`; U:cli (`test_help_outside_a_git_repository`, `test_unknown_command_error_comes_last`) |
| I151 | Help per command | `devvm <command> --help` printing that command's help. | specified but not built ("deferred"); only `snapshot --help` prints the whole usage | all | `design/spec.md:1406-1407` (open question 4); run: `./devvm create --help` → "Unknown option for create: --help" |

## R. devvm's own development

| ID | Name | What it does for its user | State | Scope | Source |
|---|---|---|---|---|---|
| I152 | `tests/run.sh` | Runs the private-data check, shellcheck, unit tests (parallel, about 20 s claimed) and end-to-end tests with real VMs and containers, per suite or file. | built | contributors | `tests/run.sh`; `tests/lint.sh`; run here: 661 unit tests passed |
| I153 | Pre-push hook | Before a push, checks the commits it publishes for private data, then runs the tests. | built | contributors who switch it on | `.githooks/pre-push` |
| I154 | Private-data check | Refuses tokens, private keys, private IPv4 addresses and your own denylist in tracked files, naming place and kind, never the value. | built | contributors | `tools/check_private_data.py`; U:private_data; README:1199-1203 |
| I155 | CI | On pull requests and by hand: lint and unit tests; unit tests in Debian 13, Ubuntu 22.04, 26.04, Rocky 9 and 10 host containers; end-to-end on an Ubuntu 26.04 runner with KVM for guests Debian 13, Ubuntu 24.04, Rocky 9; missing prerequisites fail there. | built | `.github/workflows/tests.yml` | `.github/workflows/tests.yml:1-146` |
| I156 | Develops in its own VM | `devvm create` in devvm's repository makes a VM that is itself a devvm host with nested VMs. | built | contributors | `.devvm/config.env`; `.devvm/provision.sh` |
| I157 | Tests with a passphrase key | The end-to-end tests use a key that needs a passphrase, typed at a pseudo terminal, as a person's would. | built | contributors | `tests/pty_drive.py`; README:1211-1215; commit a215cad |

## S. Specified but not built, proposals, and what only a text backs

| ID | Name | What it would do, or what the text claims | State | Scope | Source |
|---|---|---|---|---|---|
| I158 | GPU for VMs | A libvirt VM with the host's GPU (VFIO). | proposal ("not offered for libvirt machines yet") | VM | `devvm:4402-4406`; README:793 |
| I159 | GPU by index | Choosing one GPU of several. | proposal (lean: not until a host has two) | containers | `design/spec.md:1437-1438` (open question 11) |
| I160 | `git status` check at create | create checks that git works in the VM. | proposal (open question 3) | shared checkout | `design/spec.md:1405` |
| I161 | Trust question for a checkout's `.devvm/` | Ask, as for a remote, before a checkout's `.devvm/` runs. | proposal (lean: not now) | checkouts | `design/spec.md:1421-1423` (open question 7, d3-c) |
| I162 | Bound on `cp` | A size or time limit on copies out of a machine. | proposal (open question 9) | all | `design/spec.md:1432-1433` |
| I163 | `test --no-reset` without push | Skip the push of an unshared VM unless asked. | specified but not built (the owner accepted the lean; code and README push) | no shared checkout | `design/spec.md:1395-1397` (open question 1); `devvm:6110` |
| I164 | Id mapping in libvirt | A request to libvirt to map a share's ids, so libvirt could serve as you. | proposal ("to be filed"; outside devvm) | VM | `design/requirements.md:307-308` |
| I165 | Supported hosts | Debian 13, Ubuntu 22.04, 24.04, 26.04, Rocky 9 and 10 as hosts. | documented, not verified as a whole: install lines exist per family (I147); VMs run in CI only on an Ubuntu 26.04 host; Ubuntu 22.04 hosts only in unit tests (requirements) | VM hosts | README:23-25; `design/requirements.md:346-355`; `.github/workflows/tests.yml` |
| I166 | Rocky 10 host with Docker | Two `DOCKER-USER` rules let VMs reach the network where Docker drops forwarding. | documented, not verified (advice, no code) | Rocky 10 hosts with Docker | README:37-44 |
| I167 | Who reaches a Docker machine | Which hosts and VMs reach a Docker machine's ports, by Docker version. | documented, not verified (probe results in text) | Docker | README:735-753 |
| I168 | What rootless Podman reaches | A Podman machine reaches what the host reaches, and the host at `169.254.1.2`. | documented, not verified (probe of 2026-12-12 in text) | Podman | README:807-813 |
| I169 | Shares as you on Rocky, after logout | Serving as you under SELinux, after a logout with and without linger, and with restricted user namespaces. | documented, not verified ("not tried") | VM served as you | `design/spec.md:1440-1446` (open question 12) |
| I170 | GPU on real hardware | `--gpu` on a host with an NVIDIA GPU. | documented, not verified here: built and unit-tested with stubs; pull request modama-rdm/devvm#30 (data) said "Not tried on a real GPU yet"; a code comment cites a GPU runbook of 2026-12-14; no e2e test | containers | `devvm:4094-4099`; `werkstatt-read modama-rdm/devvm 30` |
| I171 | 100 GB per VM | The pool needs about 100 GB of free space per VM. | documented, not verified (guidance) | VM | README:129; `devvm:479-480` |

---

## Variants found, per axis

| Axis | Values | Where |
|---|---|---|
| Backend | libvirt (default), podman, docker | `--backend`, `DEVVM_BACKEND`; `devvm:3894-3906` |
| Machine kind | ordinary, agent | `--agent`/`--no-agent`, `DEVVM_AGENT_DEFAULT`; `devvm:4369-4375, 3495-3499` |
| Origin | checkout, Git remote (`create --from`) | `devvm:4410-4412` |
| Checkout in the machine | shared (`DEVVM_SHARE_WORKSPACE=1`), pushed (`=0`), cloned in the machine (from a remote) | `defaults.env:63-69`; `devvm:1061-1067` |
| Guest | `debian:13`, `ubuntu:22.04`, `ubuntu:24.04`, `ubuntu:26.04`, `rocky:9`, `rocky:10`; any cloud image URL (VM); any OCI reference (container) | `images`; `devvm:1212-1218` |
| Guest family | debian, ubuntu, el | `images`; `devvm:1291, 1354-1366`; `guest/setup-dev.sh:69-100`; `container/Containerfile` |
| Host family | debian, ubuntu (22.04 apart), el; other (Debian's line, marked) | `devvm:48-79` |
| libvirt connection | `qemu:///system` (default; devvm serves shares, QEMU user check), other such as `qemu:///session` (libvirt serves as the user; no warning) | `DEVVM_LIBVIRT_URI`; `devvm:2219-2221, 2255-2266, 4496` |
| Who serves a VM's shared folders | devvm as the user (virtiofsd with the needed options, not root, system libvirt); libvirt as root (warning) | `devvm:2247-2266, 4506-4526` |
| Mount type | bind read-write, bind read-only, volume | `devvm:2014-2071` |
| Container tool's id mapping | rootless Podman (maps), rootful Podman, Docker without mapping, Docker rootless or `userns-remap` (maps), tool that cannot be asked | `devvm:2159-2174` |
| Container tools asked | `podman docker` (default), one of them, none | `DEVVM_CONTAINER_TOOLS`; `devvm:885-908` |
| GPU | none, all NVIDIA GPUs (Docker runtime / Podman CDI) | `--gpu`; `devvm:4108-4132` |
| setup-dev parts | git, screenshots, claude, kaizen, mattpocock, openspec; `default`, `all`; signs `+`/`-` | `devvm:6355-6356`; `guest/setup-dev.sh:17` |
| setup-dev mode | ordinary (devvm's installs), agent (site's enrolment) | `devvm:6491-6500` |
| Claude token | none, shared (`DEVVM_CLAUDE_TOKEN_FILE`, ordinary), per machine (`--claude-token-file`, agent) | `devvm:6129, 6501-6535` |
| Invoked as | user in group `libvirt`, via `sudo`, as root | `devvm:15-31, 127-129`; `own_virtiofsd` |
| Terminal | at a terminal (questions), without (taken as shown, or stop and name `-y` / the way on) | `devvm:390-400, 1674-1680, 3592-3604` |
| SSH key | loaded in ssh-agent, needs a passphrase, without passphrase | `devvm:4675-4713, 6200-6220` |
| Host security modules | AppArmor with unix-socket mediation (rule needed), SELinux enforcing (label lines), neither | `devvm:2334-2404, 104-110` |
| Hints | `DEVVM_NEXT_HINTS` 1, 0 | `defaults.env:99-103` |
| Test suites | private, lint, unit, e2e, all, FILE | `tests/run.sh:2-13` |
| CI matrix | unit-hosts: `debian:13`, `ubuntu:22.04`, `ubuntu:26.04`, `rockylinux/rockylinux:9`, `:10`; e2e guests: `debian:13`, `ubuntu:24.04`, `rocky:9` (on `ubuntu-26.04`) | `.github/workflows/tests.yml:48, 81` |
| Test environment | `DEVVM_E2E_POOL_DIR`, `DEVVM_E2E_REQUIRED`, `DEVVM_E2E_IMAGE`, `TESTS_JOBS` | `.github/workflows/tests.yml:127-130`; `tests/run.sh:9` |

No plugin registry and no optional extras were found; the only extension point is a
project's `commands.sh` (I106). The enrolment (I122) is an external program devvm calls
through a fixed interface.

---

## Differences between text and code

| # | Text says | Code or run shows |
|---|---|---|
| T1 | README:203-205: `devvm --help` outside a git repository fails with "Not in a git repository, no default VM" ("a known defect"). | Fixed: help is allowed without a VM (`devvm:1094`, commit b2b96c8); run from `/tmp`: exit 0; U:cli `test_help_outside_a_git_repository`. |
| T2 | README:1187-1189: `shellcheck` is optional, "tests that need them are skipped". | `tests/lint.sh:4` fails the lint suite when shellcheck is missing ("shellcheck is not installed", exit 1), so the default `tests/run.sh` fails, not skips. (For `python3-yaml` the skip is true: `tests/unit/cloud_init.sh:26, 46`.) |
| T3 | `design/spec.md:1382-1383`: actions are "pinned to major tags (`actions/checkout@v7`), not commit SHAs". | `.github/workflows/tests.yml:18, 52, 73` pin `actions/checkout` to a commit SHA (`3d3c42e…`, v7.0.1) with `persist-credentials: false`. |
| T4 | `design/spec.md` "Tests and CI": lint and unit on ubuntu-24.04, e2e on ubuntu-26.04; the components table lists only `e2e/lifecycle.sh` (`design/spec.md:17`). | The workflow also runs the unit tests in five host containers (`unit-hosts`) and e2e for three guests; `tests/e2e/` also holds `containers.sh` and `shares.sh`. |
| T5 | `devvm:2` ("disposable … VMs") and `CLAUDE.md:3` ("disposable libvirt/KVM development VMs"). | `design/requirements.md:39-42` (F1): "the documentation must not suggest" short-lived machines, and a colleague misread "disposable"; machines are also containers now. |
| T6 | `devvm init` writes the comment "Debian packages installed in the VM" (`devvm:714`). | Packages are named by the guest family's own names, with `@docker` per family (`defaults.env:51-55`, README:1132-1136). |
| T7 | `design/spec.md:1395-1397` (open question 1): the owner accepted the lean "skip the push unless asked" for `test --no-reset`. | Code (`devvm:6110`) and README:1104-1106 push before every test run of a VM without a shared checkout. Unresolved between the recorded lean and the code. |
| T8 | README:23-25 lists Ubuntu 22.04 among supported hosts. | `design/requirements.md:355`: "Ubuntu 22.04 as a host only in unit tests in a container, not with VMs"; CI runs no VM on 22.04. Text against text; the code has its install line (`devvm:68-69`). |
| T9 | Pull request modama-rdm/devvm#30 (data, 2026-12-15): "`devvm ls -a` lists VMs and containers". | `ls` lists every machine without `-a`; `-a` is accepted and changes nothing (`devvm:5455-5460`, commit 2a7b092 of the same day). The pull request text is older than the change. |
| T10 | README:1192 and CLAUDE.md:3-4: the default test run takes "about 20 s". | Not measured here (the unit suite alone was run; its time was not recorded). |

No other contradiction was found between the help text (`./devvm --help`) and the code
paths read; every option in the help exists in a parser (`devvm:4415-4428, 3465-3486,
6475-6489, 5618-5624, 3724-3731, 6073-6082`).

---

## History per area

Size of the introducing change: files changed, lines added/removed, test files touched
(from `git show --stat`). "Last changed" is the newest commit on `upstream/main` that
touched the area's code or tests (`git log -1 -- <files>`); several areas were last
touched by 9bc0fe7 (2026-12-18, "Tests: setfacl as a prerequisite in the unit tests"), a
test-prerequisite change, which is named where it is the last one. Reasons are quoted
from commit bodies unless another source is named.

| Area | Introduced by | Size | Last changed | Reason given |
|---|---|---|---|---|
| A Install, update, version | c071b47 (2026-11-03); `--version` 0e260b3 (2026-12-08) | 4 files, +81/−12, 0 tests; 6 files, +241/−10, 2 tests | install.sh d219dc6 (2026-12-15); U:install 0ab22b7 (2026-12-15) | "The command is named for what it does, not for its language. install.sh links it into ~/.local/bin" (c071b47); "devvm --version names the commit. Refs uellue-bot/devvm#16" (0e260b3) |
| B Site settings | e11fd57 (2026-10-27): site.env; order and limits 00393ca (2026-11-03); `setup` questions f8842b3, 2a7b092 | 6 files, +266, 0 tests; 8 files, +346/−61, 5 tests | U:setup 40f197a (2026-12-15) | "Generic settings live in defaults.env, site-specific ones (storage location, SSH key) in the gitignored site.env" (e11fd57); "The site's DEVVM_MAX_VCPUS/RAM_MB/DISK_GB cap the VM size; create refuses a larger VM and a project cannot raise them" (00393ca); the owner: "an important point for a site is to set an upper limit for storage, CPU and RAM" (`design/requirements.md:80-82`) |
| C Naming and finding | 1b229a0 (2026-11-02); `use` 583c118 (2026-11-05) | 6 files, +433/−53, 0 tests; 6 files, +271/−44, 2 tests | c41f445 (2026-12-15, ls) ; U:hints 61a8dba (2026-12-18) | "Allow managing multiple VMs, by default one per git branch" (1b229a0); "for a VM that outlives its branch" (583c118) |
| D Creating a VM | e11fd57 (2026-10-27); wait and "clean" b9afb11 (2026-11-03); size asked f8842b3 (2026-12-08) | 6 files, +266, 0 tests; 2 files, +111/−23, 0 tests | 61a8dba (2026-12-18, shares at create); U:create 97f33b9 (2026-12-18) | "to run the deploy/ services and Docker-based tests isolated from the host" (e11fd57); "With a key that needs a passphrase, every probe failed authentication, so it looked hung for about five minutes" (b9afb11); "Refs uellue-bot/devvm#13, #18" (f8842b3) |
| E Guest images | fef2820 (2026-12-15) | 12 files, +624/−64, 5 tests | images 05370d4 (2026-12-15); U:image 9bc0fe7 (2026-12-18) | Commit body lists what was built, no reason; the owner: "support both as a host and as a guest all supported stable versions of Debian, Ubuntu and Rocky … an option to insert a parameter or URL to specify the guest" (`design/requirements.md:359-361`) |
| F Lifecycle | e11fd57 (2026-10-27); `save` 1f8991c (2026-11-04); `prune` 1b229a0 | 6 files, +341/−31, 2 tests (1f8991c) | f9c3479 (2026-12-18, stop under the shares lock) | "it frees RAM and CPUs and survives a host reboot" (1f8991c); "user request, 2026-11-04" (`design/requirements.md:139-141`) |
| G Snapshots and reset | e11fd57 (2026-10-27); management cee2fca (2026-11-03); unpushed work a69c447 (2026-12-08) | 3 files, +76/−3, 1 test; 9 files, +576/−23, 5 tests | 5a89bd0, f9c3479 (2026-12-18); U:snapshots 61a8dba | "snapshot -u updates an existing snapshot, -l lists, -d deletes" (cee2fca); "list what a revert would lose" (a69c447); "I have now a dev2 since dev was taken too early" (`design/requirements.md:66`) |
| H Shared folders | c3df199 (2026-11-03); served as you 61a8dba (2026-12-18) | 4 files, +356/−33, 0 tests; 12 files, +1260/−84, 8 tests | f9c3479 (2026-12-18) | "share the checkout with the VM, like devcontainers" (c3df199, subject); "libvirt runs virtiofsd as root and cannot map a share's ids for it, so root in a VM could leave setuid-root programs and device nodes in a writable shared folder (N10)" (61a8dba) |
| I SSH and host protection | verified host key 1b229a0 (2026-11-02); no forwarding d28c2d8 (2026-12-08) | 10 files, +560/−12, 5 tests (d28c2d8) | b88a14f (2026-12-15); U:ssh_options 9bc0fe7 (2026-12-18) | "so a project's config.env cannot loosen this" (d28c2d8); "create sat silent though the VM was ready" (b88a14f); the owner: "Make the state off, refused the default, and say how to enable when refused" (`design/requirements.md:211-212`) |
| J push, fetch, cp | push and fetch 1b229a0 (2026-11-02); `cp` 4b2b2e2 (2026-12-08) | 6 files, +1514/−2, 2 tests (4b2b2e2) | push ab04b59 (2026-12-15); U:cp 9bc0fe7 (2026-12-18) | "devvm cp follows docker cp's six rules" (4b2b2e2); the owner: "follow docker here, as far as practical / applicable" (`design/requirements.md:143-144`); `push --force`: "After an amend or rebase on the host, `push` could not update the VM's branch" (ab04b59) |
| K Test runs | 5baa2a1 (2026-11-03) | 13 files, +740/−15, 9 tests | U:test_command a69c447 (2026-12-08); e5b80b7 (2026-12-15, "ls and test details") | "resets the VM, pushes the branch to an unshared VM, and runs DEVVM_TEST_COMMAND … it exits with the tests' status" (5baa2a1) |
| L Project configuration | 8d96122 (2026-11-02) | 5 files, +331/−289, 0 tests | 05370d4 (2026-12-15, project commands withheld) | "devvm/ no longer contains anything specific to this repository, so that it can be used for other projects" (8d96122) |
| M Machines from a remote | ea69005 (2026-12-08) | 6 files, +1566/−41, 2 tests | 05370d4 (2026-12-15, backend and GPU recorded); U:from_remote 9bc0fe7 (2026-12-18) | "clones the remote's .devvm/ definition, shows it and asks whether you trust it before anything is made. Refs uellue-bot/devvm#3" (ea69005) |
| N Agent machines | 433fce8 (2026-12-08); enrolment options 2e7ae06; `add-work` 203cc68 (2026-12-08) | 12 files, +2939/−124, 8 tests; 6 files, +437/−2, 2 tests (203cc68) | U:enrolment b88a14f (2026-12-15); U:agent_machine 9bc0fe7 (2026-12-18) | "An agent machine has no shared folder, no forwarded agent and no personal git identity" (433fce8); "Refs uellue-bot/devvm#7" (2e7ae06, 203cc68); add-work: the principal, "Command to add another upstream and fork to a VM since that happens quite often" (`design/requirements.md:164-165`) |
| O setup-dev (ordinary) | 1b229a0 (2026-11-02); token be74a09 (2026-11-03); parts 56b75ed (2026-12-15) | 4 files, +60/−3, 0 tests (be74a09); 9 files, +570/−70, 3 tests (56b75ed) | 4d217cf (2026-12-15) | "Re-created VMs then need no login" (be74a09); "logging in to claude over and over again was annoying" (`design/requirements.md:105`); "A user who wanted only the git identity had no way to ask for it" (56b75ed) |
| P Containers | 05370d4 (2026-12-15), pull request modama-rdm/devvm#30 | 20 files, +3398/−144, 11 tests | f0a4ef0 (2026-12-15); U:containers 9bc0fe7 (2026-12-18) | The principal: "A switch specified in `create` for werkstatt and devvm, and after that it works the same" (`design/requirements.md:170-171`); the commit body describes, gives no further reason |
| Q Prerequisites and messages | 00393ca (2026-11-03); first-user hints 2649ab5 (2026-11-07) | 8 files, +346/−61, 5 tests; 7 files, +142/−25, 3 tests | 9bc0fe7 (2026-12-18, `setfacl`) | "a developer who skims the README and then follows only what devvm prints … fixes the rough spots it found" (2649ab5); "The hints for missing prerequisites come in the order they are needed" (0e260b3) |
| R devvm's own development | tests 5baa2a1 (2026-11-03); CI e71de32 (2026-11-03); checks 81cb6a7 (2026-12-09); own VM 9671719 (2026-11-03) | 1 file, +58 (e71de32); 13 files, +700/−25, 7 tests (81cb6a7); 2 files, +58 (9671719) | workflow 428b81b (2026-12-18) | "Checked locally with act" (e71de32); "tests/run.sh (lint and unit) took 118 s" (81cb6a7); "provision.sh makes it a devvm host" (9671719); the owner: "Apply the same work and pattern to the checks there, like we did for werkstatt" (`design/requirements.md:331-332`) |

Issue modama-rdm/devvm#8 (the principal's, read with `werkstatt-read`, text id
I_kwDOVhIhRM8AAAABcMiHBQ, created 2026-11-03, not edited): `git status` failed in VMs
for worktree checkouts with submodules; the reason of I68 and commit 26407fc (3 files,
+69/−10, 1 test). Pull request modama-rdm/devvm#30 (read with `werkstatt-read`, its text
id PR_kwDOVhIhRM8AAAABXCgYlg marked as data, an agent's draft): the reason of area P is
described there as the user-facing change list, not as a need; it refers to
uellue-bot/devvm#29 and uellue-bot/werkstatt#108, which were not read (another tracker).
