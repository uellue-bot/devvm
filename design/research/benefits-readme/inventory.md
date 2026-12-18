# Inventory: what devvm offers

Step 1 of the benefits argumentation for devvm's README. Written by an agent on
2026-12-18, at `f9c3479` (`upstream/main` = branch `why-pilot`); not reviewed by a person.

## Sources read

**Code read in full, line by line:** `devvm` (6595 lines), `install.sh`, `defaults.env`,
`images`, `cloud-init/user-data.tmpl`, `cloud-init/meta-data.tmpl`, `container/Containerfile`,
`container/devvm-start`, `tools/image-entry`, `guest/setup-dev.sh`, `.devvm/config.env`,
`.devvm/provision.sh`, `.githooks/pre-push`, `.github/workflows/tests.yml`, `tests/run.sh`,
`tests/lint.sh`, the first 80 lines of `tests/lib.sh`.

**Code read in part:** `tools/check_private_data.py` (docstring and patterns, lines 1-60);
`cloud-init/docker-ce-rhel.asc` (not opened: a key file). Tests: the **names** of all 661
unit tests and 8 e2e tests (every `test_*` function of `tests/unit/*.sh` and
`tests/e2e/*.sh`), the `skip` conditions of all unit files, and the devvm commands the e2e
files call (by grep); **bodies of individual tests were not read** beyond these greps. So
a test is cited below for what its name says it checks.

**Searched for variants in what was not read in full:** the tests (skip conditions, the
commands e2e runs), `check_private_data.py` (patterns). Variant axes found in the code are
listed at the end.

**Run:** `./devvm --help`, `./devvm --version`, `./devvm images` (outputs match the usage
text in `devvm` 1462-1571 and the table `images`); `tests/run.sh unit` as user `dev` in the
groups `libvirt` and `docker`: **661 passed, 0 failed, 0 skipped**. CI's `lint-unit` job
runs as a user outside the libvirt group, where tests that need it skip; that was not
reproduced here. **Not run:** `lint`, `private`, `e2e` suites; no machine was created;
no web page fetched; no issue read (every issue below: "issue not read").

**Texts, as second and third sources:** `design/requirements.md` (read in full),
`design/spec.md` (headings and "Open questions" read; the rest not), `README.md` (read in
full, as a list of claims to verify). Behaviour taken from a text and not from code is
marked "documented, not verified".

**History:** `git log upstream/main` (121 commits, 2026-10-27 to 2026-12-17), the first
lines of the message of every commit that introduced an area, `--numstat` of those
commits, and `git log -L :FUNCTION:devvm` for the last change of each area's main function.

### Who wrote the texts reasons are taken from

- Commits: author is either the owner's own account (49 commits) or a bot account
  "controlled by" the owner (72 commits, from 2026-12-08 on). 110 commits carry a
  `Co-Authored-By` trailer naming an AI model (two model names occur); 10 commits by the
  owner's account have no trailer; one has the bot and a model as co-authors. So nearly
  every reason quoted below is text an AI model wrote with the owner, and the owner's own
  words appear only where a message or `design/` quotes them ("the owner:", "the
  principal:").
- `design/requirements.md` and `design/spec.md`: marked "Reconstructed on 2026-11-04 from
  the git history, the code, the README, GitHub issues ... and the Claude Code sessions"
  (spec: "as of 2026-11-04", though edited until 2026-12-17); 45 and 64 commits touched
  them, most by the bot account. Lines quoting the owner are marked `[owner, DATE]` or
  `[the principal, ...]`; issues they cite were not read.
- `README.md`: 71 commits, 26 by the owner's account, 45 by the bot account; no review mark.

## Inventory

State: **built** (on the default branch; "unit" / "e2e" name the test files that cover
it by name), **specified, not built**, **proposal**, **documented, not verified** (only a
text backs it). Scope "all" only where the code has no branch on a variant, or a test
covers each.

### INST: installation, update, version, help

| ID | Name | What it does for its user | State | Scope | Source |
|---|---|---|---|---|---|
| I-INST-1 | Install without root | One script links the command into the user's own bin folder, from a clone or by cloning first. | built; unit install.sh | all; no root; needs git | install.sh 1-39 |
| I-INST-2 | Install says what is next | After linking it says when the bin folder is not on PATH, when virt-install is missing, and to run `devvm setup` if not done. | built | all | install.sh 41-48 |
| I-INST-3 | Update in place | `devvm update` (or install.sh again) pulls the clone fast-forward only; a clone at a tag or commit stays fixed and says so. | built; unit install.sh | clone on a branch vs. fixed version | devvm 783-791; install.sh 25-30 |
| I-INST-4 | Version and release status | `devvm version` describes the clone; `devvm --version` names commit, date, and release or candidate, without network. | built; unit install.sh | needs a git clone; release judged by Werkstatt's ref or `origin/stable` | devvm 792-818 |
| I-INST-5 | Help anywhere | `devvm`, `help`, `-h`, `--help` print every command, also outside a repository and before setup, exit 0. | built; unit cli.sh | all | devvm 828-830, 1092-1094, 1462-1571 |
| I-INST-6 | Project commands in the help | The usage text lists the project's own commands under their own heading. | built; unit cli.sh | projects with `commands.sh` | devvm 1568-1570 |

### SET: settings and site setup

| ID | Name | What it does | State | Scope | Source |
|---|---|---|---|---|---|
| I-SET-1 | Layered settings | Defaults < site < project < environment, the same `DEVVM_*` names everywhere; one-off overrides per command. | built; unit settings.sh | all | devvm 4-8, 857-1007; defaults.env 1-3 |
| I-SET-2 | Site size limits a project cannot raise | The host owner caps cores, memory and disk per VM; create refuses a larger one and names the limit. | built; unit settings.sh | site.env or environment only; empty = none | defaults.env 15-19; devvm 999-1006, 1632-1647 |
| I-SET-3 | Guided `devvm setup` | Asks pool folder, public key, agent-machine default and agent account; writes `site.env` once, at the end. | built; unit setup.sh | with libvirt, or with Podman/Docker only | devvm 446-591 |
| I-SET-4 | Setup re-run keeps the file | A second run offers current values, keeps every line it does not ask about, says which lines changed. | built; unit setup.sh | existing site.env | devvm 609-656 |
| I-SET-5 | Setup stops plainly | Every stop says the setup did not complete, why, that nothing was written, and what to do (e.g. `ssh-keygen`). | built; unit setup.sh | all stops | devvm 434-439, 488-560 |
| I-SET-6 | Pool checks at setup | Checks the pool is writable, warns when QEMU's user cannot reach it, prints SELinux labelling lines. | built; unit setup.sh | libvirt hosts; SELinux hint on enforcing hosts outside /var/lib/libvirt/images | devvm 541-561, 85-110 |
| I-SET-7 | Setup ends with the next step | Names starting libvirt, joining the group, then `devvm create` (with `--backend` on container-only hosts). | built; unit setup.sh | libvirt / container-only | devvm 569-590 |
| I-SET-8 | Site-only lines | Agent forwarding, agent default, agent account, enrolment and shared token count from `site.env` only; a project or the environment cannot set them. | built; unit ssh_options.sh, agent_machine.sh, enrolment.sh | all | devvm 1014-1056 |
| I-SET-9 | `devvm init` | Writes a starter `.devvm/config.env` with prefix, packages, size and test command lines. | built | in a git repository | devvm 701-725 |
| I-SET-10 | Answers in quotes, paths checked | Setup writes values single-quoted and refuses relative paths, quotes, whitespace, a link at site.env. | built; unit setup.sh | all | devvm 524-536, 448-452, 596-598 |
| I-SET-11 | Enter means yes where the person started the step | `setup`'s agent question and `create`'s size question take Enter as yes; end of input makes nothing; guards stay `[y/N]`. | built; unit setup.sh, create.sh | at a terminal | devvm 472-512, 1700-1707 |

### NAME: naming and addressing machines

| ID | Name | What it does | State | Scope | Source |
|---|---|---|---|---|---|
| I-NAME-1 | One machine per branch or worktree | The default name is prefix + branch, so each worktree gets its own disk, snapshots and refs. | built; unit settings.sh | checkout on a branch | devvm 1069-1106 |
| I-NAME-2 | Prefix from the repository | Prefix defaults to the main repository's name, also in linked worktrees. | built; unit settings.sh | all | devvm 727-734, 1057-1060 |
| I-NAME-3 | Address any machine | `-n NAME` / `--vm`, `DEVVM_VM_NAME`; precedence option > environment > `use` > settings > branch. | built; unit use.sh, settings.sh | all | devvm 736-745, 1076-1106 |
| I-NAME-4 | Keep a machine across branches | `devvm use VM` binds a checkout to a machine; stored per worktree in the git directory, never committed; `--clear` undoes. | built; unit use.sh; e2e lifecycle, containers | in a git repository | devvm 931-939, 5418-5451 |
| I-NAME-5 | One list of every machine | `devvm ls` lists all machines of all backends, state, IP, size, snapshots; `*` marks this checkout's. | built; unit hints.sh, containers.sh | libvirt, Podman, Docker | devvm 5453-5548 |
| I-NAME-6 | "No VM" says how to go on | Message depends on where the name came from, and names `create`, `use` or `-n NAME`. | built; unit use.sh, hints.sh | all | devvm 1609-1627, 5537-5541 |
| I-NAME-7 | Name checked once | A name is a hostname, file stem and ssh alias: letters, digits, `_ . -`. | built; unit settings.sh | all | devvm 1115-1116 |
| I-NAME-8 | Branch names that differ only in punctuation share a VM | `a/b` and `a-b` map to one name; no detection. | built (accepted limitation) | all | devvm 1073; requirements "Known limitations" |

### HOST: prerequisites, host families, privileges

| ID | Name | What it does | State | Scope | Source |
|---|---|---|---|---|---|
| I-HOST-1 | Missing prerequisites in fixing order | Names missing packages with the install line of the host's family, then the libvirt group, then `setup`. | built; unit hints.sh | Debian, Ubuntu (22.04 own line), Rocky/EL; others get the Debian line | devvm 54-75, 111-166 |
| I-HOST-2 | libvirt not running | Names the command that starts it (EL: the three sockets). | built; unit hints.sh, setup.sh | EL vs. others | devvm 130-145 |
| I-HOST-3 | No sudo for daily use | Membership in the `libvirt` group is enough; under sudo, files, downloads and SSH stay the invoking user's. | built; unit (stubs) | user in group / under sudo / root | devvm 15-42 |
| I-HOST-4 | Works without libvirt where Podman or Docker exists | Commands run; only libvirt commands say what is missing. | built; unit containers.sh, setup.sh | hosts with a container tool | devvm 831-855 |
| I-HOST-5 | Immune to the user's PATH | Runs host tools with the system PATH (e.g. a conda env cannot break virt-install). | built | all | devvm 1185-1186 |
| I-HOST-6 | Supported host list | Debian 13, Ubuntu 22.04, 24.04, 26.04, Rocky 9 and 10 named as supported hosts. | documented, not verified for VMs on Ubuntu 22.04 (README says supported, requirements say unit tests only); unit tests run on each in CI containers; e2e only on Ubuntu 26.04 | as listed | README "Prerequisites"; requirements "Operating conditions"; tests.yml 186-215 |
| I-HOST-7 | Docker + libvirt on nftables (Rocky 10) | README gives two `DOCKER-USER` rules so VMs reach the network. | documented, not verified (no code, no test) | hosts with Docker and libvirt nftables | README "Prerequisites" |

### CRE: create and readiness

| ID | Name | What it does | State | Scope | Source |
|---|---|---|---|---|---|
| I-CRE-1 | One command to a ready machine | `create` downloads and verifies the image, boots, waits for cloud-init and provisioning, takes snapshot "clean", prints next steps. | built; e2e lifecycle | libvirt (containers: no snapshot) | devvm 4408-4673 |
| I-CRE-2 | Size shown with its origin, asked, confirmed | Cores, memory, disk with where each comes from; editable at a terminal within limits; taken as shown without one. | built; unit create.sh | terminal / none; containers have no disk size | devvm 1649-1716 |
| I-CRE-3 | Says what it shares before it makes anything | Each shared folder writable or read-only, volumes, or "shares no folder". | built; unit create.sh, agent_machine.sh | all backends | devvm 2076-2092 |
| I-CRE-4 | Checks before downloading | Pool reachable and writable, network up, image spec valid, disk not smaller than the image, socket path length, AppArmor rule. | built; unit create.sh, image.sh, shares.sh | libvirt | devvm 4468-4541, 3834-3851, 1341-1351 |
| I-CRE-5 | Nothing left behind on failure | A failed or interrupted create removes its disk, seed and processes, never another VM's disk. | built; unit create.sh, agent_machine.sh, shares.sh | libvirt; containers: own clean-up | devvm 4560-4573, 3806-3830 |
| I-CRE-6 | Parallel creates are safe | One create per name; one virt-install at a time per pool; one image download at a time. | built; unit create.sh, image.sh | same pool | devvm 3832-3875, 1304-1313 |
| I-CRE-7 | Wait reports progress | `wait` says what it waits for, how long it took, shows the log tail on a cloud-init error, checks Docker. | built; unit ssh_probe.sh; e2e | all | devvm 4715-4745 |
| I-CRE-8 | `--no-wait` | Returns once the VM boots; `wait` and `snapshot` complete it. | built | libvirt, containers | devvm 4631-4634, 4314-4317 |
| I-CRE-9 | Next steps per use | After create: interactive development vs. test runs, with the right `-n` and commands. | built; unit hints.sh, create.sh | ordinary / agent / container / remote | devvm 3169-3222 |
| I-CRE-10 | User with the host's uid and gid | The machine's user has your ids, passwordless sudo, Docker group, so shared files keep their owner. | built; unit cloud_init.sh | all | cloud-init/user-data.tmpl; devvm 1107-1113 |
| I-CRE-11 | Packages per family, Docker by default | `DEVVM_PACKAGES` with `@docker` mapped to the family's Docker (EL: Docker CE with a shipped, pinned key). | built; unit cloud_init.sh | debian / ubuntu / el; containers drop Docker | defaults.env 51-56; devvm 1352-1362, 3072-3109 |
| I-CRE-12 | Login starts in the workspace | Interactive logins and `devvm ssh CMD` start in the shared checkout. | built; unit hints.sh | all | devvm 1787-1809, 3029-3030 |
| I-CRE-13 | Git identity copied | The host's user.name and email set in the machine. | built; unit agent_machine.sh | ordinary machines only | devvm 3031-3038 |
| I-CRE-14 | EL guests restarted once when needed | A Rocky guest whose updates need a reboot is restarted before "clean", and Docker checked. | built; unit image.sh | el guests | devvm 1367-1389 |
| I-CRE-15 | Verified host key from the start | The machine's ed25519 host key is made on the host and installed by cloud-init; kept across re-creates. | built; e2e | ordinary (agent: new key) | devvm 1413-1416, 4581-4584 |
| I-CRE-16 | No GPU for VMs | `create --gpu` on libvirt is refused, naming the container way. | built; unit containers.sh | libvirt | devvm 4402-4406 |

### IMG: guest image

| ID | Name | What it does | State | Scope | Source |
|---|---|---|---|---|---|
| I-IMG-1 | Six short names | debian:13, ubuntu:22.04/24.04/26.04, rocky:9/10, each a dated build with its sha256. | built; unit image.sh; e2e (CI: debian:13, ubuntu:24.04, rocky:9) | as listed | images 18-23 |
| I-IMG-2 | Any cloud image by URL | `https://…qcow2#sha256=…&family=…[&osinfo=…]`; credentials via ~/.netrc, never in the URL. | built; unit image.sh | libvirt | devvm 1199-1299 |
| I-IMG-3 | Checksum-verified, stored by checksum | A download with another sha256 is discarded; https only, also after redirects. | built; unit image.sh | libvirt | devvm 1300-1336 |
| I-IMG-4 | `devvm images [SPEC]` | Lists names or checks a spec as create would; makes and downloads nothing. | built; unit image.sh | all | devvm 1390-1400 |
| I-IMG-5 | Unknown osinfo falls back | virt-install is told `linux2024` where the host does not know the id, and devvm says so. | built; unit image.sh | libvirt | devvm 1401-1412 |
| I-IMG-6 | Table expires entries | A unit test fails once a release's end of support has passed. | built; unit image.sh | the table | images 9-10 |
| I-IMG-7 | `tools/image-entry` | Prints a table line for a dated build, sha256 from the distribution's checksum file over https. | built; unit image.sh | debian / ubuntu / el | tools/image-entry |
| I-IMG-8 | Old image variables stop create | Variables of earlier versions are refused so no guest changes unnoticed. | built; unit image.sh | all | devvm 4377-4388 |

### LIFE: lifecycle

| ID | Name | What it does | State | Scope | Source |
|---|---|---|---|---|---|
| I-LIFE-1 | `start` makes it run | Boots, restores a saved one, continues a paused one, starts the network first; waits for SSH. | built; unit save.sh, ssh_probe.sh; e2e | libvirt; containers start/unpause | devvm 5272-5350 |
| I-LIFE-2 | `stop` waits until off | Shuts down (resumes a paused one first), waits up to 2 minutes. | built; unit save.sh | libvirt, containers | devvm 5372-5414 |
| I-LIFE-3 | `save` to disk | Frees RAM and CPUs, survives a host reboot; `start` restores with running processes and sets the clock. | built; unit save.sh; e2e | libvirt only | devvm 5352-5370 |
| I-LIFE-4 | `status [-v]` | State, IP, size, workspace, shares, missing folders, kind, snapshots; `-v` adds details. | built; unit (several); e2e | all backends | devvm 5124-5235 |
| I-LIFE-5 | `destroy [-y]` | Removes the machine, disk, snapshots, saved state, shares; keeps base image and host key; asks first. | built; unit agent_machine.sh, save.sh; e2e | libvirt, containers (+ volumes, network) | devvm 5237-5270, 4322-4347 |
| I-LIFE-6 | `prune` | Deletes base images no disk or setting uses and not changed in 7 days; devvm's unused container images; says why each is kept. | built; unit image.sh, containers.sh | shared pools across devvm versions | devvm 5550-5590, 4349-4366 |
| I-LIFE-7 | `ip` | Prints the address (Podman `127.0.0.1:PORT`, Docker `ADDRESS:22`). | built; unit containers.sh | all backends | devvm 1718-1724, 3971-3984 |
| I-LIFE-8 | Clock set after revert or restore | The guest clock is set from the host. | built; unit save.sh, snapshots.sh | libvirt | devvm 5116-5122 |
| I-LIFE-9 | Network started when inactive | `create`, `start` and `reset` start libvirt's network (e.g. after a reboot), with a hint on subnet clashes. | built; unit save.sh, create.sh | libvirt | devvm 3224-3242 |

### SNAP: snapshots and reset

| ID | Name | What it does | State | Scope | Source |
|---|---|---|---|---|---|
| I-SNAP-1 | Named snapshots | Create, update (`-u`), list with time (`-l`), delete (`-d`); option-like names refused. | built; unit snapshots.sh, cli.sh; e2e | libvirt only | devvm 4759-4857 |
| I-SNAP-2 | `reset` to "clean" or any snapshot | Reverts disk and memory, discards a saved state first, sets the clock or waits for SSH. | built; unit save.sh, snapshots.sh; e2e | libvirt only | devvm 5035-5114 |
| I-SNAP-3 | Unpushed work listed before a revert | Lists changed files, commits on no remote, detached commits, stashes, unfetched branches in the machine's home repos; asks; `-y` skips. | built; unit unpushed.sh, test_command.sh | libvirt; running machine | devvm 4909-5033, 5051-5056 |
| I-SNAP-4 | The machine's answer is treated as data | Bounded to 30 s and 64 KiB, printable ASCII, 20 lines of 200 characters. | built; unit unpushed.sh | all | devvm 4976-5031 |
| I-SNAP-5 | Live snapshot refused where QEMU cannot | Names the commands to take it while off; create then says "clean" is missing. | built; unit snapshots.sh | hosts whose QEMU/virtiofsd lack vhost-user migration (Ubuntu 24.04) | devvm 4859-4907 |
| I-SNAP-6 | Snapshots survive the switch to devvm's shares | Snapshots are redefined for devvm's sockets, saved first, resumable, with a way back on refusal. | built; unit shares.sh | VMs made before 2026-12-16 or with `<readonly/>` | devvm 2618-2932 |

### SHR: shared folders and mounts

| ID | Name | What it does | State | Scope | Source |
|---|---|---|---|---|---|
| I-SHR-1 | Checkout shared like a devcontainer | The checkout is read-write at `/workspaces/<folder>`; commits in the machine are host commits. | built; unit mounts.sh; e2e | default (`DEVVM_SHARE_WORKSPACE=1`); not agent machines | defaults.env 63-69; devvm 1989-2006 |
| I-SHR-2 | Linked worktrees and their submodules work | The main git directory is shared at its host path, relative links placed; `git gc` does not prune other worktrees. | built; unit mounts.sh | linked worktrees | devvm 1995-2005, 3039-3068 |
| I-SHR-3 | Further mounts in devcontainer syntax | Host folders (rw or read-only) and volumes on the machine's disk, with devcontainer variables. | built; unit mounts.sh | all backends; bind not on agent machines | defaults.env 71-79; devvm 1966-2074 |
| I-SHR-4 | Folders served as you | devvm runs one virtiofsd per folder as the user: root in the VM writes your files, no setuid-root, no device nodes. | built; unit shares.sh; e2e shares.sh | `qemu:///system`, devvm not root, virtiofsd with `--translate-uid` and migration options (1.13+) | devvm 2229-2616 |
| I-SHR-5 | Warning where it cannot serve as you | create, start, reset warn once about writable folders when libvirt runs virtiofsd as root. | built; unit mounts.sh, shares.sh | virtiofsd < 1.13 (Ubuntu 22.04, 24.04), devvm as root; not session libvirt | devvm 2206-2227 |
| I-SHR-6 | Pool safety for sockets | Refuses a pool not the user's, writable by others, or on a network file system. | built; unit shares.sh | devvm-served shares | devvm 2297-2333 |
| I-SHR-7 | AppArmor rule named, not written | Where AppArmor mediates unix sockets, prints the one-line rule per pool to add with sudo; `DEVVM_APPARMOR_CHECK=0` skips. | built; unit shares.sh | AppArmor with af_unix mediation (Ubuntu 26.04) | devvm 2334-2404; defaults.env 25-28 |
| I-SHR-8 | Read-only holds against root | A read-only share cannot be written even after a remount in the VM. | built; e2e shares.sh (requirements N10) | devvm-served shares | devvm 2507, 2518 |
| I-SHR-9 | Missing folder caught early | A mount source that does not exist stops create with where it is set; start/reset refuse while a shared folder is gone. | built; unit mounts.sh | all | devvm 2057-2062, 2129-2147 |
| I-SHR-10 | Share status per folder | `status` says how each folder is served, a stopped or missing virtiofsd and what to do. | built; unit shares.sh | libvirt | devvm 2934-2967 |
| I-SHR-11 | Only devvm starts such a VM | `virsh start` or autostart fails closed without devvm's virtiofsd. | built (accepted limitation) | devvm-served shares | devvm 2233-2236 |
| I-SHR-12 | No POSIX ACLs or chattr on shares | Volumes cover that. | built (accepted limitation) | shares | requirements "Known limitations"; README |
| I-SHR-13 | Volumes over workspace subfolders | Keep build output and container data in the machine. | built; unit mounts.sh | all | defaults.env 76-78 |
| I-SHR-14 | The VM protects the host system, not the shared files | `git clean -fdx` in the VM acts on the host checkout; files the host later runs can be changed. | documented (README); follows from I-SHR-1 | shared checkout | README "Shared folders" |

### SSH: connections

| ID | Name | What it does | State | Scope | Source |
|---|---|---|---|---|---|
| I-SSH-1 | `devvm ssh [CMD]` | Logs in or runs a command in the workspace; ssh options pass through (e.g. `-L`). | built; unit hints.sh, ssh_options.sh | all backends | devvm 1790-1801 |
| I-SSH-2 | No agent, X11 or local command forwarding | Every connection sets these off first and is checked with `ssh -G` against the user's config. | built; unit ssh_options.sh | all connections | devvm 1417-1421, 1828-1889 |
| I-SSH-3 | `-A` only by the site, with a warning | `DEVVM_SSH_FORWARD_AGENT=1` in site.env allows it; refused otherwise, with what to do instead. | built; unit ssh_options.sh | ordinary machines; never agent machines | defaults.env 21-23; devvm 1864-1882 |
| I-SSH-4 | Verified host key, not first-use trust | `StrictHostKeyChecking=yes` against the key made at create, by alias, independent of IP. | built; unit ssh_probe.sh | all | devvm 1413-1421, 1780-1785 |
| I-SSH-5 | Independent of the user's connection sharing | Connections never become or use a ControlMaster of `~/.ssh/config`. | built; unit ssh_options.sh | all | devvm 1422-1426 |
| I-SSH-6 | Private key found beside the public one | Uses the key next to `DEVVM_SSH_PUBKEY_FILE`, also outside `~/.ssh`. | built; unit ssh_key.sh | all | devvm 1427-1434 |
| I-SSH-7 | Keys with a passphrase | Probes do not hang; `wait`/`start` say to answer or `ssh-add`; tests use such a key. | built; unit ssh_probe.sh; e2e (pty) | key not in an agent | devvm 4675-4713; tests/lib.sh |

### GIT: working without a shared checkout

| ID | Name | What it does | State | Scope | Source |
|---|---|---|---|---|---|
| I-GIT-1 | `push [--force] [REF]` | Pushes a branch from the host into the machine's checkout; first push inits it with submodules; `--force` after a rebase. | built; unit push_fetch.sh; e2e containers | `DEVVM_SHARE_WORKSPACE=0`, not from a remote | devvm 5614-5656 |
| I-GIT-2 | `fetch` | Fetches the machine's branches as `<vm>/*` refs on the host. | built; unit push_fetch.sh | same | devvm 5658-5671 |
| I-GIT-3 | Upstream credentials stay on the host | Commits travel through the host; the machine holds no upstream credentials. | built (by design of push/fetch) | unshared machines | devvm 1916-1932 |

### CP: copying files

| ID | Name | What it does | State | Scope | Source |
|---|---|---|---|---|---|
| I-CP-1 | `devvm cp` as docker cp | One file or folder in or out, docker's six placement rules, `FOLDER/.`, `:PATH` for this checkout's machine. | built; unit cp.sh (72); e2e | all backends; running machine | devvm 5673-6058 |
| I-CP-2 | Copies out are checked before writing | Unpacked as the user into a new folder; FIFOs, unreadable entries, kind clashes, links in the destination, escaping relative links stop it; setuid not kept. | built; unit cp.sh | out of a machine | devvm 5814-5986 |
| I-CP-3 | No options, no globbing, no two machines | Refused with what to type instead. | built; unit cp.sh | all | devvm 6013-6039 |
| I-CP-4 | No size or time bound | A machine can fill the destination's disk. | built (open question 9 of spec) | out of a machine | README "Copying files"; spec open question 9 |

### TEST: test runs

| ID | Name | What it does | State | Scope | Source |
|---|---|---|---|---|---|
| I-TEST-1 | `devvm test [ARGS]` | Resets to "clean", runs `DEVVM_TEST_COMMAND` with quoted args in the checkout in a login shell, exits with its status. | built; unit test_command.sh; e2e | libvirt | devvm 6060-6117 |
| I-TEST-2 | `--no-reset`, `--snapshot`, `-y`, `--` | Quick iterations, another snapshot, no question, args for the tests. | built; unit test_command.sh | containers and remote machines: `--no-reset` only | devvm 6073-6092 |
| I-TEST-3 | Unshared machine gets the branch first | Pushes the host's branch before the run, also with `--no-reset`. | built; unit test_command.sh | unshared | devvm 6106-6113 |
| I-TEST-4 | Project's own `test` wins | A `project_cmd_test` keeps precedence. | built; unit test_command.sh | projects that define it | devvm 6068-6072 |

### DEV: development setup with Claude Code

| ID | Name | What it does | State | Scope | Source |
|---|---|---|---|---|---|
| I-DEV-1 | `setup-dev` installs the toolset | Git identity, terminal-screenshot tools, Claude Code, kaizen plugin, Matt Pocock's skills, OpenSpec with Node.js 22 (checksum verified), telemetry off. | built; e2e lifecycle | ordinary machines; Debian/Ubuntu via apt, EL via dnf with EPEL/CRB; Rocky 10 lacks Xvfb and xdotool | guest/setup-dev.sh; devvm 6471-6550 |
| I-DEV-2 | Choose parts | `--parts` / `DEVVM_SETUP_DEV_PARTS`: `-NAME`, `+NAME`, only-these; plugins bring or drop claude; says the set before installing. | built; unit setup_dev_parts.sh; e2e | ordinary machines | devvm 6353-6469 |
| I-DEV-3 | Claude token passed on opt-in | `DEVVM_CLAUDE_TOKEN_FILE` sent on stdin, stored mode 600, exported in `.bashrc`; warns if readable by others. | built; unit setup_dev_parts.sh | ordinary machines with the claude part | defaults.env 81-84; devvm 6525-6535; guest/setup-dev.sh 32-47 |
| I-DEV-4 | Tools on PATH in every shell | `~/.local/bin` and `~/bin` put at the top of `.bashrc`. | built | ordinary machines | guest/setup-dev.sh 49-61 |
| I-DEV-5 | Keep the setup across resets | Hint: `snapshot dev`, then `reset dev`. | built (hint) | libvirt | devvm 6538-6550 |

### PROJ: project configuration

| ID | Name | What it does | State | Scope | Source |
|---|---|---|---|---|---|
| I-PROJ-1 | `.devvm/config.env` | Committed project settings over the site's (not its limits). | built; unit settings.sh | checkouts | devvm 1001-1005 |
| I-PROJ-2 | `provision.sh` | Runs once in a new machine as its user after packages; a failure fails `create`. | built; e2e | all backends | devvm 3110-3125 |
| I-PROJ-3 | `commands.sh` | `project_cmd_<name>` functions become `devvm <name>`, with helpers (`vm_run`, `vm_ssh`, `vm_git`, ...). | built; unit cli.sh | checkouts and stored definitions | devvm 1436-1460, 6581-6594 |
| I-PROJ-4 | Trust model stated | A checkout's `.devvm/` is code like a Makefile and runs unasked. | documented; built as stated | checkouts | README "Project configuration"; requirements N9 |

### FROM: a machine from a Git remote

| ID | Name | What it does | State | Scope | Source |
|---|---|---|---|---|---|
| I-FROM-1 | `-n VM create --from REMOTE` | Makes a machine from a remote's `.devvm/`, without a checkout here; the machine clones its work repo itself. | built; unit from_remote.sh; e2e lifecycle | libvirt, Podman, Docker | devvm 3244-3660 |
| I-FROM-2 | Trust question on the definition's content | Shows remote, owner, commit, files; asks once per content; a changed one shows the diff; `--trust-unread-definition`; `-y` never answers. | built; unit from_remote.sh | at a terminal | devvm 3573-3631 |
| I-FROM-3 | Remote content checked before it is shown | Only plain names, files and folders, ≤100 files, ≤1 MiB, UTF-8 text; written files checked by id. | built; unit from_remote.sh | all | devvm 3353-3393, 3672-3692 |
| I-FROM-4 | Remote forms restricted | https, ssh, USER@HOST:PATH, absolute path; others refused before git; network calls time-limited. | built; unit from_remote.sh | all | devvm 3283-3297, 3259-3264 |
| I-FROM-5 | Owner named, agent account flagged | Says whose the remote is; flags the agent account's fork. | built; unit from_remote.sh | GitHub addresses | devvm 3305-3338 |
| I-FROM-6 | Definition stored per machine | Later commands read only the stored copy; status shows remote and commit; destroy removes it. | built; unit from_remote.sh | remote machines | devvm 941-955, 983-995 |
| I-FROM-7 | `--commit`, `--work`, `--branch` | Choose the definition's commit and the work repo and branch separately. | built; unit from_remote.sh | all | devvm 3463-3534 |

### AGT: agent machines

| ID | Name | What it does | State | Scope | Source |
|---|---|---|---|---|---|
| I-AGT-1 | `create --agent --from` | A machine that holds nothing of yours: no shared folder, no forwarded agent, no git identity, no shared token. | built; unit agent_machine.sh; e2e lifecycle, containers | libvirt, Podman, Docker | devvm 4431-4450, 3031-3038 |
| I-AGT-2 | Mark kept outside the machine | libvirt metadata (container: label), read before any project file; fail closed. | built; unit agent_machine.sh | libvirt / containers | devvm 177-222, 333-346 |
| I-AGT-3 | Nothing half-made | A mark that cannot be written removes the VM, disk, host key; an unmarked one allows only status and destroy. | built; unit agent_machine.sh | libvirt | devvm 3788-3830, 1166-1180 |
| I-AGT-4 | Own host key per life | destroy removes it; create never reuses one. | built; unit agent_machine.sh | agent machines | devvm 4574-4580, 5266 |
| I-AGT-5 | Site default | `DEVVM_AGENT_DEFAULT=1` (asked by setup) makes `create --from` agent by default. | built; unit agent_machine.sh, setup.sh | site.env only | devvm 1030-1031, 3493-3499 |
| I-AGT-6 | `setup-dev` runs the site's enrolment | Fetches an exact commit on the host, unpacks root-owned in the machine, runs it with a fixed interface, token on stdin, output as ASCII, time limits. | built; unit enrolment.sh; e2e lifecycle | agent machines | devvm 6119-6351 |
| I-AGT-7 | Enrolment from options, kept per machine | `--enrol-*` win over site.env; values kept and shown by status. | built; unit enrolment.sh | agent machines | devvm 6134-6155, 6237-6243 |
| I-AGT-8 | Passphrase asked once | At a terminal, one ControlMaster for the run; without one, says `ssh-add`. | built; unit enrolment.sh; e2e (pty) | agent machines | devvm 6200-6220, 6290-6322 |
| I-AGT-9 | `add-work` | Clones another repository into the machine; status lists it; enrolment gets each checkout. | built; unit add_work.sh; e2e lifecycle | agent machines from a remote | devvm 3700-3786 |
| I-AGT-10 | Hints for tools that drive devvm | `DEVVM_NEXT_HINTS=0` drops "Next:" lines. | built; unit agent_machine.sh, add_work.sh | setup, create --agent, add-work | defaults.env 99-103 |

### CTR: machines in containers

| ID | Name | What it does | State | Scope | Source |
|---|---|---|---|---|---|
| I-CTR-1 | `--backend podman\|docker` | A container instead of a VM, fixed for its life; the same commands afterwards. | built; unit containers.sh (69); e2e containers | Podman, Docker | devvm 224-375, 3890-4366 |
| I-CTR-2 | One name space, one list | A name is unique across libvirt, Podman, Docker; `ls` shows BACKEND. | built; unit containers.sh | all | devvm 307-365, 3907-3945 |
| I-CTR-3 | Same provisioning | cloud-init from the same user-data, no systemd, tini/catatonit; host key seed removed. | built; unit devvm_start.sh, cloud_init.sh; e2e | Debian/Ubuntu/Rocky images, OCI references | container/; devvm 4094-4106 |
| I-CTR-4 | Network exposure limited | Podman on 127.0.0.1 only; Docker on its own network, no published port; FORWARD policy warning. | built; unit containers.sh | Podman / Docker | devvm 4235-4244, 4155-4167 |
| I-CTR-5 | No writable share where root is host root | Refused for Docker and rootful Podman unless Docker maps ids; start warns for older machines. | built; unit containers.sh | Docker, rootful Podman | devvm 2149-2205 |
| I-CTR-6 | Refusals with the way on | Snapshots, reset, save, test with reset, Docker inside: refused, naming `--backend libvirt`. | built; unit containers.sh | containers | devvm 1599-1607 |
| I-CTR-7 | GPU | `--gpu` gives all NVIDIA GPUs (Docker `--gpus all`, Podman CDI); host prerequisite checked first. | built; unit containers.sh (stubs); no e2e | Podman, Docker with NVIDIA Container Toolkit | devvm 4107-4132 |
| I-CTR-8 | Tools left out on purpose | `DEVVM_CONTAINER_TOOLS` skips a tool the user cannot reach. | built; unit containers.sh | site.env / environment | defaults.env 35-40 |
| I-CTR-9 | What containers widen | Shared kernel, Docker daemon as root, reachability per tool. | documented, not verified by test (README cites manual probes) | containers | README "Machines in containers" |

### CLI: conventions every command keeps

| ID | Name | What it does | State | Scope | Source |
|---|---|---|---|---|---|
| I-CLI-1 | Text from a machine shown as data | Printable ASCII only, control and bidi characters as `?`. | built; unit unpushed.sh, cp.sh, enrolment.sh | all | devvm 377-388 |
| I-CLI-2 | Questions fail without a terminal | Says how to skip (`-y`). | built; unit hints.sh | destroy, reset, test | devvm 390-400 |
| I-CLI-3 | Refuses arguments it does not take | Instead of ignoring them. | built; unit cli.sh | all | devvm 402-407 |
| I-CLI-4 | Error after the usage | An unknown command shows usage, then the error last. | built; unit cli.sh | all | devvm 6589-6593 |
| I-CLI-5 | Settings named where set | Messages name the file or environment a bad value came from. | built; unit image.sh, mounts.sh | all | devvm 914-929 |

### QA: how devvm itself is made (what a contributor or evaluator gets)

| ID | Name | What it does | State | Scope | Source |
|---|---|---|---|---|---|
| I-QA-1 | Test suite | Lint, 661 unit tests with stubs (about 20 s), e2e with real VMs and containers. | built | `tests/run.sh private\|lint\|unit\|e2e\|all` | tests/run.sh |
| I-QA-2 | CI on pull requests | lint+unit; unit on Debian 13, Ubuntu 22.04/26.04, Rocky 9/10 as non-root; e2e on Ubuntu 26.04 with guests debian:13, ubuntu:24.04, rocky:9; missing prerequisites fail. | built | pull requests and manual | .github/workflows/tests.yml |
| I-QA-3 | Pre-push hook with private-data check | Tokens, keys, private IPv4, a local denylist refused before publishing; then the tests. | built; unit private_data.sh | checkouts with the hook on | .githooks/pre-push; tools/check_private_data.py |
| I-QA-4 | Developed in its own VM | `.devvm/` turns a devvm VM into a devvm host with nested KVM. | built | devvm's repository | .devvm/ |
| I-QA-5 | Requirements and specification | Reasons and decisions per feature, with sources. | documented (reconstructed, agent-maintained) | — | design/ |

### Specified or proposed, not built

| ID | Name | State | Source |
|---|---|---|---|
| I-OPEN-1 | GPU for VMs (VFIO) | proposal, refused for now ("not built for now") | devvm 4402; requirements F16 |
| I-OPEN-2 | Help per command | proposal, deferred | spec open question 4 |
| I-OPEN-3 | `test --no-reset` skipping the push | lean accepted, not built (code pushes) | spec open question 1 |
| I-OPEN-4 | `create` checks `git status` works | open question | spec open question 3 |
| I-OPEN-5 | Bound on `cp` out of a machine | open question | spec open question 9 |
| I-OPEN-6 | `--gpu` by index | lean: not until a host has two | spec open question 11 |
| I-OPEN-7 | Trust question for a checkout's `.devvm/` | lean: not now | spec open question 7 |
| I-OPEN-8 | Request to libvirt to map ids | to be filed | requirements N10 |
| I-OPEN-9 | Shares as user on Rocky hosts, linger, restricted user namespaces | not tried | spec open question 12 |

## Changes per area

"Last changed": the last commit of `git log -L` on the area's main function(s) of `devvm`
(heuristic; `usage` could not be traced this way). "Introduced by": files, lines added/removed,
test files and test lines added in that commit. Reasons are quoted from the commit message;
issues cited there were not read. Authors per the list above: commits before 2026-12-08 are
the owner's account, later ones the bot account, except where noted.

| Area | Last changed | Introduced by (size) | Reason given |
|---|---|---|---|
| INST | `0e260b3` 2026-12-08 (`--version`); `b2b96c8` 2026-12-15 (help outside a repo) | `c071b47` 2026-11-03: 4 files +81 −12, no tests (tests came with `5baa2a1`) | "The command is named for what it does, not for its language." `--version`: "Fixes from a field test" (Refs uellue-bot/devvm#16, issue not read) |
| SET | `61a8dba` 2026-12-16 (setup); `2a7b092` 2026-12-15 (size question) | layered order and limits `00393ca` 2026-11-03: 8 files +346 −61, 5 test files +121; setup questions `433fce8`; size question `f8842b3` 9 files +316 −27, 4 test files +159 | `00393ca`: "Hallway test fixes: settings order and site limits"; requirements F10 quotes the owner: "an important point for a site is to set an upper limit for storage, CPU and RAM to not exhaust the host's resources." `2a7b092` Refs uellue-bot/werkstatt#114 (issue not read) |
| NAME | `e5b80b7` 2026-12-15 (ls); `583c118` 2026-11-04 (use) | `1b229a0` 2026-11-02: 6 files +433 −53, no tests ("Allow managing multiple VMs, by default one per git branch"); `use` `583c118` 6 files +271 −44, 2 test files +145 | `583c118`: "for a VM that outlives its branch"; requirements F1: a colleague read "disposable" and "one per branch" as short-lived [user, 2026-11-04] |
| HOST | `61a8dba` 2026-12-16 | `08a64cd` 2026-12-08: 10 files +510 −29, 5 test files +355; families `25c7d30` 11 files +357 −43, 6 test files +169 | `08a64cd`: "First use on a fresh host" (Refs uellue-bot/devvm#10); `25c7d30`: "Guests and hosts of each family" (Refs uellue-bot/devvm#28); issues not read |
| CRE | `16d685b` 2026-12-17 | `e11fd57` 2026-10-27: 6 files +266, no tests; wait+clean `b9afb11` 2 files +111 −23, no tests | `e11fd57`: "to run the deploy/ services and Docker-based tests isolated from the host"; `b9afb11`: with a passphrase key "it looked hung for about five minutes" |
| IMG | `05370d4` 2026-12-15 / `849843b` 2026-12-14 | `fef2820` 2026-12-12: 12 files +624 −64, 5 test files +357 | "the guest from a table of short names or a URL"; requirements quote the owner: "support both as a host and as a guest all supported stable versions of Debian, Ubuntu and Rocky … an option to insert a parameter or URL to specify the guest" |
| LIFE | `f9c3479` 2026-12-17 (stop) | `e11fd57` (start/stop/destroy); save `1f8991c` 2026-11-04: 6 files +341 −31, 2 test files +186; prune 7 days `c40a526` 4 files +41 −5, 1 test file +20 | `1f8991c`: "it frees RAM and CPUs and survives a host reboot" (user request 2026-11-04 per requirements F13); `c40a526`: "prune deleted an image that another checkout's devvm ... had just downloaded" |
| SNAP | `f9c3479` 2026-12-17 (reset) | `4ba05da` 2026-11-02 (reset works at all): 1 file +73 −15; management `cee2fca` 3 files +76 −3, 1 test file +13; unpushed `a69c447` 9 files +576 −23, 5 test files +362 | `cee2fca` (trailer: smaller model); requirements F7 quote: "I have now a dev2 since dev was taken too early"; `a69c447` Refs uellue-bot/devvm#6 (issue not read) |
| SHR | `f9c3479` 2026-12-17 | `c3df199` 2026-11-03: 4 files +356 −33, no tests; served as user `61a8dba` 2026-12-16: 12 files +1260 −84, 8 test files +699 | `c3df199`: "share the checkout with the VM, like devcontainers"; `61a8dba`: "root in a VM could leave setuid-root programs and device nodes in a writable shared folder (N10)"; the principal on uellue-bot/devvm#40 as quoted in devvm 2237: "LOVE IT! Please build like this." (issue not read). Followed by 8 review rounds (`b5d93ea` … `f9c3479`). |
| SSH | `05370d4` 2026-12-15; `b88a14f` 2026-12-15 | `d28c2d8` 2026-12-08: 10 files +560 −12, 5 test files +391 | Refs uellue-bot/devvm#4 (issue not read); requirements N1 quote the owner: "Make the state off, refused the default, and say how to enable when refused" |
| GIT | `ab04b59` 2026-12-15 (push --force) | `1b229a0` 2026-11-02 (no tests); `--force` `ab04b59` 5 files +55 −9, 1 test file +24 | `ab04b59`: "After an amend or rebase on the host, `push` could not update the VM's branch" |
| CP | `dea9441` 2026-12-08 | `4b2b2e2` 2026-12-08: 6 files +1514 −2, 2 test files +896 | "as docker cp does" (Refs uellue-bot/devvm#5, issue not read); requirements F14 quote the owner: "follow docker here, as far as practical / applicable" |
| TEST | `05370d4` 2026-12-15 | `5baa2a1` 2026-11-03: 13 files +740 −15, 9 test files +629 | none recorded beyond what it does ("exits with the tests' status"); requirements: "Test runner (human, script, CI)" scenario |
| DEV | `4d217cf` 2026-12-15 | token `be74a09` 2026-11-03: 4 files +60 −3, no tests; kaizen `fab53b7` 3 files +31 −5 (smaller model); companions `7e503af` 6 files +83 −8, 1 test file +8; parts `56b75ed` 9 files +570 −70, 3 test files +284 | requirements F11 quote: "logging in to claude over and over again was annoying"; "let's push it on people a bit unless they complain"; parts: "A user who wanted only the git identity had no way to ask for it." (Refs modama-rdm/devvm#16, uellue-bot/devvm#39; issues not read) |
| PROJ | `8d96122` era; dispatch unchanged since | `8d96122` 2026-11-02: 5 files +331 −289, no tests | "so that it can be used for other projects ... and later be split into its own repository" |
| FROM | `05370d4` 2026-12-15 | `ea69005` 2026-12-08: 6 files +1566 −41, 2 test files +811 | Refs uellue-bot/devvm#3 (issue not read); requirements N9 quote the owner: "Maybe instead add a 'do you trust this folder / remote' question like Claude does it?" |
| AGT | `e36f7d5` 2026-12-15 (setup-dev agent) | `433fce8` 2026-12-08: 12 files +2939 −124, 8 test files +1870; add-work `203cc68` 6 files +437 −2, 2 test files +273 | Refs uellue-bot/devvm#7 (issue not read); requirements F15 quote the principal: "That sounds like agood idea!"; add-work: "Command to add another upstream and fork to a VM since that happens quite often" |
| CTR | `05370d4` / `f0a4ef0` 2026-12-15 | `05370d4` 2026-12-15 (owner's account, co-authored by bot and model): 20 files +3398 −144, 11 test files +1748 | Refs uellue-bot/devvm#29, uellue-bot/werkstatt#108 (issues not read); requirements F16 quote: "A switch specified in `create` for werkstatt and devvm, and after that it works the same" |
| CLI | `00393ca` 2026-11-03, then spread | `00393ca`: 8 files +346 −61, 5 test files +121; `2649ab5` 7 files +142 −25, 3 test files +88 | `2649ab5`: "a developer who skims the README and then follows only what devvm prints"; requirements N5 "(from the hallway test)" |
| QA | `81cb6a7` 2026-12-09; CI `69f6307` 2026-12-14 (owner, no tests) | `5baa2a1` (suite); CI `e71de32` 1 file +58 (smaller model); checks `81cb6a7` 13 files +700 −25, 7 test files +386 | `81cb6a7`: "tests/run.sh (lint and unit) took 118 s"; requirements quote the owner: "The checks as in Werkstatt ... Similar goals." (Refs uellue-bot/werkstatt#86, not read) |

## Differences between text and code

| # | Text says | Code / test says |
|---|---|---|
| D1 | README "Usage": `devvm --help` outside a git repository "fails with 'Not in a git repository, no default VM' (a known defect)". | Fixed: help needs no repository (devvm 828-830, 1094; commit `b2b96c8`; unit cli.sh `help_outside_a_git_repository`). |
| D2 | README "Configuration": at create's size question "anything but `y` makes nothing". | Enter, `y`, `Y`, `yes` make it; prompt is `[Y/n]` (devvm 1700-1707; `2a7b092`; unit create.sh `create_at_a_terminal_makes_the_vm_on_enter`). |
| D3 | README "Developing devvm": `shellcheck` is optional, "tests that need them are skipped"; requirements N7 likewise. | `tests/lint.sh` exits 1 when shellcheck is missing, so the default `tests/run.sh` fails (lint.sh 5). Only python3-yaml tests skip. |
| D4 | README "Prerequisites": Ubuntu 22.04 hosts "are supported". | Requirements: "Ubuntu 22.04 as a host only in unit tests in a container, not with VMs"; README itself: "22.04 not tried" for snapshots; no e2e on 22.04. |
| D5 | `devvm init` writes "# Debian packages installed in the VM". | Packages are the guest family's own names (defaults.env 51-56); three families. Comment inside the code is out of date. |
| D6 | spec.md header "as of 2026-11-04". | Edited until 2026-12-17 (`f9c3479`); content covers containers, shares as user. |
| D7 | README "Shared folders": status lines show "served as you, running (pid N)". | Matches; additionally `status` names a stopped virtiofsd and a missing one (devvm 2953-2963), not in the README. |
| D8 | README "Machines in containers": `DEVVM_BACKEND` from site.env, project's config.env or environment. | For `create --from`, a remote's `.devvm/` cannot choose the backend: it is taken from the option or the site/environment and recorded (devvm 3500-3504). README silent on that. |
| D9 | `devvm --version` and README speak of `werkstatt-update`. | devvm reads `refs/werkstatt-update/release` of another tool; without Werkstatt it falls back to `origin/stable` (devvm 806-817). A reader without Werkstatt meets an unknown name. |
| D10 | guest/setup-dev.sh line 9-10 cites `uellue-bot/devvm#39` as the parts' source; requirements F11 states "none is off by default". | Matches code (all parts by default). No difference in behaviour; noted for completeness. |

## Counts

Rows per area (inventory rows, without I-OPEN): INST 6, SET 11, NAME 8, HOST 7, CRE 16, IMG 8,
LIFE 9, SNAP 6, SHR 14, SSH 7, GIT 3, CP 4, TEST 4, DEV 5, PROJ 4, FROM 7, AGT 10, CTR 9,
CLI 5, QA 5 = 148; I-OPEN 9.

Per state: built 140 (of which accepted limitations 4: I-NAME-8, I-SHR-11, I-SHR-12,
I-CP-4); documented, not verified 4 (I-HOST-6 for 22.04 VMs, I-HOST-7, I-CTR-9, I-SHR-14
as a consequence stated only in text); documented and built as stated 2 (I-PROJ-4, I-QA-5);
built without e2e and only with stubs: I-CTR-7 (GPU); proposals / not built 9 (I-OPEN).

Per scope (first word of the scope cell, counted with grep): "all" 32 rows; "all backends"
or "libvirt, Podman, Docker" 10; libvirt only 17 (snapshots, reset, save, clock, network,
image URLs); devvm-served shares 3; containers or one container tool about 10; agent
machines 4 (plus agent-only rows scoped "all" within the AGT area); ordinary machines 4;
the remaining ~68 hold for a named variant each (a host family or host feature, a terminal,
shared or unshared checkout, a setting's source, a remote origin).

## Variants found, per axis

- **Backend:** libvirt (default), podman, docker (`--backend`, `DEVVM_BACKEND`; fixed for life).
- **Kind:** ordinary, agent (`--agent`/`--no-agent`, `DEVVM_AGENT_DEFAULT`); unmarked-agent state.
- **Origin:** checkout, remote (`--from`, `--commit`, `--work`, `--branch`).
- **Workspace:** shared (`DEVVM_SHARE_WORKSPACE=1`), push/fetch (`0`), cloned in the machine (remote).
- **Who serves shares:** devvm's virtiofsd as user; libvirt as root (warning); session libvirt
  (as user, no warning); container bind mounts (rootless Podman mapped; Docker / rootful
  Podman: writable refused unless Docker maps ids).
- **Guest image:** six short names; URL with `family=debian|ubuntu|el`; OCI reference (containers).
- **Guest family:** debian, ubuntu, el (packages, admin group `sudo`/`wheel`, Docker source,
  restart, setup-dev package tool; Rocky 10 lacks Xvfb/xdotool; container init tini/catatonit).
- **Host family:** debian, ubuntu (22.04 own install line), el (QEMU user `qemu`, socket
  units, SELinux hint), other (Debian line).
- **Host features at run time:** AppArmor af_unix mediation; SELinux enforcing; QEMU live
  snapshot with vhost-user; virtiofsd version; NFS/CIFS pool; ACL support; FORWARD policy;
  NVIDIA runtime / CDI spec; `needs-restarting`.
- **libvirt URI:** `qemu:///system` (default) or another (`DEVVM_LIBVIRT_URI`).
- **Run as:** user in `libvirt` group; under sudo; root.
- **Backend availability:** installed and answering; not installed; installed, not answering;
  left out by `DEVVM_CONTAINER_TOOLS`; libvirt missing or not running.
- **setup-dev parts:** git, screenshots, claude, kaizen, mattpocock, openspec; `default`, `all`.
- **Claude token:** none; `DEVVM_CLAUDE_TOKEN_FILE` (ordinary); `--claude-token-file` (agent).
- **Enrolment source:** options > stored per machine > site.env.
- **SSH key:** no passphrase; in an agent; passphrase at a terminal; passphrase without one.
- **GPU:** Docker (`--gpus all`), Podman (CDI), refused on libvirt.
- **Interactivity:** terminal or not (size question, trust question, confirmations).
- **Switches:** `DEVVM_NEXT_HINTS`, `DEVVM_APPARMOR_CHECK`, `DEVVM_SSH_FORWARD_AGENT`, `DEVVM_MAX_*`.
- **Version:** clone on a branch, at a fixed tag/commit; release or candidate.
- **Entry points / registries:** `devvm` command; `install.sh`; `tools/image-entry`;
  `project_cmd_*` in `.devvm/commands.sh` with `PROJECT_USAGE`; `.devvm/provision.sh`;
  `container/devvm-start`; `guest/setup-dev.sh`; test suites `private lint unit e2e all`.
- **Settings files:** `defaults.env`, `~/.config/devvm/site.env`, `.devvm/config.env`,
  environment; `trusted-definitions`; pool's `definitions.git`, `<vm>.definition/`,
  `<vm>.shares`, locks.
- **CI matrix:** lint-unit (ubuntu-24.04); unit-hosts (debian:13, ubuntu:22.04, ubuntu:26.04,
  rocky 9, rocky 10 containers, non-root); e2e (ubuntu-26.04 runner; guests debian:13,
  ubuntu:24.04, rocky:9).
- **Optional dependencies:** Podman, Docker, NVIDIA Container Toolkit, virtiofsd (for shares);
  for tests: python3-yaml (skips), cloud-init, `script`, `unshare` (skip), shellcheck (lint
  fails without it, see D3).
