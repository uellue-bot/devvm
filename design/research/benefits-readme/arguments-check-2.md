# Check of the arguments (step 8)

Checked rows A1 to A35 of `arguments.md` and its list of events against the code of the worktree
(`devvm`, `guest/setup-dev.sh`, `container/`, `cloud-init/user-data.tmpl`, `defaults.env`, `images`,
`install.sh`), with `readers.md`, `inventory.md` and `spares.md` as pointers only. Not reviewed by a
person. Sources are `file:line` of the worktree at f9c3479; `devvm:N` is the script.

Read in full: `devvm` 1-620, 700-2420, 2936-3255, 3459-3670, 3791-3833, 3894-3947, 4100-4780,
4786-5475, 5550-5680, 5990-6045, 6056-6595; the other files whole. Not read: `devvm` 2420-2935
(the shares' start, stop and the switch of older VMs), 3256-3458, 3671-3790 (`add-work`),
5476-5549 (`ls`), 5681-5989 (`cp`'s rules); rows that rest on them say so. Run: `./devvm --help`;
`tests/run.sh unit` (661 passed, 0 failed, 0 skipped; here the user is in the group libvirt).
Nothing was created or started.

"true": yes, or doubt. "recognised": whether the row's reader would take the situation as theirs
(yes, unclear, no); where the readers differ, each is named. The columns compelling and relevance
stay empty: no row is marked "ranked".

| id | true | recognised | duplicate-of | compelling | relevance | note |
|---|---|---|---|---|---|---|
| A1 | doubt | yes | | | | Names differing only in punctuation coincide; none on a detached HEAD |
| A2 | doubt | yes | | | | Docker with mapped ids also counts; old virtiofsd leaves a setuid path |
| A3 | yes | yes | | | | The line counts from any settings layer, not site.env alone |
| A4 | doubt | yes | A2 (for R2) | | | Scope: Docker's packages are left out and said, not refused |
| A5 | yes | yes | | | | A host uid below 1000 becomes 1000 in the machine |
| A6 | doubt | yes | | | | Limits are per machine, per user's site.env; the environment sets them |
| A7 | doubt | yes | | | | Refused on a running VM with a share on some hosts |
| A8 | doubt | yes | | | | ssh asks, per connection; time-limited connections cannot ask |
| A9 | doubt | yes | | | | Plain Docker refuses the default shared checkout; Docker inside not "refused" |
| A10 | yes | yes | | | | Containers take an OCI reference where VMs take a URL |
| A11 | doubt | R8 yes; R6 unclear | | | | First time the files are listed, not shown; one option skips reading |
| A12 | yes | R4, R8 yes; R2 unclear | | | | Holds for devvm's connections; the user's own ssh is theirs |
| A13 | doubt | yes | | | | Scope omits qemu:///session: neither arranged by devvm nor warned |
| A14 | yes | yes | A1 (keeping it across branches) | | | `save` is refused for containers with what to do |
| A15 | yes | yes | | | | No options, no `~`; relative paths start in the home folder |
| A16 | doubt | yes | | | | "Nothing": a public key, uid, and a token by option go in |
| A17 | yes | yes | | | | `install.sh` names the next step only before the first `setup` |
| A18 | doubt | yes | A12 (the forwarding half) | | | "Cannot" is by default: `-A` by site, mounts, the checkout's git config |
| A19 | doubt | unclear | A17 (hints in order) | | | curl and python3 are used, neither checked nor named |
| A20 | yes | unclear | | | | The checksum is devvm's table's; containers use an updated tag |
| A21 | doubt | unclear | | | | A Docker that does not work is said, `create` still succeeds |
| A22 | yes | yes | | | | Checked on devvm's connections; an ordinary machine's key outlives `destroy` |
| A23 | doubt | yes | | | | Shared checkout not reverted; "clean" missing on some hosts |
| A24 | yes | unclear | | | | Not with `--no-wait`; the log's last 30 lines |
| A25 | yes | unclear | | | | Without a terminal the values are taken and said |
| A26 | doubt | yes | | | | Unshared: home folder until the first push made the checkout |
| A27 | yes | yes | | | | `prune` keeps images changed in the last 7 days |
| A28 | doubt | R9 yes; R2 unclear | | | | The machine is found by name alone; no owner is checked |
| A29 | yes | yes | | | | Matches the code; the GPU test claim was not checked |
| A30 | yes | yes | A5 (the first sentence, for R2) | | | `push` and `fetch` need a checkout; not for machines from a remote |
| A31 | doubt | yes | A16 (the cloning) | | | Clone is without credentials; devvm places none for pushing |
| A32 | yes | yes | | | | Needs `DEVVM_TEST_COMMAND`; a project's own `test` wins |
| A33 | yes | yes | | | | A machine from a remote reads its stored definition instead |
| A34 | yes | yes | | | | Rocky 10 lacks Xvfb and xdotool, said by the script |
| A35 | yes | yes | | | | 661 passed here; CI's jobs run on runners, not in devvm machines |

## Doubts, each with its source and a corrected wording

- **A1** `devvm:1073` (every character of the branch that is no letter or digit becomes `-`),
  `devvm:1092-1103` (no default machine on a detached HEAD or outside a repository). Wording: "A
  machine is named after the project and the branch, so each worktree gets its own without naming
  it; branch names that differ only in punctuation name the same machine, and a detached HEAD has
  none."
- **A2** `devvm:2161-2166` (Docker also maps root away when it runs rootless or with userns-remap,
  not rootless Podman only), `devvm:2206-2227` (a VM whose shares libvirt serves as root: root in
  the VM can leave a setuid-root program in a writable shared folder), `devvm:4220-4230`. Scope:
  "VM: its own kernel, Docker inside; with a writable shared folder see A13. Container: root of the
  machine is not root of the host with rootless Podman, rootless Docker or Docker with
  userns-remap; no Docker inside."
- **A4** `devvm:4220-4230` (`create` goes on and prints "left out ... Docker inside a container is
  not offered"; only `@docker`, `docker.io`, `docker-compose`, `docker-compose-v2`, `docker-buildx`
  are filtered). Scope: "VM; in a container, Docker's packages are left out and `create` says so."
- **A6** `defaults.env:15-19` ("Upper limits per VM"; "Only site.env and the environment can set
  them"), `devvm:173` (site.env is the invoking user's own file), `devvm:999-1007` (the site's
  values are restored after the project's file, then the environment is applied), `devvm:1632-1646`,
  `devvm:4215-4217`. Wording: "A user's site settings set upper limits for the CPUs, memory and
  disk of each machine, which a project's `config.env` cannot raise; the limit is per machine, not
  a sum, each user has a site file of their own, and the environment can set the limits too."
- **A7** `devvm:4866-4883` (where QEMU and virtiofsd lack vhost-user's migration support, a
  snapshot of a running VM with a shared folder is refused), `devvm:4842-4851` (`-u` deletes the old
  snapshot before it takes the new one, so there the old one is gone: "Old snapshot ... was deleted,
  but creating the new one failed"). Scope: "VM; on a host whose QEMU cannot snapshot a running VM
  with a shared folder (Ubuntu 24.04's, by the code's comment), stop the VM first."
- **A8** `devvm:4723-4725` and `devvm:5347-5348` (ssh asks; devvm says so and names `ssh-add`),
  `devvm:1426` (no shared connection, so each connection asks again), `devvm:4992` with
  `devvm:6200-6202` and `devvm:6341-6343` (a connection under `timeout` is out of the terminal's
  foreground and cannot ask: `reset`'s look for unpushed work runs so), `devvm:6211-6219` (only
  `setup-dev` on an agent machine opens one connection for the whole run, and only at a terminal).
  Wording: "With a key that needs a passphrase and no ssh-agent, ssh asks at the terminal for each
  connection and devvm says when; `setup-dev` on an agent machine asks once; `reset` cannot look for
  unpushed work with such a key, and nothing can ask without a terminal."
- **A9** `devvm:4200-4206` with `devvm:2159-2166` (with Docker that maps no ids, or Podman as root,
  a writable shared folder is refused: a plain `create --backend docker` in a checkout stops unless
  `DEVVM_SHARE_WORKSPACE=0`), `devvm:4227-4229` (Docker inside is left out with one line, not
  refused with advice), `devvm:4403-4406`, `devvm:1231` (a URL image is for VMs, an OCI reference
  for containers). Scope: "containers; snapshots, `reset`, `save` and `test` with a reset are
  refused, each with what to do instead; Docker's packages are left out; a writable shared folder
  needs rootless Podman or a Docker that maps ids (A13)."
- **A11** `devvm:3620-3622` (a definition seen for the first time: its files are listed with their
  sizes and the command that prints them; the content is not printed), `devvm:3605-3618` (a changed
  one: the difference is shown, possibly cut), `devvm:3588-3590` (`--trust-unread-definition`),
  `devvm:3584-3585` (no `.devvm/`: no question). Wording: "A remote repository's machine definition
  runs on the workstation only after the person said they trust exactly that content: its files are
  listed with the command to read them, a changed one is shown as a difference, and one option
  trusts it unread."
- **A13** `devvm:2216-2220` (the warning only on `qemu:///system`), `devvm:2247-2263` (devvm serves
  the shares itself only on `qemu:///system`), `devvm:2946-2947` ("served by libvirt as you").
  Scope, added: "on another libvirt, such as `qemu:///session`, libvirt serves the shares as the
  user; devvm arranges nothing there and does not warn"; and "devvm run as root: a warning"
  (`devvm:2259`). The part "arranged" rests on `devvm:2517` (`--translate-uid`), in a stretch of
  the script not read in full.
- **A16** `cloud-init/user-data.tmpl:14-21` and `devvm:1110-1113` (the person's public key and uid
  and gid go into every machine), `devvm:6176-6183` and `devvm:6279-6281` (`setup-dev
  --claude-token-file FILE` sends a token from a file of the workstation), `devvm:2041-2047` (a
  host folder in `DEVVM_MOUNTS` is refused), `devvm:3031-3038` (no git identity). Wording: "An
  agent machine gets no folder of the workstation, no forwarded agent and none of the person's git
  identity; a Claude token only when one is named for it."
- **A18** `devvm:1864-1881` (`ssh -A` forwards the agent where site.env allows it), `devvm:2041-2064`
  with `devvm:1975-1977` (a project's `DEVVM_MOUNTS` can share any host folder, `${localEnv:HOME}`
  included), `devvm:1992-2003` (the shared checkout brings its `.git/config`, and a linked
  worktree's common git folder). Wording: "devvm places none of the workstation's SSH keys or git
  login in the machine and forwards none"; scope, added: "unless site.env allows `ssh -A`; host
  folders named in `DEVVM_MOUNTS` and whatever the shared checkout holds are in the machine."
- **A19** `devvm:116-124` (checked: `virsh`, `virt-install`, `qemu-img`, `setfacl`, the group
  libvirt), `devvm:1324` (`create` downloads with `curl`), `devvm:5568-5569` (`prune` runs
  `python3`): neither is checked or in the install line (`devvm:65-75`); `devvm:4509-4513`
  (virtiofsd is named only when a create shares a folder). The second sentence, about libvirt's own
  documentation, is no statement the code can bear out. Wording: "devvm names the virtualisation
  packages to install for the host at hand, in the order to do it; curl and python3 it expects to
  be there."
- **A21** `devvm:4734-4737` (after cloud-init, a Docker that does not answer prints "Docker is
  installed but not working" and `wait` still succeeds), `devvm:4631-4634` (`--no-wait`),
  `defaults.env:56` (Docker comes with the default `DEVVM_PACKAGES`). Wording: "`create` installs
  `sudo` rights and Docker and waits until that is done, shows Docker's version or says that it does
  not work; nobody writes the machine's first-boot configuration."
- **A23** `devvm:5095` (the revert is of the VM's snapshot), `devvm:1992-1995` and `devvm:4923-4924`
  (the shared checkout is the host's folder, and the look for unpushed work skips it),
  `devvm:4886-4897` (where QEMU refuses the live snapshot, `create` ends without "clean"),
  `devvm:5052-5056` (it asks only when something was found or it could not look). Wording: "The
  machine's own disk returns to its fresh state with one command, and `reset` first lists work in
  the machine that would be lost and asks; the shared checkout and other shared folders are not
  reverted." Scope, added: "on a host whose QEMU cannot snapshot a running VM with a shared folder,
  `create` leaves no `clean`."
- **A26** `devvm:1991` and `devvm:1808` (the login changes into the workspace only if the folder
  exists: in an unshared machine `~/REPO` is made by the first `push`, `devvm:5642`). Scope: "all;
  an unshared machine before its first `push` starts in the home folder."
- **A28** `devvm:1073` and `devvm:734` (the name is the repository's name and the branch),
  `devvm:1579-1585` and `devvm:4477-4479` (a machine is looked up by name in the one libvirt; no
  owner is recorded or checked). Wording: "A command acts on the machine named after the checkout's
  project and branch unless told otherwise, and `ls` marks it; two users with the same project and
  branch name the same machine." `ls` (`devvm:5476-5549`) was not read.
- **A31** `devvm:4643-4651` (the clone runs "without credentials": no forwarded agent, no prompt),
  `devvm:4661-4670` (a failed clone leaves the machine without a checkout), `devvm:5604-5606` (the
  only word on pushing is a message). Nothing in the code gives such a machine credentials; on an
  agent machine that is the site's enrolment's to do (`devvm:6119-6121`). Wording: "A machine made
  from a Git remote needs no checkout on the workstation: it clones its repository itself, which
  must be readable without credentials; to push from inside, the person or the site's enrolment
  gives it credentials of its own."

## Events and open rows

- **E1** confirmed: `devvm:460-467` (setup stops, "Nothing was written", `devvm:434-438`), the fix
  named by `devvm:149-159`. Only on a host without Podman or Docker (E1b).
- **E2** confirmed as the code's path: `devvm:459` (the offered pool `/var/lib/libvirt/images/devvm`),
  `devvm:541-545` (stops and names `sudo install -d -o USER POOL`). That the user cannot make the
  folder is the host's permissions, not the code.
- **E1b** confirmed: `devvm:461-463` (goes on, pool in `~/.local/state/devvm`), `devvm:572-575` and
  `devvm:590` ("Next: ... create --backend TOOL", Podman before Docker by `devvm:230`). The
  condition is any missing prerequisite of libvirt (`devvm:116-124`) with a tool installed
  (`devvm:367-375`).
- **E3** confirmed: `devvm:472-475` and `devvm:501-509` (Enter is yes on a first run, with no
  site.env yet), `devvm:4444-4448` (plain `create` refuses and names `--no-agent`).
- **E4** confirmed: `devvm:2379-2380` (the condition), `devvm:2396-2403` (the two `sudo` lines);
  `share_aa_file` is used only to print them (`devvm:2353`, `2399`, `2400`), so no command removes
  the rule. Only for a VM with a shared folder that devvm serves (`devvm:4516-4519`);
  `DEVVM_APPARMOR_CHECK=0` skips it (`devvm:2378`).
- **E5 / S9** confirmed: `devvm:1992-1995` (the checkout shared writable, `.git` in it),
  `devvm:1998-2003` (a linked worktree's common git folder too), `devvm:2082` (prints "writable");
  the word "hooks" occurs nowhere in `devvm`.
- **E6** confirmed: `devvm:5260-5266` (VM), `devvm:4343-4344` (container), help `devvm:1534-1535`.
- **S11** confirmed for VMs: `defaults.env:43`, `devvm:4606` and `devvm:3227-3241` (libvirt's
  network, started if needed; no rule of devvm's). Containers differ: Podman publishes sshd on
  127.0.0.1 only (`devvm:4243`); Docker gets a network of its own without traffic between
  containers and no published port, with a warning when the host's FORWARD policy is not DROP
  (`devvm:4159-4166`, `devvm:4290`). What a machine reaches outward is limited nowhere.
- **S12** confirmed: `devvm:5095` (reverts the VM's snapshot only), `devvm:1995` (the checkout is a
  folder of the host), `devvm:4923-4924`; the help says nothing of it (`devvm:1526-1528`).
