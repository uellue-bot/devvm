# Inventory of what devvm offers (step 2 of the benefits argumentation for README.md)

Written by an agent on 2026-12-18 in the worktree of branch `why-a` (equal to `upstream/main`
of modama-rdm/devvm at f9c3479). Not reviewed by a person. Each row's source is a file and
line of that commit, unless it says otherwise.

## Sources read

**Code read in full, line by line:**

- `devvm` lines 1-2255 (start-up, settings, setup, init, naming, marks, backends, image,
  usage text, size questions, SSH guard, mounts plan) and 4170-6595 (container create,
  create, wait, snapshots, unpushed work, reset, status, destroy, start, save, stop, use,
  ls, prune, push, fetch, cp, test, setup-dev on both kinds of machine, dispatch).
- `guest/setup-dev.sh`, `container/Containerfile`, `container/devvm-start`,
  `cloud-init/user-data.tmpl`, `cloud-init/meta-data.tmpl`, `install.sh`, `defaults.env`,
  `images`, `.devvm/config.env`, `.devvm/provision.sh`, `.githooks/pre-push`,
  `.github/workflows/tests.yml`.

**Code read in part:**

- `devvm` lines 2255-4170: the comments, the messages and the function heads only
  (shares served as the user, the snapshot repair, AppArmor, guest setup script,
  user-data, next steps, network, `create --from`, trust, `add-work`, the mark, locks,
  container helpers); in full only `own_virtiofsd` (2255-2274), `next_steps` (3170-3213)
  and `container_gpu_args` (4108-4134). To find variants in the part not read, I searched
  the whole file for every `DEVVM_*` name, `host_family`, `getenforce`, the AppArmor
  feature path, `qemu:///system`, the image family and the container tool checks; each
  hit is in the rows below.
- `tools/image-entry` and `tools/check_private_data.py`: their header comments.
- `tests/run.sh` lines 1-60, `tests/lib.sh` (searched for skip).
- Tests: the name of every test function in `tests/unit/*.sh` and `tests/e2e/*.sh`; their
  bodies only where searched (which image and which `setup-dev` steps the e2e tests use).
- Not read: `cloud-init/docker-ce-rhel.asc` (a key), `tests/pty_drive.py`,
  `tests/check_private_data_test.py`, `tests/lint.sh`.

**Behaviour taken from a text, not from code:** rows in state D (below) only.
`design/requirements.md` read in full; `design/spec.md` its headings and its "Open
questions" only; `README.md` read in full, as a list of what to verify.

**Run:**

- `./devvm --help` (in the worktree and from `/tmp`, outside a git repository: usage on
  stdout, exit 0), `./devvm --version` ("a candidate: not on stable of origin"),
  `./devvm images`, `./devvm images rocky:9`, `./devvm images docker.io/library/debian:13`.
- `tests/run.sh unit`: 661 passed, 0 failed, 0 skipped, 43 s. Here the user is in the
  group libvirt; CI's lint-unit runner is not, and its unit-hosts jobs run as a plain user
  in containers of five host images.

**Not run:** `tests/run.sh e2e`, `lint`, `private`; any command that makes, starts or
changes a machine; `ls` and `status`.

**History:** all 121 commits (2026-10-27 to 2026-12-17): subjects, sizes, authors and
`Co-Authored-By` trailers; the message bodies of the commits that introduced each item;
`git log -L` of the functions of each area for its last change. No issue or pull request
was read: the commit messages are the record.

**Legend.**
State: **B** built on the default branch; **S** specified but not built; **P** only a
proposal; **D** documented, not verified (only a text backs it).
Scope: "all" only where the code has no branch for it, or a test shows it for each
variant; otherwise the variants it holds for. "VM" is the libvirt backend, "container"
Podman or Docker. Sources: `devvm:N` is a line of the script, `R` = `README.md`,
`req` = `design/requirements.md`.

## A. Installation and updates

| Id | Item | What it does for its user | State | Scope | Source |
|---|---|---|---|---|---|
| A1 | `install.sh` | Puts the `devvm` command on your PATH from a git clone, without root; running it again updates. | B | all | install.sh:1-48; tests/unit/install.sh |
| A2 | Fixed version | A clone checked out at a tag or commit is installed and left as it is, not pulled. | B | all | install.sh:25-29; devvm:783-791 |
| A3 | Install hints | Says when the folder is not on PATH, when `virt-install` is missing, and that `devvm setup` comes next. | B | all | install.sh:41-48 |
| A4 | `devvm update` | Pulls the newest devvm into its clone. | B | all | devvm:783-791 |
| A5 | `devvm version` | Prints the installed version. | B | all | devvm:792-795 |
| A6 | `devvm --version` | Says which commit runs, its date, and whether it is a release or a candidate, without the network. | B | all | devvm:796-818; test_version_* |
| A7 | No root for daily use | Membership in the group libvirt is enough; under `sudo`, files, downloads and SSH still belong to you. | B | sudo: all; the group: VMs | devvm:15-42 |

## B. Site setup and settings

| Id | Item | What it does for its user | State | Scope | Source |
|---|---|---|---|---|---|
| B1 | `devvm setup` | Asks once for the folder of images and disks, the SSH key that may log in, whether machines are agent machines by default, and the agent account's login; writes the site settings at the end. | B | all | devvm:441-591 |
| B2 | Setup run again | Offers what is there, keeps every line it does not ask about, says which lines changed. | B | all | devvm:614-656 |
| B3 | Plain stops of setup | Says that setup did not complete, why, that nothing was written and what to do; with no key, names `ssh-keygen`. | B | all | devvm:432-439, 488-498 |
| B4 | Pool checks at setup | Checks that you can write the folder and that QEMU's user can reach it, names the first folder that blocks it; on SELinux enforcing, prints the label commands. | B | reach: VMs; label: SELinux enforcing (Rocky) | devvm:76-110, 541-561 |
| B5 | Setup without libvirt | On a host with only Podman or Docker, setup goes on and offers a pool in your home. | B | hosts with a container tool, no libvirt | devvm:453-468 |
| B6 | Setup ends with the next step | Ends with "run `devvm create`" (with `--backend` where only containers work), or "Then," after a step it named first. | B | all | devvm:569-590 |
| B7 | Answers from standard input | Setup runs without a terminal, the answers piped in; an empty answer takes the offer. | B | all | devvm:418-430 |
| B8 | Layered settings | Defaults < site < project < environment, the same variable names everywhere. | B | all | devvm:4-8, 857-1007; test_precedence_defaults_site_project_env |
| B9 | Site size limits | The site caps cores, memory and disk per machine; a project cannot raise the cap. | B | all (disk: VMs) | devvm:999-1006, 1630-1647 |
| B10 | Lines of the site alone | Agent forwarding, the agent default, the agent account and the enrolment count only from your site file, not from a project or the environment. | B | all | devvm:1014-1056; tests/unit/ssh_options.sh |
| B11 | Leave a container tool out | `DEVVM_CONTAINER_TOOLS` names the tools devvm asks, so a tool you cannot reach does not block `create`. | B | hosts with Podman or Docker | devvm:885-908; defaults.env:35-40 |
| B12 | `devvm init` | Writes a starting project settings file. | B | all | devvm:701-725 |
| B13 | Prerequisite hints | Names what is missing in the order to fix it: the install line of your host's family, then the group, then setup. | B | Debian; Ubuntu (22.04 without virtiofsd); Rocky; other hosts get Debian's line | devvm:63-75, 111-166 |
| B14 | libvirt not running | Names the command that starts it, per host family. | B | Debian, Ubuntu; Rocky | devvm:130-145 |
| B15 | Old setting names | A setting of an earlier version that is no longer read stops `create`, so a guest does not change unnoticed. | B | VMs | devvm:4379-4401 (head read); R:159-161 |
| B16 | `DEVVM_NEXT_HINTS=0` | Leaves out the "Next:" lines, for a tool that runs the next step itself. | B | `create --agent`, `add-work`, `setup` | defaults.env:97-102; devvm:589, 3179, 3784 |

## C. Creating a machine and its guest

| Id | Item | What it does for its user | State | Scope | Source |
|---|---|---|---|---|---|
| C1 | `devvm create` | Downloads and checks the base image, makes and boots the VM, waits for its packages and the project's provisioning, takes snapshot "clean", prints the next steps. | B | VM (container: C/M rows) | devvm:4408-4673 |
| C2 | `create --no-wait` | Returns once the machine boots; `wait` and `snapshot` finish it. | B | all | devvm:4631-4634, 4314-4317 |
| C3 | Size asked at create | Shows cores, memory and disk with where each value comes from; at a terminal each can be changed and Enter confirms; without one they are taken and said. | B | VM: 3 values; container: cores, memory | devvm:1649-1716, 4215-4216 |
| C4 | Guest by short name | `--image` or `DEVVM_IMAGE` picks the guest from six names, each pinned to a dated build and its checksum. | B | debian:13, ubuntu:22.04, ubuntu:24.04, ubuntu:26.04, rocky:9, rocky:10 | images:17-23; devvm:1199-1299 |
| C5 | Guest by URL | Any cloud image by URL with its checksum and family; a login comes from `~/.netrc`, a password in the URL is refused. | B | VM | devvm:1233-1260 |
| C6 | Checked downloads | A download whose checksum differs is not used; images are stored by checksum and shared; https only; a second create waits for the first one's download. | B | VM | devvm:1300-1336 |
| C7 | `devvm images [SPEC]` | Lists the short names, or checks a SPEC and says what it names, without downloading. | B | checks VM SPECs only (an OCI reference is answered "needs --backend") | devvm:1390-1400; run |
| C8 | End of support enforced | Each short name carries the end of its standard support; a unit test fails once it has passed, so the table is kept current. | B | the table | images:9-10; test_every_entry_is_complete_and_supported (body not read) |
| C9 | Packages per family | `DEVVM_PACKAGES` names the guest's packages; `@docker` becomes the family's Docker; on Rocky, Docker CE from Docker's repository with a key shipped in devvm. | B | Debian, Ubuntu, Rocky guests | devvm:1352-1362, 1205-1211; defaults.env:62-67 |
| C10 | Rocky restart | A Rocky guest that installed updates needing a restart is restarted once before "clean". | B | Rocky (el) guests | devvm:1367-1389 |
| C11 | Unknown OS id | Where the host's virt-install does not know the guest, it is told a generic id and says so. | B | VM | devvm:1401-1412 |
| C12 | Disk too small | A disk smaller than the guest's image is refused before the VM is made. | B | VM | devvm:1337-1351 |
| C13 | Pool checked early | A pool QEMU cannot reach or you cannot write stops `create` before the download and before its first write, with what to do. | B | reach: VMs on `qemu:///system`; write: all | devvm:4494-4499, create_lock (head read) |
| C14 | Network started | An inactive libvirt network is started first; a host on the network's own subnet is told to change it. | B | VM: create, start, reset | devvm:3224-3245 (part) |
| C15 | Parallel creates | Creates of several machines run at once; their virt-install steps take turns, one create per name. | B | VM | devvm:3834-3875 (heads) |
| C16 | Failed create cleans up | A failed create leaves no disk and can be repeated. | B | all | devvm:4560-4573; test_failed_create_leaves_no_disk_and_can_be_repeated |
| C17 | Provisioning errors | A failed package install or provisioning script makes `create` fail with the end of the log. | B | all | devvm:4726-4743 |
| C18 | The VM user | Has your uid and gid, passwordless sudo, Docker without sudo; admin group per family. | B | all | cloud-init/user-data.tmpl; devvm:1107-1113, 1363-1366 |
| C19 | `devvm prune` | Deletes base images that no disk and no setting uses and that are older than 7 days, and devvm's unused container images, each with its reason. | B | all | devvm:5550-5590; R:157-159 |
| C20 | "clean" missing on old QEMU | Where QEMU cannot snapshot a running VM with a share, the VM is ready without "clean" and `create` says so. | B | hosts with Ubuntu 24.04's QEMU and virtiofsd | devvm:4886-4907 |

## D. Names and addressing

| Id | Item | What it does for its user | State | Scope | Source |
|---|---|---|---|---|---|
| D1 | One machine per branch | Without a name given, the machine is named after the project and the branch, so every worktree gets its own. | B | all | devvm:1069-1106; tests/unit/settings.sh |
| D2 | `-n VM` | Any command acts on another machine by name, also from the environment. | B | all | devvm:736-745, 1076-1088 |
| D3 | `devvm use` | Keeps a machine for a checkout across branches; per worktree, never committed; `--clear` returns to the branch's. | B | all | devvm:931-939, 5416-5451 |
| D4 | `devvm ls` | Lists every machine on the host, of every backend, with state, address, disk used and snapshots; marks this checkout's; names a backend it could not ask. | B | all | devvm:5453-5548 |
| D5 | "No VM" | Says that the machine does not exist, by where its name came from, and how to reach a listed one. | B | all | devvm:1609-1627 |
| D6 | Hints keep `-n` | Hints spell `-n NAME` where you gave it. | B | all | devvm:3215-3222 |
| D7 | No branch | On a detached HEAD or outside a repository, only help, `ls`, `use` and `images` work without `-n`. | B | all | devvm:1089-1106 |
| D8 | Similar branch names | Branch names that differ only in punctuation get the same machine name; not detected. | D | all | req:390-391 |

## E. Lifecycle, snapshots and reset

| Id | Item | What it does for its user | State | Scope | Source |
|---|---|---|---|---|---|
| E1 | `devvm start` | Boots a stopped machine, restores a saved one, resumes a paused one, waits for SSH, sets the clock after a restore. | B | VM; container: start, unpause | devvm:5272-5350 |
| E2 | `devvm stop` | Shuts down and waits until off. | B | all | devvm:5372-5414 |
| E3 | `devvm save` | Writes the VM's state to disk: frees memory and CPUs, survives a host reboot; `start` restores it. | B | VM | devvm:5352-5370 |
| E4 | `devvm wait` | Waits for SSH and provisioning, says what it waits for and how long it took. | B | all | devvm:4715-4745 |
| E5 | `devvm status [-v]` | Shows state, address, size, workspace, shared folders, snapshots, kind, the stored definition and enrolment. | B | all | devvm:5124-5235 |
| E6 | Snapshots | `snapshot NAME`, `-u` to update, `-l` to list with times, `-d` to delete; option-like names refused. | B | VM | devvm:4759-4857 |
| E7 | Live snapshot refused | Where QEMU cannot snapshot a running VM with a share, `snapshot` refuses and names the three commands. | B | hosts with Ubuntu 24.04's QEMU and virtiofsd | devvm:4859-4884 |
| E8 | `devvm reset` | Reverts to a snapshot ("clean" by default). | B | VM | devvm:5035-5114 |
| E9 | Unpushed work before reset | Lists changed files, commits on no remote, a detached HEAD's commits, stashes and branches not fetched to the host, in the repositories of the VM's home, then asks; bounded in time, size and lines. | B | VM | devvm:4909-5033 |
| E10 | Reset repairs | Discards a saved state first, starts the network, boots and waits after a snapshot taken while off, sets the clock after a live one. | B | VM | devvm:5065-5122 |
| E11 | `devvm destroy` | Asks, then removes the machine, its disk and snapshots; keeps the base image and the host key. | B | all (host key: not of agent machines) | devvm:5237-5270, container_destroy |
| E12 | Questions without a terminal | Fail and name the option that skips them. | B | all | devvm:390-400 |
| E13 | Defaults of questions | A question that confirms what you started defaults to yes; one that guards data or the host defaults to no. | B | all | req:194-200; devvm:398, 501, 1702 |

## F. Shared folders and mounts

| Id | Item | What it does for its user | State | Scope | Source |
|---|---|---|---|---|---|
| F1 | Shared checkout | The checkout is shared read-write at `/workspaces/<folder>`; files keep their owner; commits in the machine are commits on the host. | B | all, unless `DEVVM_SHARE_WORKSPACE=0` or agent machine | devvm:1989-2006; defaults.env:73-80 |
| F2 | Linked worktrees | git works in the machine for a linked worktree and its submodules. | B | all | devvm:1996-2005, 3050-3070 (heads); tests/unit/mounts.sh |
| F3 | Further mounts | Host folders (writable or read-only) and folders on the machine's disk, in devcontainer syntax, with its variables. | B | all (containers: named volumes) | devvm:1966-2074 |
| F4 | What is shared, said first | Before it makes anything, `create` lists each shared folder, writable or read-only, or says it shares none. | B | all | devvm:2076-2092 |
| F5 | Missing shared folder | `create` refuses with where it is set; `start`, `reset`, `test` refuse; `status` flags it. | B | all | devvm:2121-2147, 2057-2062 |
| F6 | Shares served as you | One file server per shared folder runs as you, so root in the VM cannot leave root-owned or setuid-root files or device nodes on the host. | B | VM on `qemu:///system`, devvm not run as root, a virtiofsd with id mapping and migration options (1.13+) | devvm:2229-2266, share_start (head) |
| F7 | Read-only is the host's | A read-only share stays read-only against root in the VM, also after a remount. | B | VM | devvm:4531-4536; req:305-307 (e2e, not run) |
| F8 | Warning where root is root | Where libvirt serves shares as root (older virtiofsd, devvm as root, a VM made earlier), `create`, `start` and `reset` warn about writable folders. | B | VM on `qemu:///system` | devvm:2206-2227, warn_shares (head) |
| F9 | Older VMs switched | A VM made before is switched to shares served as you at its next start while off, its snapshots with it; resumable. | B | VM | devvm:2622-2904 (comments) |
| F10 | Pool must be yours | For shares served as you, the pool must be yours, local, and writable by no one else; otherwise refused with the fix. | B | as F6 | devvm:2297-2347 (comments) |
| F11 | AppArmor rule | Where AppArmor mediates unix sockets, stops once and prints the two commands that add one rule; a setting skips the check. | B | hosts with AppArmor's af_unix mediation (Ubuntu 26.04) | devvm:2331-2405 (comments); defaults.env:24-27 |
| F12 | Starts only through devvm | A VM with shares does not come up when libvirt starts it alone. | B | as F6 | devvm:2234-2236; req:380-383 |
| F13 | Socket path length | A VM name or pool path too long for a socket is refused with what to shorten. | B | as F6 | share_socket_check (head) |
| F14 | No ACLs in shares | The share supports no POSIX ACLs or `chattr`; volumes do. | D | all | R:275-276; req:375 |
| F15 | Fixed mounts | Mounts are set when the machine is made; to change them, make it anew. | B | all | defaults.env:82-91; devvm:2144-2145 |
| F16 | Start in the workspace | A login and `devvm ssh CMD` start in the workspace; other commands stay home. | B | all families (incl. Rocky's /etc/bashrc) | devvm:1787-1809 |

## G. Moving commits and files

| Id | Item | What it does for its user | State | Scope | Source |
|---|---|---|---|---|---|
| G1 | Unshared machine | `DEVVM_SHARE_WORKSPACE=0` shares no folder; commits move by push and fetch. | B | all | defaults.env:73-80 |
| G2 | `devvm push [--force] [REF]` | Pushes a host branch into the machine's checkout; the first push makes the checkout with its submodules; `--force` after an amend. | B | unshared machines from a checkout | devvm:5614-5656 |
| G3 | Rejected push | Names `fetch` and `push --force`. | B | as G2 | devvm:5645-5651 |
| G4 | `devvm fetch` | Fetches the machine's branches into the host as `<machine>/*`. | B | as G2 | devvm:5658-5671 |
| G5 | Keys stay on the host | Commits travel through the host, so the machine never holds credentials for upstream. | B | as G2 | devvm:1916-1932 |
| G6 | `devvm cp` | Copies one file or folder into or out of a machine with docker cp's rules. | B | all; the machine must run | devvm:5673-6058 |
| G7 | Careful copy out | Unpacks into a new folder as you, checks it (no FIFO or device, nothing unreadable, no clash, no link in the destination, no relative link leading out, no setuid), then merges. | B | all | devvm:5814-5986 |
| G8 | What cp refuses | Options, two machines, `~` and wildcards in the machine are refused with why. | B | all | devvm:6013-6039 |

## H. SSH and protection of the host

| Id | Item | What it does for its user | State | Scope | Source |
|---|---|---|---|---|---|
| H1 | Verified host key | The machine's host key is made on the host before the first connection and checked every time; a machine made again under a name keeps it. | B | all (agent machines get a new one) | devvm:1413-1421, 4577-4584 |
| H2 | No forwarding | Every connection switches off agent and X11 forwarding and local commands, checked against your ssh configuration before it connects. | B | all | devvm:1417-1421, 1828-1889 |
| H3 | `ssh -A` on request | Refused unless your site file allows it, then with a warning; never into an agent machine; the refusal says the alternative. | B | all | devvm:1864-1882 |
| H4 | No shared connections | Your ssh connection sharing is not used, so another session cannot hold up a command. | B | all | devvm:1422-1426 |
| H5 | The key beside the public one | devvm uses the private key next to the public key you named. | B | all | devvm:1427-1434 |
| H6 | `devvm ssh [CMD]`, `devvm ip` | Log in or run a command; ssh options such as `-L` pass through; print the address. | B | all (container address forms differ) | devvm:1790-1801; usage |
| H7 | Text from the machine | What the machine prints back is shown as printable ASCII only. | B | all | devvm:377-383 |
| H8 | Key with a passphrase | `wait` asks once; `start` says that ssh will ask. | B | all | devvm:4675-4745, 5340-5350 |
| H9 | No credentials in the machine | Nothing of your credentials goes in, except a Claude token you opt into. | B | all | cloud-init/user-data.tmpl:2-5 |
| H10 | Limits of the guard | Port and socket forwards, GSSAPI delegation and your own ssh are not guarded. | D | all | R:482-493 |

## I. Test runs

| Id | Item | What it does for its user | State | Scope | Source |
|---|---|---|---|---|---|
| I1 | `devvm test [ARGS]` | Resets to "clean" (asking if work would be lost), pushes the branch to an unshared VM, runs the project's test command with the arguments in a login shell, exits with its status. | B | VM from a checkout | devvm:6060-6117 |
| I2 | Test options | `--no-reset`, `--snapshot SNAP`, `-y`, `--`. | B | as I1 | devvm:6073-6082 |
| I3 | Project's own test | A project's own `test` command keeps precedence. | B | all | devvm:6068-6072 |
| I4 | Only without reset | Containers and machines from a remote run tests only with `--no-reset`, told so. | B | containers; `create --from` | devvm:6083-6092 |
| I5 | No push on `--no-reset` | Lean accepted by the owner: skip the push with `--no-reset`. Not built: the code pushes. | P | unshared VM | spec.md "Open questions" 1 |

## J. Development setup in an ordinary machine (`setup-dev`)

| Id | Item | What it does for its user | State | Scope | Source |
|---|---|---|---|---|---|
| J1 | `devvm setup-dev` | Copies your git name and e-mail, installs Claude Code, the kaizen plugin, Matt Pocock's skills, OpenSpec with Node.js 22 LTS (checksum verified, telemetry off), and tools for terminal screenshots. | B | Debian, Ubuntu, Rocky guests (Rocky 10: no Xvfb, xdotool, said); Node: amd64 | guest/setup-dev.sh; devvm:6471-6537 |
| J2 | Choose the parts | `--parts` or `DEVVM_SETUP_DEV_PARTS` picks among six parts; a plugin brings Claude Code; says the set before installing. | B | ordinary machines | devvm:6353-6469; tests/unit/setup_dev_parts.sh |
| J3 | Claude token | An opt-in token file is sent on standard input, stored readable by the user only and exported in shells, so new machines need no login; warns when the file is readable by others. | B | ordinary machines | devvm:6516-6535; guest/setup-dev.sh:31-47 |
| J4 | PATH in every shell | `~/.local/bin` and `~/bin` go on the PATH from `.bashrc`. | B | ordinary machines | guest/setup-dev.sh:49-61 |
| J5 | Run again | Skips what is installed. | B | ordinary machines | guest/setup-dev.sh:108-111, 114-125, 129 |
| J6 | Keep it across resets | Suggests `snapshot dev`, then `reset dev`. | B | VM | devvm:6538-6550 |

## K. A machine from a Git remote (`create --from`)

| Id | Item | What it does for its user | State | Scope | Source |
|---|---|---|---|---|---|
| K1 | `-n VM create --from REMOTE` | Makes a machine from a remote without a checkout here; it clones its work repository itself, without credentials (`--commit`, `--work`, `--branch`). | B | all backends | devvm:3459-3662 (heads, messages) |
| K2 | Trust question | Shows the remote, its owner, the commit and the definition's files, asks once per content; a changed one shows the difference; `-y` never answers; or trust unread with an option. | B | all | devvm:3459-3662 (messages); tests/unit/from_remote.sh |
| K3 | Definition checked first | Links, submodules, NUL bytes, invalid text, too many or too large files stop it before the question; written files are checked by id. | B | all | devvm:3357-3400, 3676-3695 (messages) |
| K4 | Remote forms | Only https, ssh, `USER@HOST:PATH` and absolute paths in plain characters; a local path as work repository is refused. | B | all | devvm:3283-3299 (messages) |
| K5 | Owner named | Says whose the remote is, and flags the agent account's repository. | B | all | devvm:3305-3340 (messages) |
| K6 | Stored definition | Kept in the pool for the machine; later commands read only it; `destroy` removes it. | B | all | devvm:941-955, 5267-5268 |
| K7 | Clone failed | The machine is ready without a checkout and prints the clone command. | B | all | devvm:4661-4671 |

## L. Agent machines

| Id | Item | What it does for its user | State | Scope | Source |
|---|---|---|---|---|---|
| L1 | `create --agent --from` | A machine for a coding agent that shares no folder and gets no forwarded agent, git identity or shared token, marked for its life. | B | VM (mark in libvirt) and container (label) | devvm:177-222, 336-346, 4431-4450 |
| L2 | Agent by default | A site line makes `--agent` the default; `--no-agent` makes an ordinary VM; `create` from a checkout then names it. | B | all | devvm:4439-4449; setup |
| L3 | The mark fails closed | A mark that cannot be written leaves no VM, also when interrupted; one that cannot be read stops the command. | B | VM | devvm:191-222, create_cleanup (head) |
| L4 | No checkout's files | An agent machine never reads the current folder's project files. | B | all | devvm:983-995, 1147-1160 |
| L5 | New host key | `destroy` removes its host key; a new machine of the name gets a new one. | B | all | devvm:5260-5266, 4574-4580 |
| L6 | Site enrolment | `setup-dev` fetches the site's enrolment at a full commit id, unpacks it root-owned in the machine and runs it with a fixed set of arguments; bounded time and output, printable ASCII, its exit status. | B | agent machines | devvm:6119-6351 |
| L7 | Enrolment by options | `--enrol-*` win over the site lines, are kept per machine and shown by `status`. | B | agent machines | devvm:6134-6154, 6237-6243, 5185-5194 |
| L8 | Token per machine | `--claude-token-file` sends a token on standard input; a file others can read is refused; the shared token is not used. | B | agent machines | devvm:6127-6132, 6176-6183 |
| L9 | Passphrase once | At a terminal the key's passphrase is asked once for the whole run; without one, load the key first. | B | agent machines | devvm:6200-6220, 6292-6322 |
| L10 | `add-work REMOTE` | Clones more work repositories into an agent machine, refuses a name it holds, records failed clones, passes each to the enrolment. | B | agent machines made with `--from` | devvm:3704-3790 (messages); tests/unit/add_work.sh |
| L11 | Unmarked agent machine | A machine made as agent without its mark is used only for `status` and `destroy`. | B | VM | devvm:1166-1181 |

## M. Machines in containers

| Id | Item | What it does for its user | State | Scope | Source |
|---|---|---|---|---|---|
| M1 | `create --backend podman\|docker` | Makes the machine a container; later commands find the backend themselves and work as for a VM. | B | Podman, Docker | devvm:224-375, 4454-4466, 4170-4320 |
| M2 | One name space | A name is unique across libvirt, Podman and Docker; a name held twice stops devvm. | B | all | devvm:307-365, create_name_free (head) |
| M3 | Only devvm's containers | devvm acts only on containers it made. | B | containers | devvm:224-248 |
| M4 | Image per guest | Builds the machine's image once on the distribution's own image or an OCI reference of Debian, Ubuntu or Rocky. | B | the six short names; OCI references | container/Containerfile; devvm:4033-4099 (heads) |
| M5 | No systemd | A small init runs provisioning and then sshd; a machine stopped while provisioning picks up where it can and says so. | B | containers | container/devvm-start |
| M6 | Network | Podman: sshd on 127.0.0.1 only. Docker: a network of its own, nothing published, no traffic between containers; warns when the host's FORWARD policy is not DROP. | B | Podman; Docker | devvm:4235-4244, 4287-4293, 4159-4169 (head) |
| M7 | Root is not root of the host | Rootless Podman maps root away; where Docker or rootful Podman cannot, a writable shared folder is refused; older machines get a warning and `status` says "Unsafe". | B | Podman rootless; Docker (unless rootless or userns-remap); Podman as root | devvm:2149-2205, 4200-4206 |
| M8 | No Docker inside | Docker packages are left out and said. | B | containers | devvm:4220-4230 |
| M9 | Refusals with advice | Snapshots, reset, save and test with a reset are refused with what to do instead. | B | containers | devvm:1599-1607, 4794, 5037, 5358, 6085 |
| M10 | `--gpu` | Gives a container all of the host's NVIDIA GPUs, after checking the toolkit's setup and naming the missing step; refused for VMs. | B (no e2e test) | containers; also agent machines | devvm:4108-4134, 4403-4406 |
| M11 | Silent tool | A tool installed but not answering is left out for the run and named; `create` then refuses and says how to fix or leave it out. | B | Podman, Docker | devvm:249-306, 3948-3962 (heads) |
| M12 | Without libvirt | A host with only Podman or Docker works; commands that need libvirt say what is missing. | B | hosts without libvirt | devvm:828-855 |
| M13 | Volumes | Volumes become the tool's named volumes, removed by `destroy`. | B | containers | devvm:4256-4260 |
| M14 | Size | Cores and memory; no disk size. | B | containers | devvm:4215-4218 |

## N. Project configuration

| Id | Item | What it does for its user | State | Scope | Source |
|---|---|---|---|---|---|
| N1 | `.devvm/config.env` | Project settings committed with the project. | B | all | devvm:996-1007 |
| N2 | `.devvm/provision.sh` | Runs once in a new machine as its user, after the packages. | B | all | devvm:user_data_extra (messages) |
| N3 | `.devvm/commands.sh` | Project commands as `devvm <name>`, listed in the help, with devvm's helpers. | B | all | devvm:1436-1460, 6581-6588 |
| N4 | Trust model | A checkout's `.devvm/` is code that runs unasked, like a Makefile. | B | checkouts | R:1163-1164; req:267-275 |
| N5 | devvm in its own VM | devvm's own project files make its VM a devvm host with nested VMs. | B | devvm's repository | .devvm/config.env; .devvm/provision.sh |

## O. Messages and conventions

| Id | Item | What it does for its user | State | Scope | Source |
|---|---|---|---|---|---|
| O1 | Help | On stdout with exit 0, also outside a repository; lists the project's commands. | B | all | devvm:828-830, 1462-1571; run |
| O2 | Arguments checked | A command refuses arguments it does not take. | B | all | devvm:402-407 |
| O3 | Error last | An unknown command's error comes after the usage text. | B | all | devvm:6589-6593 |
| O4 | devvm's own words | One message instead of libvirt's raw errors where devvm knows the cause. | B | all (many places) | e.g. devvm:1578-1627, 3227-3245 |
| O5 | Next steps | `install.sh`, `setup` and `create` each end with what to run next, by use. | B | all | install.sh:48; devvm:569-590, 3170-3213 |

## P. Habits of the project a reader may weigh

| Id | Item | What it does for its user | State | Scope | Source |
|---|---|---|---|---|---|
| P1 | Unit tests | 661 tests without machines, in parallel. | B | run here: 661 passed, 0 skipped | tests/run.sh; tests/unit/ |
| P2 | End-to-end tests | Real VMs, containers and shares, with a key that needs a passphrase typed at a pseudo terminal. | B (not run) | CI: guests debian:13, ubuntu:24.04, rocky:9 on an Ubuntu 26.04 host; containers on debian:13 | tests/e2e/; .github/workflows/tests.yml |
| P3 | CI | On pull requests: lint and unit; unit on five host images; e2e on a KVM runner. | B | debian:13, ubuntu:22.04, ubuntu:26.04, rockylinux 9, 10 | .github/workflows/tests.yml |
| P4 | Private-data check | Before a push: no tokens, keys, private addresses or denylisted text in what it publishes, then the tests. | B | devvm's repository | .githooks/pre-push; tools/check_private_data.py |
| P5 | `tools/image-entry` | Prints a new line of the image table from the distribution's checksums. | B | Debian, Ubuntu, Rocky | tools/image-entry |
| P6 | Sourced design records | Requirements and specification, each item with its source. | B | devvm's repository | design/ |

## Variants found in the code, per axis

- **Backend:** libvirt (default), podman, docker; `--backend`, `DEVVM_BACKEND`
  (devvm:3894-3907).
- **Kind of machine:** ordinary or agent (`--agent`, `--no-agent`, `DEVVM_AGENT_DEFAULT`);
  origin: a checkout or a remote (`--from`).
- **Workspace:** shared (`DEVVM_SHARE_WORKSPACE=1`), unshared (`0`), from a remote.
- **Guest:** six short names; a URL; an OCI reference (containers); families debian,
  ubuntu, el (devvm:1212-1299, 1354-1366).
- **Host family:** Debian, Ubuntu (22.04 its own install line), Rocky/el, other
  (devvm:48-79); SELinux enforcing (devvm:104-110); AppArmor af_unix mediation
  (devvm:2331-2405).
- **libvirt URI:** `qemu:///system` (pool reach check, shares served as you, warnings)
  or another, such as `qemu:///session` (devvm:2220, 2259, 4496).
- **Who runs devvm:** a user in the group libvirt, `sudo`, root (devvm:15-42,
  2259, 2168-2171).
- **virtiofsd:** none (no shares), one with id mapping and migration options, an older one
  (devvm:2255-2274).
- **Container tool state:** not installed, installed and answering, installed and silent,
  left out (`DEVVM_CONTAINER_TOOLS`); Docker rootless or userns-remap; Podman rootless or
  rootful; NVIDIA runtime or CDI (devvm:4108-4134).
- **setup-dev parts:** git, screenshots, claude, kaizen, mattpocock, openspec; `default`,
  `all`.
- **Mounts:** bind writable, bind read-only, volume.
- **Settings layers:** defaults, site, project, environment; site-only lines.
- **Terminal or not:** every question; setup answers on stdin.
- **SSH key:** in ssh-agent, with a passphrase, beside the public key or in `~/.ssh`.
- **CI matrix:** unit on five host images; e2e on three guests.

## Differences between the texts and the code

1. **README.md:203-205** says `devvm --help` outside a git repository fails with "no
   default VM" (a known defect). The code shows the usage with exit 0 (devvm:1094, fixed
   in b2b96c8; test_help_outside_a_git_repository); run from `/tmp`: usage, exit 0.
2. **README.md:703** lists the packages of the container image as openssh-server, sudo,
   cloud-init, tini, iproute2, curl, xz; `container/Containerfile` also installs
   ca-certificates and lsb-release.
3. **README.md:24-25** lists Ubuntu 22.04 among supported hosts; `design/requirements.md:355`
   says Ubuntu 22.04 is a host only in unit tests in a container, not with VMs. The code
   has an install line for it (devvm:68-70).
4. **design/spec.md, open question 1:** the owner accepted the lean "skip the push" for
   `test --no-reset` on an unshared VM; the code still pushes (devvm:6110), as the README
   says.
5. **Dependencies not named:** `design/requirements.md` N7 and the README's prerequisites
   do not name `python3` or `curl` on the host; `prune` runs `python3` (devvm:5568) and
   `create` downloads with `curl` (devvm:1324). In the guest, the openspec part of
   `setup-dev` runs `python3` (guest/setup-dev.sh:133).
6. **`devvm init`** writes the comment "Debian packages installed in the VM"
   (devvm:714); the packages are the guest family's own since the change "distros".
7. **README.md:130** names only the user `libvirt-qemu` that must traverse the pool; on
   Rocky it is `qemu` (devvm:77-79; README.md:319 says so elsewhere).
8. **Help of `images`** says it checks a SPEC "as create would"; it checks a VM's SPEC
   only, and answers an OCI reference with "needs --backend podman or docker" (run).
9. **README.md:667-669** lists the commands a container takes; `status`, `ip`, `ls` work
   for containers too (devvm:5124-5228, 1721, 5488-5507). Incomplete, not wrong.

## History per area

Authors as the repository shows them: "owner" is the commit author named as a person;
"bot" is the author "Bot controlled by …" (the owner's bot account); the trailer is the
commit's `Co-Authored-By` (a Claude model). Size: files, lines added and removed, test
functions added. Last change: the newest commit that touched the area's functions or files.

### A. Installation and updates

| Item | Last changed | Introduced by, size | Reason given | Written by |
|---|---|---|---|---|
| A1-A5 | 2026-12-12 (install.sh, d219dc6) | c071b47, 4 files, +81 -12, 0 tests | "The command is named for what it does, not for its language." | owner; trailer Claude Opus 5.5 |
| A6 | 2026-12-08 | 0e260b3, 6 files, +241 -10, 9 tests | "devvm --version names the commit." (Refs uellue-bot/devvm#16) | bot; trailer Claude Opus 5.5 |
| A7 | 2026-12-08 | 08a64cd (first use on a fresh host), 10 files, +510 -29, 23 tests | "install.sh works from a detached clone." | bot; trailer Claude Opus 5.5 |

### B. Site setup and settings

| Item | Last changed | Introduced by, size | Reason given | Written by |
|---|---|---|---|---|
| B1-B3, B7 | 2026-12-16 (61a8dba) | e11fd57 (site.env), 6 files, +266; questions of agent machines 433fce8, 12 files, +2939 -124, 95 tests | "Generic settings live in defaults.env, site-specific ones (storage location, SSH key) in the gitignored site.env." | owner; trailer Claude Opus 5.5 |
| B8, B9 | 2026-12-15 (2a7b092) | 00393ca, 8 files, +346 -61, 10 tests | "Settings: defaults < site.env < project config.env < environment. The site's DEVVM_MAX_VCPUS/RAM_MB/DISK_GB cap the VM size" | owner; trailer Claude Sonnet 5.5 |
| B10 | 2026-12-15 | d28c2d8, 10 files, +560 -12, 32 tests | "SITE_ENV is read-only and SSH_PREFIX emptied after the project's file, so a project's config.env cannot loosen this." | bot; trailer Claude Opus 5.5 |
| B13, B14 | 2026-12-16 | 0e260b3, 6 files, +241 -10, 9 tests | "The hints for missing prerequisites come in the order they are needed" | bot; trailer Claude Opus 5.5 |
| B6 | 2026-12-15 | 40f197a, 5 files, +75 -12 | "a first user had to look up that create comes next." | bot; trailer Claude Opus 5.5 |
| B16 | 2026-12-08 | 0fb191f, 7 files, +78 -6, 3 tests | none recorded (Refs uellue-bot/werkstatt#46) | bot; trailer Claude Opus 5.5 |

### C. Creating a machine and its guest

| Item | Last changed | Introduced by, size | Reason given | Written by |
|---|---|---|---|---|
| C1, C2, C17 | 2026-12-17 (16d685b) | b9afb11, 2 files, +111 -23, 0 tests | "create now runs wait and takes snapshot \"clean\" (--no-wait keeps the old behaviour), then prints the next steps" | owner; trailer Claude Opus 5.5 |
| C3 | 2026-12-15 (2a7b092) | f8842b3, 9 files, +316 -27, 10 tests | "create shows the VM's size with where each value comes from, asks and confirms" | bot; trailer Claude Opus 5.5 |
| C4-C8, C11 | 2026-12-15 (05370d4) | fef2820, 12 files, +624 -64, 19 tests | "the table of short names … each a dated build with its sha256, osinfo id, family and end of standard support" | bot; trailer Claude Opus 5.5 |
| C9, C10, C18 | 2026-12-15 | 25c7d30, 11 files, +357 -43, 7 tests | "DEVVM_PACKAGES defaults to \"git curl ca-certificates @docker\"; @docker stands for the family's Docker" | bot; trailer Claude Opus 5.5 |
| C12 | 2026-12-14 | 849843b, 7 files, +51 -9, 1 test | "One smaller than the image's virtual size cuts off its partitions … devvm said only \"No IP address\"." | bot; trailer Claude Opus 5.5 |
| C13 | 2026-12-15 | b2b96c8 and 1274cba, 8 files +88 -23; 6 files +79 -4 | "`create` downloaded the base image (325 MB) and only then failed with virt-install's \"Permission denied\"." | bot; trailer Claude Opus 5.5 |
| C14 | 2026-12-15 | 08a64cd; start: 82a6dbc, 4 files, +27 -2, 1 test | "`start` of a shut-off or saved libvirt VM failed with virsh's \"network 'default' is not active\"" | bot; trailer Claude Opus 5.5 |
| C15 | 2026-12-12 | 8ea7c00, 4 files, +62 -1, 1 test | "Two creates at once failed on a fresh host with virt-install's \"pool 'boot-scratch' already exists\"" | bot; trailer Claude Opus 5.5 |
| C19 | 2026-12-15 (05370d4) | 00393ca; 7 days: c40a526, 4 files, +41 -5, 1 test | "prune deleted an image that another checkout's devvm … had just downloaded for a create" | owner, trailer Claude Sonnet 5.5 (00393ca); bot, trailer Claude Opus 5.5 (c40a526) |
| C20 | 2026-12-13 | 11694ff, 5 files, +102 -37, 3 tests | the owner: "I'd refuse a snapshot and tell the user to shut it down themselves, citing the command for that." | bot; trailer Claude Opus 5.5 |

### D. Names and addressing

| Item | Last changed | Introduced by, size | Reason given | Written by |
|---|---|---|---|---|
| D1, D2 | 2026-12-08 (ea69005) | 1b229a0, 6 files, +433 -53, 0 tests | "Allow managing multiple VMs, by default one per git branch" | owner; no trailer |
| D3 | 2026-11-04 | 583c118, 6 files, +271 -44, 11 tests | "for a VM that outlives its branch." | owner; trailer Claude Opus 5.5 |
| D4 | 2026-12-15 (e5b80b7) | 4ba05da; every machine: 2a7b092, 9 files, +105 -41, 6 tests | "ls lists every machine on the host, as ls -a did, so that agent machines, named outside a project's prefix, are listed" | bot; trailer Claude Opus 5.5 |
| D5, D6 | 2026-12-15 (c41f445) | 00393ca; c41f445, 4 files, +77 -11 | "Where the checkout has no machine of its default name, ls and \"No VM\" say how to reach a listed one" | bot; trailer Claude Opus 5.5 |

### E. Lifecycle, snapshots and reset

| Item | Last changed | Introduced by, size | Reason given | Written by |
|---|---|---|---|---|
| E1-E3 | 2026-12-17 (f9c3479) | 1f8991c, 6 files, +341 -31, 13 tests | "it frees RAM and CPUs and survives a host reboot. start restores it and sets the guest clock" | owner; trailer Claude Opus 5.5 |
| E5 | 2026-12-16 (61a8dba) | 00393ca, 8 files, +346 -61, 10 tests | "status is a short summary (-v for virsh's)" | owner; trailer Claude Sonnet 5.5 |
| E6 | 2026-12-16 (4be80e4) | cee2fca, 3 files, +76 -3, 2 tests | "snapshot -u updates an existing snapshot, -l lists, -d deletes." | owner; trailer Claude Sonnet 5.5 |
| E7 | 2026-12-13 | 11694ff (as C20) | as C20 | bot; trailer Claude Opus 5.5 |
| E8-E10 | 2026-12-17 (f9c3479) | e11fd57 (reset); unpushed work a69c447, 9 files, +576 -23, 27 tests | "list what a revert would lose: commits not on any remote, a detached HEAD's commits, stashes, changed and untracked files." | bot; trailer Claude Opus 5.5 |
| E11 | 2026-12-16 (61a8dba) | e11fd57, 6 files, +266 | "creates and manages a Debian 13 VM with Docker" | owner; trailer Claude Opus 5.5 |
| E12 | 2026-11-03 | a15003f, 2 files, +16 -6 | none recorded beyond the subject "say why destroy and setup stop without a terminal" | owner; trailer Claude Opus 5.5 |
| E13 | 2026-12-15 | 2a7b092, 9 files, +105 -41, 6 tests | "The questions of setup … and create (the size) confirm a step the person started: Enter means yes" | bot; trailer Claude Opus 5.5 |

### F. Shared folders and mounts

| Item | Last changed | Introduced by, size | Reason given | Written by |
|---|---|---|---|---|
| F1, F3, F15 | 2026-12-15 (05370d4) | c3df199, 4 files, +356 -33, 0 tests | "create shares the checkout read-write over virtiofs at /workspaces/<folder> … MOUNTS adds host folders … and VM-local volumes, in devcontainer mount syntax." | owner; trailer Claude Opus 5.5 |
| F2 | 2026-12-15 | 26407fc, 3 files, +69 -10, 1 test | "those paths dangled and git status failed with \"not a git repository\"." | owner; trailer Claude Opus 5.5 |
| F4 | 2026-12-08 | 433fce8 (as L1) | "create says what a VM shares." | bot; trailer Claude Opus 5.5 |
| F5 | 2026-12-16 | ff29215, 6 files, +193 -9, 2 tests | "reset then failed with libvirt's words, left the VM shut off and an orphaned root virtiofsd" | owner; trailer Claude Opus 5.5 |
| F6, F9, F10, F12, F13 | 2026-12-17 (f9c3479) | 61a8dba, 12 files, +1260 -84, 18 tests | "root in a VM could leave setuid-root programs and device nodes in a writable shared folder (N10)." | bot; trailer Claude Opus 5.5 |
| F8 | 2026-12-16 (987ac03) | 8c771bd, 8 files, +141 -39, 3 tests | "So root in a VM can leave a setuid-root program in a writable shared folder (probe of 2026-12-15 …)." | bot; trailer Claude Opus 5.5 |
| F11 | 2026-12-17 | 582c754, 5 files, +112 -19, 1 test | "On Ubuntu 26.04 QEMU's AppArmor profile does not let it connect to the socket of a virtiofsd libvirt did not start" | bot; trailer Claude Opus 5.5 |
| F16 | 2026-12-12 | 2649ab5, 7 files, +142 -25, 6 tests | "`devvm ssh ./test.sh` used" to fail (hallway test of 2026-11-07) | owner; trailer Claude Opus 5.5 |

### G. Moving commits and files

| Item | Last changed | Introduced by, size | Reason given | Written by |
|---|---|---|---|---|
| G1-G5 | 2026-12-15 (ab04b59) | 8d96122 (push, fetch), 5 files, +331 -289; `--force`: ab04b59, 5 files, +55 -9, 2 tests | "After an amend or rebase on the host, `push` could not update the VM's branch" | owner (8d96122); bot, trailer Claude Opus 5.5 (ab04b59) |
| G6-G8 | 2026-12-08 (dea9441) | 4b2b2e2, 6 files, +1514 -2, 70 tests | "devvm cp follows docker cp's six rules for files, folders and FOLDER/." | bot; trailer Claude Opus 5.5 |

### H. SSH and protection of the host

| Item | Last changed | Introduced by, size | Reason given | Written by |
|---|---|---|---|---|
| H1 | 2026-12-15 (05370d4) | e11fd57 / 1b229a0 | none recorded in the commit; README: "verified, not trust-on-first-use" | owner; trailer Claude Opus 5.5 (e11fd57), none (1b229a0) |
| H2, H3 | 2026-12-15 (05370d4) | d28c2d8, 10 files, +560 -12, 32 tests | "Every connection devvm makes sets ForwardAgent, ForwardX11 and PermitLocalCommand to no" | bot; trailer Claude Opus 5.5 |
| H4 | 2026-12-15 | b88a14f, 6 files, +88 -34, 1 test | "create sat silent though the VM was ready." | bot; trailer Claude Opus 5.5 |
| H8 | 2026-12-15 | b9afb11, 2 files, +111 -23 | "With a key that needs a passphrase, every probe failed authentication, so it looked hung for about five minutes." | owner; trailer Claude Opus 5.5 |

### I. Test runs

| Item | Last changed | Introduced by, size | Reason given | Written by |
|---|---|---|---|---|
| I1-I4 | 2026-12-15 (05370d4) | 5baa2a1, 13 files, +740 -15, 32 tests | "resets the VM, pushes the branch to an unshared VM, and runs DEVVM_TEST_COMMAND … it exits with the tests' status." | owner; trailer Claude Opus 5.5 |

### J. Development setup

| Item | Last changed | Introduced by, size | Reason given | Written by |
|---|---|---|---|---|
| J1 | 2026-12-15 (56b75ed) | be74a09 / fab53b7 / 7e503af: 4 files +60 -3; 3 files +31 -5; 6 files +83 -8; 0 tests | "its hallway-test skill drives a real terminal by screenshots" (fab53b7); "the companions kaizen recommends" (7e503af) | owner; trailers Claude Sonnet 5.5 (fab53b7), Claude Opus 5.5 (7e503af) |
| J2 | 2026-12-15 | 56b75ed, 9 files, +570 -70, 27 tests | "A user who wanted only the git identity had no way to ask for it." | bot; trailer Claude Opus 5.5 |
| J3 | 2026-12-15 | be74a09, 4 files, +60 -3, 0 tests | "Re-created VMs then need no login. … a token of its own can be revoked separately." | owner; trailer Claude Opus 5.5 |
| J4 | 2026-12-08 | f8842b3, 9 files, +316 -27, 10 tests | "~/.local/bin and ~/bin go on the PATH from .bashrc" | bot; trailer Claude Opus 5.5 |

### K. A machine from a Git remote

| Item | Last changed | Introduced by, size | Reason given | Written by |
|---|---|---|---|---|
| K1-K7 | 2026-12-15 (05370d4) | ea69005, 6 files, +1566 -41, 43 tests | "clones the remote's .devvm/ definition, shows it and asks whether you trust it before anything is made." | bot; trailer Claude Opus 5.5 |

### L. Agent machines

| Item | Last changed | Introduced by, size | Reason given | Written by |
|---|---|---|---|---|
| L1-L6, L11 | 2026-12-16 (b5d93ea) | 433fce8, 12 files, +2939 -124, 95 tests | "An agent machine has no shared folder, no forwarded agent and no personal git identity" | bot; trailer Claude Opus 5.5 |
| L7 | 2026-12-15 | 2e7ae06, 5 files, +292 -26, 10 tests | none recorded (Refs uellue-bot/devvm#7) | bot; trailer Claude Opus 5.5 |
| L8 | 2026-12-09 | ef6347e, 6 files, +36 -25 | subject: "the shared token's line is not used; the named file is" | bot; trailer Claude Opus 5.5 |
| L9 | 2026-12-15 | b2bd539, 5 files, +132 -5, 2 tests | subject: "setup-dev asks for a key's passphrase once, at a terminal" | bot; trailer Claude Opus 5.5 |
| L10 | 2026-12-08 | 203cc68, 6 files, +437 -2, 11 tests | "the enrolment gets one pair of checkout and upstream per repository" | bot; trailer Claude Opus 5.5 |

### M. Machines in containers

| Item | Last changed | Introduced by, size | Reason given | Written by |
|---|---|---|---|---|
| M1-M6, M8-M14 | 2026-12-15 (f0a4ef0) | 05370d4, 20 files, +3398 -144, 76 tests | "A container has no systemd: tini runs devvm-start … (the principal, round 137). ssh stays the only way in" | owner; trailers bot account and Claude Opus 5.5 |
| M7 | 2026-12-15 | 4a6052e, 7 files, +220 -11, 3 tests | "Root in a Docker container is root of the host: a probe of 2026-12-15 made a setuid copy of /bin/sh" | bot; trailer Claude Opus 5.5 |

### N. Project configuration

| Item | Last changed | Introduced by, size | Reason given | Written by |
|---|---|---|---|---|
| N1-N4 | 2026-11-03 (commands: 5baa2a1) | 8d96122, 5 files, +331 -289, 0 tests | "devvm/ no longer contains anything specific to this repository, so that it can be used for other projects" | owner; trailer Claude Opus 5.5 |
| N5 | 2026-11-03 | 9671719, 2 files, +58 | "provision.sh makes it a devvm host" | owner; trailer Claude Opus 5.5 |

### O. Messages and conventions

| Item | Last changed | Introduced by, size | Reason given | Written by |
|---|---|---|---|---|
| O1-O4 | 2026-12-15 (b2b96c8) | 00393ca, 8 files, +346 -61, 10 tests | "one message for a missing VM; commands refuse arguments they do not take; … --help/-h/help (stdout, exit 0), the unknown-command error after the usage" | owner; trailer Claude Sonnet 5.5 |
| O5 | 2026-12-16 | b9afb11; 2649ab5, 7 files, +142 -25, 6 tests | "a developer who skims the README and then follows only what devvm prints reached a VM" | owner; trailer Claude Opus 5.5 |

### P. Habits of the project

| Item | Last changed | Introduced by, size | Reason given | Written by |
|---|---|---|---|---|
| P1, P2 | 2026-12-17 (f9c3479) | 5baa2a1, 13 files, +740 -15, 32 tests | "devvm can be sourced without running a command, for unit tests." | owner; trailer Claude Opus 5.5 |
| P3 | 2026-12-17 (428b81b) | e71de32, 1 file, +58; matrix 69f6307, 1 file, +50 -5 | e71de32: "Checked locally with act (lint-unit job)"; 69f6307: none recorded | owner; trailer Claude Sonnet 5.5 (e71de32), none (69f6307) |
| P4 | 2026-12-12 | 81cb6a7, 13 files, +700 -25, 5 tests | "tests/run.sh (lint and unit) took 118 s." | bot; trailer Claude Opus 5.5 |
| P2 (passphrase) | 2026-12-15 | a215cad, 6 files, +126 -16 | "The tests' key has a passphrase, as a person's does" | bot; trailer Claude Opus 5.5 |
