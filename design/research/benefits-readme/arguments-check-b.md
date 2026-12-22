# Check of the arguments (step 8): devvm's README

Not reviewed by a person. Written by a sub-agent in the agent machine `werkstatt-dev`, on
branch `why-b`, 2026-12-18.

## For people: the result in short

- 36 rows checked (P1 to P31, L1 to L5) against the code. 19 are borne out, 17 are doubted:
  P1, P2, P4, P5, P6, P7, P9, P10, P15, P18, P22, P23, P26, P28, P31, L2, L4.
- The doubts that change what a reader would do: P1 (the machine also reaches the network),
  P10 (machines of linked worktrees share one writable git directory), P15 (devvm gives an
  agent machine no account of its own), P23 (the limits are per user and the environment
  overrides them), P31 (only some text from a machine is filtered).
- Most other doubts are a default or one variant stated for the whole product: Docker refuses
  the default shared checkout (P5, P7), a host with an older virtiofsd gets no snapshot
  "clean" at `create` (P2, P6), `devvm setup` comes before `devvm create` (P2).
- Three rows describe the way by hand in words the first reader does not know (P17, P19,
  P20): that reader would not recognise the situation as theirs. For 14 more rows it is
  unclear, mostly for the same reason (P2, P21, P22, P24) or because the row names two
  readers and only one would recognise it (P7, P14, P23, P31).
- Five rows repeat an earlier one for the same reader: P14, P19, P20, P21, P25.
- The columns compelling and relevance are empty on purpose.

Everything below is the part for agents.

## What was read and run

- Read: `arguments.md`, `readers.md` (its section "After the round" taken over the rest),
  `inventory.md`, `spares.md`; `defaults.env`, `images`, `cloud-init/user-data.tmpl`; of
  `devvm` the lines cited below; of `install.sh` lines 36 to 48, of `guest/setup-dev.sh`
  lines 17 to 20, of `container/Containerfile` its install lines (found with `grep`).
  `why.md` was not opened. `README.md` was not read.
- Run in `/home/dev/devvm/.worktrees/why-b`: `./devvm --help` (exit 0). No machine or
  container was made; the unit tests were not run.
- Not checked against code, since they are not devvm's: what a devcontainer or libvirt by
  hand asks of a person (P17 to P22, first halves). Those halves rest on `spares.md`, which
  says of itself that it was counted on paper.
- "true" judges the argument together with its scope column: a limit that the scope column
  states is not a doubt.

## The table

| id | true | recognised | duplicate-of | compelling | relevance | note |
|---|---|---|---|---|---|---|
| P1 | doubt | yes | | | | Network, opted-in token and allowed `ssh -A` also reach out |
| P2 | doubt | unclear | | | | `setup` comes first; no "clean" on some hosts; contrast in unknown words |
| P3 | yes | yes | | | | Without the token file, one login at claude's first start |
| P4 | doubt | unclear | | | | Names only from checkouts; `ls` sees what the person's tools show |
| P5 | doubt | unclear | | | | Docker refuses the default writable shared checkout |
| P6 | doubt | yes | | | | Where `create` took no "clean", `reset` has nothing to return to |
| P7 | doubt | unclear | | | | Plain `create --backend docker` in a checkout is refused; R2 lacks the words |
| P8 | yes | yes | | | | Prerequisite needs root once; untried on real hardware, as the scope says |
| P9 | doubt | yes | | | | `setup` asks again after each stop; its prompt uses virtualisation terms |
| P10 | doubt | yes | | | | Linked worktrees' machines share one writable git directory |
| P11 | yes | yes | | | | |
| P12 | yes | yes | | | | |
| P13 | yes | yes | | | | Shows file names and sizes; not asked again for trusted content |
| P14 | yes | unclear | P1 | | | P1's mechanism for R2; R2 may not know agent forwarding |
| P15 | doubt | yes | | | | devvm makes no account for the agent; the enrolment does |
| P16 | yes | unclear | | | | Holds while `DEVVM_MOUNTS` names no host folder; R6 comes for `push` |
| P17 | yes | no | | | | R2 never shared a folder into a machine |
| P18 | doubt | unclear | | | | Root is needed once; what group `libvirt` grants is unsaid |
| P19 | yes | no | P9 | | | Install and group line are P9's; R2 never did it by hand |
| P20 | yes | no | P2 | | | Made of words R2 does not know |
| P21 | yes | unclear | P5 | | | Same mechanism as P5; waiting is P2's |
| P22 | doubt | unclear | | | | `destroy` prints what it removed; what it keeps is in the help |
| P23 | doubt | unclear | | | | Limits are per user; the environment overrides them; R9 yes, R2 unclear |
| P24 | yes | unclear | | | | R5 yes; R2 does not know "kernel", "capability" |
| P25 | yes | yes | P8 | | | GPU part is P8's, group part P18's, for the same reader |
| P26 | doubt | unclear | | | | Container images not dated; packages not pinned; reader not on record |
| P27 | yes | yes | | | | Asks before the reset unless `-y`; needs `DEVVM_TEST_COMMAND` |
| P28 | doubt | yes | | | | Same settings, not the same machine: site, environment, packages differ |
| P29 | yes | yes | | | | |
| P30 | yes | yes | | | | |
| P31 | doubt | unclear | | | | Only devvm's own reports are filtered; R8 yes, R2 unclear |
| L1 | yes | yes | | | | Docker without id mapping refuses the writable share instead |
| L2 | doubt | unclear | | | | Docker can run rootless, and devvm recognises it |
| L3 | yes | yes | | | | |
| L4 | doubt | yes | | | | Only on hosts with libvirt; container-only hosts get a home folder |
| L5 | yes | yes | | | | |

## The rows doubted

Each with the claim as worded, what the code gives, the source and a corrected wording.

### P1

- **Claim:** "in a devvm machine it reaches the machine, and of the workstation only the
  folders shared into it."
- **Code:** true for files. Three things besides shared folders pass: (a) the network: a VM
  is attached to libvirt's network `default` and nothing in `devvm` limits what it reaches
  there (`defaults.env:43`, `devvm:4606`), so services of the workstation and of the local
  network stay in reach; (b) an opted-in Claude token is sent into the machine
  (`devvm:6533-6534`; `defaults.env:83`: "Anything running in the VM can then use the
  token"); (c) where the site allows it, `devvm ssh -A` forwards the SSH agent with a warning
  (`devvm:1880-1881`). The row's own mechanism cell names (b) and (c) through I87 and I83;
  the argument's sentence does not.
- **Corrected:** "in a devvm machine it reaches the machine's own files and, of the
  workstation's files, only the folders shared into it; none of the person's keys or
  credentials go in unless the person opts in. The machine still reaches the network."

### P2

- **Claim:** "One command, `devvm create`, makes the machine ready to log in to", and in the
  mechanism "takes the snapshot 'clean'".
- **Code:** without the site's settings every command but help stops with "Missing …
  site.env, run: devvm setup" (`devvm:876-884`); `setup` asks three to four questions
  (`devvm:482-517`). At `create` the size is asked and confirmed at a terminal
  (`devvm:1681-1707`). Where QEMU cannot snapshot a running VM with a shared folder, `create`
  ends "ready, but without the snapshot 'clean'" (`devvm:4886-4898`; the comment at
  `devvm:4859-4861` names Ubuntu 24.04's QEMU). The scope column states the limits for
  containers, not these.
- **Corrected:** "After `devvm setup`, run once per workstation, one command, `devvm
  create`, makes the machine ready to log in to …; on a host whose QEMU cannot snapshot a
  running VM with a shared folder, it says how to take 'clean' with the VM off."

### P4

- **Claim:** "Machines have names … made of the repository and the branch; `devvm ls` lists
  every machine on the computer … So nobody has to pick their own out of a list of ids, or
  risks stopping someone else's."
- **Code:** the name comes from the branch only for a machine made from a checkout with a
  branch (`devvm:1070-1074`); `create --from`, a detached HEAD and a folder outside a
  repository need `-n NAME` (`devvm:1092-1103`). Branches that differ only in
  non-alphanumeric characters get one name (`devvm:1073`). `ls` lists the domains of the one
  libvirt connection in the settings (`devvm:5466`) and the containers labelled as devvm's
  that the person's own Podman and Docker show (`devvm:239-241`, `5490-5506`): another
  user's rootless Podman machines are not in that answer. With `-n NAME` a command acts on
  any listed machine, also someone else's on the system libvirt (`devvm:1081-1082`): the
  risk is lowered by the default and the mark, not removed.
- **Corrected:** "A machine made from a checkout is named after the repository and the
  branch; `devvm ls` lists the machines devvm can see, the VMs of every user on the system
  libvirt included, and marks the one of this checkout; every command acts on that one
  unless `-n` names another."

### P5

- **Claim:** "the checkout is in the machine at `/workspaces/<folder>`", scope "machines
  made from a checkout, by default".
- **Code:** with Docker that does not map ids (its usual set-up) `create` refuses a writable
  shared folder and makes nothing (`devvm:4200-4205`, `2191-2204`); the same for Podman run
  as root (`devvm:2168-2172`). The default share is writable (`defaults.env:67`), so the
  default does not hold for the backend docker.
- **Corrected scope:** "the shared checkout: machines made from a checkout, by default, in a
  VM and in rootless Podman; Docker refuses it and names `DEVVM_SHARE_WORKSPACE=0` or
  `--backend podman`".

### P6

- **Claim:** "After an agent has changed the system, `devvm reset` returns the machine to
  the snapshot 'clean', and first lists work in it that is not pushed."
- **Code:** `reset` reverts to a snapshot that exists; on a host where `create` could not
  take "clean" (see P2; `devvm:4886-4898`) there is none until the person takes it with the
  VM off (`devvm:4877-4881`). The list of unpushed work covers the repositories directly in
  the VM user's home folder (help text of `reset`: "in the repositories of its home
  folder"; inventory I63, I66, not re-read in the code).
- **Corrected:** "… `devvm reset` returns a VM to the snapshot 'clean' that `create` took
  (on some hosts it has to be taken by hand first, as `create` then says), and first lists
  unpushed work in the repositories of the machine's home folder."

### P7

- **Claim:** "`create --backend podman` or `docker` makes the machine a container, and
  afterwards the same commands work." Scope: "what a container refuses (snapshots, `reset`,
  `save`, Docker inside) it says".
- **Code:** besides the four refusals named, `create --backend docker` in a checkout with
  the default settings is refused: the writable shared checkout is not allowed where root of
  the container is root of the workstation (`devvm:4200-4205`, `2159-2166`, `2191-2204`).
  `test` without `--no-reset` is refused too (`devvm:6085-6087`).
- **Corrected scope:** add "Docker (without id mapping) makes no machine with a writable
  shared folder; `test` only with `--no-reset`".

### P9

- **Claim:** "The first steps need no knowledge of virtualisation: … `setup` asks its
  questions once …". Scope: "on another Linux no install line".
- **Code:** each early stop of `setup` writes nothing and `setup` is run again from its
  first question (`devvm:460-467`, `541-545`); on a libvirt host the offered folder
  `/var/lib/libvirt/images/devvm` leads to such a stop where the person cannot make it
  (`devvm:459`, `541-545`). The first prompt reads "must be traversable (x) by the
  libvirt-qemu user", "base images", `DEVVM_POOL_DIR` (`devvm:479-482`), and the third asks
  about agent machines with an offered answer that makes the next `create` refuse
  (`devvm:472-475`, `4444-4448`; L3). `install.sh` names no install line: "virt-install not
  found; see the prerequisites in …/README.md" (`install.sh:46-47`). On another Linux devvm
  does print a line, Debian's, marked "(on Debian)" (`devvm:73`, `154`).
- **Corrected:** "Where something is missing, devvm names it with the line that installs it,
  in the order to fix it; `setup` writes its answers once and ends with the next command;
  `create` prints what to do next." Scope: "on another Linux, Debian's install line, marked
  as such". The sentence "need no knowledge of virtualisation" is not borne out by the
  prompts' wording.

### P10

- **Claim:** "Each branch or git worktree gets a machine of its own, so that several pieces
  of work run side by side without touching each other."
- **Code:** a machine of its own per checkout: yes (`devvm:1076-1091`). For a linked
  worktree with the default shared checkout, the main repository's git directory is shared
  into the machine as well, writable (`devvm:1996-2004`; `add_fs … ""` is a writable
  share, as at `devvm:1995`). The machines of two worktrees of one repository therefore
  both write the same git directory (branches, refs, hooks, configuration), and through it
  each can change what the other and the workstation use.
- **Corrected:** "Each branch or git worktree gets a machine of its own, with its own disk
  and snapshots, so that several pieces of work run side by side; with a shared checkout,
  the machines of one repository's worktrees share its git directory."

### P15

- **Claim:** "it clones its work from a Git remote and works under an account of its own."
- **Code:** devvm gives an agent machine no account on any service. The site's line
  `DEVVM_AGENT_ACCOUNT` is a login that devvm only compares with a remote's owner to add a
  sentence to the trust question (`devvm:515-517`, `3332-3333`; these and the lines that
  write `site.env` are its only uses, by `grep`). The clone at `create` runs without
  credentials (help: "cloned in the VM only"; inventory I109). Credentials for an account
  come from the site's enrolment, an external program that `setup-dev` runs
  (`devvm:6491-6499`). The user inside the machine is the same `DEVVM_VM_USER` as in an
  ordinary machine (`cloud-init/user-data.tmpl:14-15`). The person's public SSH key and,
  if named, a Claude token for this machine do go in (`cloud-init/user-data.tmpl:20-21`;
  help, `setup-dev --claude-token-file`), so "holds nothing of the person's" is "none of
  the person's files, private keys, identity or shared token".
- **Corrected:** "An agent machine gets none of the person's folders, forwarded SSH agent,
  git identity or shared Claude token; it clones its work from a Git remote, and the site's
  enrolment, run by `setup-dev`, gives it what it needs to work under an account of its
  own."

### P18

- **Claim:** "With a devcontainer, the person must be in the group `docker`, which is as
  good as root on the workstation; a devvm VM needs the group `libvirt` only, and a Podman
  container no group at all."
- **Code:** the first half is not devvm's and cannot be checked in the code; `spares.md`
  (D3) quotes the tools' pages for it. For a VM: the group `libvirt` is enough for daily use
  (`devvm:26-31`), but the prerequisites are installed with `sudo` (`devvm:65-75`), the
  group is added with `sudo usermod` (`devvm:39-41`), and on a libvirt host the offered
  folder is made with `sudo install` (`devvm:541-545`). The sentence sets `libvirt` against
  "as good as root": what membership in `libvirt` on the system connection grants is said
  nowhere in the code, and `spares.md` (V5) records "no source read". For Podman: no group
  is asked (`devvm:460-463`); Podman itself has to be installed.
- **Corrected:** "After the installation, which needs administrator rights once, a devvm VM
  needs membership in the group `libvirt` and no `sudo`; a rootless Podman container needs
  no group." Whether `libvirt` grants less than `docker` needs a source before it is
  claimed.

### P22

- **Claim:** "`devvm destroy` removes the machine with its disk, snapshots and volumes after
  asking, and says what it keeps".
- **Code:** it asks (`devvm:5247`, `4326`) and prints what it removed: "the disk and N
  snapshot(s) are removed" (`devvm:5269`), "the container and its volumes removed"
  (`devvm:4346`). What it keeps (base image, host key of an ordinary machine) is said in
  the help text of `destroy` only, not at the command.
- **Corrected:** "… after asking, and says what it removed; the help says what stays (the
  downloaded image, and an ordinary machine's host key)."

### P23

- **Claim:** "the owner of a shared computer can cap it for everyone."
- **Code:** the limits are read from the invoking user's own file
  `~/.config/devvm/site.env` (`devvm:168-174`); no file for the whole computer is read. They
  are protected against a project's file (`devvm:999-1006`), but the environment is applied
  after them (`devvm:1007`) and may set them (`defaults.env:15-16`: "Only site.env and the
  environment can set them"; `devvm:1631`). A user can therefore raise or drop the cap for
  their own machines.
- **Corrected:** "… a cap in the site's settings holds against every project's settings."
  A cap that the owner of a shared computer sets for all users is not built.

### P26

- **Claim:** "Ubuntu or Rocky by a short name, each a dated build with its checksum, so that
  test runs repeat."
- **Code:** true for the VM's cloud image (`images:5-6`, `18-23`). A container's base is
  "a tag that its publisher keeps updated", without date or checksum (`images:12-13`).
  In both, packages are installed at `create` from the distribution's current repositories
  (`cloud-init/user-data.tmpl:22`, `package_update: true`; `defaults.env`,
  `DEVVM_PACKAGES`), so two machines made on different days may differ in package versions.
- **Corrected:** "… for a VM each a dated build with its checksum, so that every machine
  starts from the same image; packages come from the distribution's repositories at
  `create`."

### P28

- **Claim:** "so that a colleague's `devvm create` gives the same machine."
- **Code:** the project's `config.env` overrides the site's settings, but the colleague's
  environment overrides both (`devvm:1007`), their site's limits can refuse the size
  (`devvm:1632-1646`), lines that only the site sets are not taken from the project
  (`devvm:1026-1031`), and packages are not pinned (see P26). What is shared is the
  settings, the set-up script and the commands.
- **Corrected:** "… so that a colleague's `devvm create` uses the same settings, set-up
  script and commands."

### P31

- **Claim:** "Text that comes from inside a machine reaches the terminal as printable
  characters only".
- **Code:** `vm_text` filters what devvm itself reports from a machine: names, refused
  answers, the report of unpushed work, the enrolment's output (`devvm:377-383`; inventory
  I64, I90, I122). The output of `devvm ssh`, of `devvm test` (`devvm:6116`) and the end of
  the cloud-init log after a failed `create` (`devvm:4730-4731`) go to the terminal as the
  machine sent them. "A question that guards data defaults to no": yes
  (`devvm:392-399`).
- **Corrected:** "What devvm itself reports from inside a machine (names, the list of
  unpushed work, an enrolment's output) reaches the terminal as printable ASCII only; a
  session or a command the person runs there prints as usual."

### L2

- **Claim:** "Docker's service runs as root".
- **Code:** by default; devvm asks Docker and treats rootless Docker and `userns-remap` as
  mapping ids (`devvm:2150-2152`, `2161-2166`).
- **Corrected:** "A container shares the workstation's kernel; Docker's service usually runs
  as root, and devvm then refuses a writable shared folder."

### L4

- **Claim:** "The folder `setup` offers for the machines' disks cannot be made by the
  person".
- **Code:** on a host with libvirt the offered folder is `/var/lib/libvirt/images/devvm`
  (`devvm:459`), and `setup` stops with the `sudo install` line where `mkdir` fails
  (`devvm:541-545`); whether it fails depends on the rights of `/var/lib/libvirt/images` on
  that host (`spares.md`, V6, saw `drwx--x--x root root`). On a host with only Podman or
  Docker the offered folder is in the person's home folder (`devvm:463`). The second
  sentence (prerequisites named when `setup` stops) holds (`devvm:465-466`).
- **Corrected:** "On a host with libvirt, the folder `setup` offers usually cannot be made
  by the person; `setup` stops with the line to run and is run again."

## Notes on rows not doubted

- P3: without `DEVVM_CLAUDE_TOKEN_FILE`, `setup-dev` ends with "Log in on the first start
  of claude in the VM" (`devvm:6521-6524`); the row says so.
- P13: the question shows the remote, its owner, the commit and the files of `.devvm/` with
  their sizes, and the command that prints their content (`devvm:3573-3581`, `3620-3625`);
  content trusted before is not asked again (`devvm:3586-3587`), and
  `--trust-unread-definition` skips the reading (`devvm:3588-3590`).
- P14: the refusal covers the connections devvm makes; it is checked with `ssh -G`, also
  against the person's SSH configuration (`devvm:1844-1886`).
- P16: holds while `DEVVM_MOUNTS` names no host folder; `push` and `fetch` refuse for a
  shared checkout and for a machine from a remote (`devvm:5601-5612`).
- P17: the conditions of the scope column are the code's (`devvm:2259-2261`); elsewhere the
  warning (`devvm:2219-2226`).
- P8, P25: the host's prerequisite for `--gpu` is set up "once, as root"
  (`devvm:4109-4127`), which a reader without root rights cannot do alone.
- P27: `devvm:6085-6116`.
- L1: `create` prints "shares … writable" and no more (`devvm:2082`). L3:
  `devvm:472-475`, `501-509`, `4444-4448`. L5: `guest/setup-dev.sh:17`.

## Recognition: the pattern

Rows P17, P19 and P20 name the situation of a person who sets up libvirt by hand. The first
reader (`readers.md`, "After the round") has never done that and does not know the words
cloud image, cloud-init, storage pool, shared file system or setuid; they would meet these
rows as a description of someone else's trouble. P2, P21, P22 and P24 carry the same
contrast in part. The rows that this reader would recognise at once are the ones that start
from the agent on the workstation: P1, P3, P6, P9 and the limits L1, L3, L4, L5.
