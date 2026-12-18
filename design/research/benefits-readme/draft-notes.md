# Notes on the draft of the new README

Written with the draft, 2026-12-18, at `fb8feb9` of branch `why-pilot` (code as
`upstream/main` `f9c3479`). Not reviewed by a person. The draft is
`README.md`; the text it replaces is `git show upstream/main:README.md` ("the old
text").

Size: 3 250 words by `wc -w`, 2 902 without the code blocks; the old text has 12 645.
The first screen (up to the first `##`) has 233 words by `wc -w`, the title and the
markup counted. `python3 -I tools/check_private_data.py --files README.md` exits 0
without output.

## 1. Facts of the old text that are not in the README, and why

"Reference" is `docs/reference.md`, which holds the old text from "Prerequisites" on.

| Old section | Left out | Why |
|---|---|---|
| Opening | "quick to create, reset and destroy" | A claim of speed without a measurement. |
| Opening | "Like a devcontainer, but a whole machine", the list of what a devcontainer does not allow (Compose, privileged containers, kernel settings, system-wide installs) | Kept only as the row "How does Docker get in?" and the row "A container instead of a virtual machine" of "Which machine when"; the rest rests on `[record]` lines of the why that the brief does not name for the reason devvm exists. |
| Prerequisites | Rocky's install line and its three sockets; SELinux; Docker with libvirt's nftables backend and the two `DOCKER-USER` rules; that `qemu-img` is in `qemu-utils`; running devvm with `sudo`; libvirt installed but not running; what is needed for containers beyond Podman's entries and Docker's group | Reference, "Prerequisites". |
| Prerequisites | Ubuntu 24.04 cannot take a live snapshot of a VM with a shared folder, so `create` leaves it without "clean" | Reference, "Prerequisites" and "Usage". **A gap a reader on Ubuntu 24.04 meets in "Getting started"**: step 6 there assumes "clean" exists. Left out to keep the path short; a question for the hand-over. |
| Installation | `~/.profile` and login shells; `ssh HOST devvm`; that devvm finds its files beside itself; the release rule of `--version` in full | Reference, "Installation". |
| Configuration | The key beside the public key; what setup does on a second run, without a terminal, with a link at `site.env`, with quotes in a path; the pool folder under a home folder of mode 0700; under `sudo`; `werkstatt create` | Reference, "Configuration". |
| Configuration | "anything but `y` makes nothing" at `create`'s question | Wrong against the code (inventory D2); the README says Enter confirms. |
| The guest's image | The URL form in full, `~/.netrc`, `osinfo` and `linux2024`, images stored by checksum, the variables of earlier versions, `tools/image-entry` | Reference, "The guest's image". |
| Usage | `create --no-wait` and `wait`; a key with a passphrase; where the saved state of `save` is kept; paused VMs; the clock after `reset`; a snapshot taken while off; SSH port forwarding (`devvm ssh -L`) | Reference, "Usage". |
| Usage | Help outside a repository "fails (a known defect)" | Wrong against the code (inventory D1). |
| Shared folders | The submodule links of a linked worktree; the syntax of `DEVVM_MOUNTS` and its variables; volumes over subfolders; no POSIX ACLs or `chattr`; a missing folder; the pool's checks, the AppArmor rule; `status` lines per folder; `qemu:///session`; only devvm starts such a VM | Reference, "Shared folders". |
| VM names | How a branch name becomes a machine name, a detached HEAD, where `use` keeps the name, branch names that differ only in punctuation, the addresses on the NAT network | Reference, "VM names" and "Long-lived VMs". |
| Push and fetch | `push REF`, the first push with submodules, `DEVVM_VM_REPO`, pushing upstream from the workstation | Reference, "Without a shared checkout: push and fetch". |
| Copying files | The placement rules, modes, links, what stops a copy out, no options and no copy between machines | Reference, "Copying files". |
| A VM from a remote | The forms of a remote, the limits on the definition's content, the owner and the agent account's fork, where the definition is stored, a private work remote | Reference, "A VM from a remote". |
| Machines in containers | How the image is built, no systemd, the network per tool, what a rootless Podman machine reaches, `DEVVM_CONTAINER_TOOLS`, a tool that does not answer, the commands for the NVIDIA toolkit, the size without a disk | Reference, "Machines in containers". |
| Agent machines | The mark in full, a half-made machine, the host key per life, the enrolment's four lines, its interface and limits, `--claude-token-file`, the passphrase asked once, `DEVVM_NEXT_HINTS` | Reference, "Agent machines". |
| Development with Claude Code | What each part installs in detail (Node.js 22, EPEL on Rocky, telemetry off, `PATH` in `.bashrc`), which parts need which, where the token is stored in the machine, the advice to use a token of its own | Reference, "Development with Claude Code". |
| Test runs | `--snapshot`, `-y`, `--`, the login shell, a project's own `project_cmd_test` | Reference, "Test runs". |
| Project configuration | The helpers for `commands.sh`, `PROJECT_USAGE`, packages per guest family | Reference, "Project configuration". |
| Upgrading from the version in the data management system repository | The whole section | Reference; concerns machines made before 2026-11-03 (outline). |
| Developing devvm | Parallel unit tests, the denylist, `act`, how the e2e tests work, `--no-verify` | Reference, "Developing devvm". |
| Developing devvm | "about 20 s" for `tests/run.sh` | A rater measured 42 s (arguments, K4); no figure is printed. |

Left out by the brief or the outline, not for length: how to remove devvm itself (N7,
no source); where to report a problem (not decided); the rows I-CRE-6, I-CRE-14,
I-SSH-5, I-SSH-6 and the CLI conventions (outline, coverage table); the soft scale and
every count of `spares.md`.

Changed against the outline:

- Section 5 of the outline asks for "where shared folders are not served as the user
  (I-SHR-5)". The draft names the hosts by the version of `virtiofsd`; it does not
  name "devvm run as root itself", the other case of I-SHR-5.
- Section 6 of the outline lists "ports". The draft has only the comment on
  `devvm ip`; `devvm ssh -L` is in the reference.
- An item "on a workstation used by several people, `devvm ls` lists every machine"
  (`spares.md`, "something of others in reach") was drafted for section 5 and taken
  out for length. A question for the hand-over.

## 2. Sentences that rest on a `[stand-in]` line

| Where | Sentence | W-id |
|---|---|---|
| First screen, paragraph 2 | "It is for people who let a coding agent work on their code, have become uneasy about what it can reach, and do not want to become experts in virtual machines or containers first." | W17 (and W14) |
| First screen, paragraph 3 | "Without devvm, the agent runs on the workstation itself … Or it runs in a devcontainer or a hand-made virtual machine, set up and looked after with tools of their own." | W1, W2, W3 as the ways before; what a command can use there is from `spares.md`, way D (Claude Code's documentation) |
| "Without devvm, and with it", paragraph 1, sentence 1 | "devvm's author wanted \"some VM that works\" with the repository, its dependencies, Claude and commands for the machine's life, without first learning the tools underneath." | W5 (the quoted words also W10); "without first learning the tools underneath" is the draft's reading of "me looking at how to set up VMs with libvirt" in W5 and of W8, which the brief does not name: to check |
| the same, sentence 2 | "It became a tool for others from the view that an agent can only be left to work when what could do real damage is out of its reach, and that most people will run agents directly on their workstation unless isolating them is a very short path." | W9, W13 |
| First screen, bullet 3 | "Machines have names, not ids" | The mechanism is code (I-NAME-1, I-NAME-5); that it is among the first three rests on W7, W12, W22 |
| "Which machine when", row 1 | "A workstation without libvirt or without the rights for it" | The fact is code (I-HOST-4, I-CTR-1); that this is what containers are for rests on W15, W20 |
| "Getting started", opening | "Without those rights, see Machines in containers." | W15, W20 |

The product statement's sentence, which the first paragraph follows, was itself
corrected after a `[stand-in]` answer (answer 1); its facts are from the code.

No other sentence says what the author wanted. Lines of the why marked `[derived]` or
`[record]` appear only as what devvm does.

## 3. The pressure points of `arguments.md`, section 6

| # | Point | Where it is struck |
|---|---|---|
| 1 | A1 (with E9) | First screen, bullet 1, by coming first and by its bold line; table row "Which credentials are in reach?"; its limits in "What devvm does not protect, and does not do" (the shared checkout, the network, the two opt-ins). |
| 2 | A2 (with E3, E4, E5, E10) | First screen, bullet 2; table rows on the image, the user and key, and readiness; "Getting started", step 4. E10 (the host key) is not in the README: the reader the text is for does not know the term, and the reference has it. |
| 3 | A6 (with E11) | First screen, bullet 3; "Usage" (`devvm ls`); "Machine names". |
| 4 | A3 (with E1) | First paragraph ("the project's dependencies installed and the checkout shared into it"); table row on the checkout; "Getting started", step 3; "Shared folders". |
| 5 | A4 (with E12) | First paragraph ("a second command adds Claude Code"); "Getting started", step 5, by the example; "Development with Claude Code". |
| 6 | A5 (with E2, E7) | Table rows on the clean state and on removing; "Getting started", step 6; the block of commands in "Usage". |
| 7 | A11 | "Getting started": the steps are numbered in the order the commands name each other, and the three places where no command says what to do (N1, N2, N3) are said there. Not stated as a claim ("each command names the next"): a rater found it does not hold everywhere. |
| 8 | A7, A8, A9, A10 (with E6; V1, V2) | "Which machine when", row 1; "Machines in containers"; table row "How does Docker get in?". A10 is carried by that row and by "What it gives up" (Docker inside, a kernel of its own), not by a sentence of its own. |
| 9 | E1 (L5) | Table row on the checkout; "Shared folders", paragraph 2; the limit in "What devvm does not protect". |
| 10 | E8 | "Getting started", step 2: "it prints the line to paste and stops with nothing written". |
| 11 | V3 to V7, L2 to L4 | "Which machine when" (V3 to V7); "Agent machines" (L2); "A VM from a remote" (L3); "Copying files" (L4). |
| 12 | K1 to K8 | K1, K5, K8: "Test runs". K2: "Configuration". K3: "Shared folders". K4: "Developing devvm". K6: "Without a shared checkout: push and fetch". K7: "Getting started", step 2. |

What the count found against devvm (N1 to N8): N1, N2, N3 in "Getting started", steps
2 and 3; N4 in step 6 and in "Usage"; N5 in "What devvm does not protect"; N6 in
step 5 and in "Development with Claude Code"; N8 in "Machines in containers" and in
"Which machine when", row 1; N7 not written, as the brief says.

## 4. What was checked, and what could not be

Checked against the help (`./devvm --help`) or the code: every command and option
printed; the three install commands (`install.sh`, header); the two `apt` lines
(`devvm`, `host_install_line`); the `usermod` line (`prerequisites_hint`); setup's
questions, the wording "Make VMs agent machines by default? [Y/n]" and the line
`sudo install -d -o USER …` (`cmd_setup`); the refusal that names
`devvm create --no-agent` (`cmd_create`); the default size (`defaults.env`); the six
image names (`images`); the six parts of `setup-dev` (help); `snapshot dev` and
`reset dev` (`setup_dev_next`); the refusal of `--gpu` for libvirt
(`gpu_refused_for_libvirt`); `update` at a fixed version and what `--version` prints
(`cmd_update`, `version_line`); the anchors of all 16 links into `docs/reference.md`
against its headings; the licence (`LICENSE`).

Taken from the inventory or `spares.md` without reading the code again: that packages
are installed at `create` only (N3); what `reset` lists (I-SNAP-3); `destroy` and
`prune` (I-LIFE-5, I-LIFE-6); the trust question of `create --from` (I-FROM-2); the
mark of an agent machine (I-AGT-2); `cp` (I-CP-1, I-CP-2, I-CP-4); `test` (I-TEST-1
to I-TEST-3); the limits (I-SET-2); the worktree's git directory (I-SHR-2).

Could not be checked:

- Nothing was run: no machine was made, so no output of `create`, `setup` or
  `setup-dev` was seen. The README prints no output but two quoted lines of code
  (setup's question and the `sudo install` line).
- The column "Without devvm" of the table comes from `spares.md` alone, which took it
  from the other tools' documentation on 2026-12-18 and ran none of it; the draft
  shortened its wording. Two cells are thinner than their source: "the extension
  forwards the SSH agent and copies `.gitconfig`" leaves out the credential helper,
  and the VM-by-hand cell on the checkout leaves out the memory setting.
- "`virtiofsd` 1.13 or later", "Ubuntu 22.04 and 24.04" for the older ones, and "runs
  as root on the workstation": from the reference ("Shared folders") and the inventory
  (I-SHR-4, I-SHR-5), not from a host.
- "The network is not limited": `spares.md` found no code for it; the draft did not
  search the code again. The sentence on what a Podman container reached points to
  the reference, whose trial (Podman 5.4.2, 2026-12-12) was not repeated.
- That the pool folder cannot be made rests on one Debian 13 host (`spares.md`).
- "Ubuntu 22.04 … not tried with virtual machines": from `design/requirements.md` as
  the inventory quotes it (D4); the old text said "supported".
- Podman's entries in `/etc/subuid` and `/etc/subgid`: Podman's requirement as
  `spares.md` read it; that devvm does not check them is from its `grep`, not repeated.
- `devvm setup-dev --parts git,claude` (step 5): the form follows the help ("a NAME
  without a sign means only the parts named"); the help's own example names one part,
  and the pair was not run.
- "its output names `werkstatt-update`": true where the clone holds a `stable` of
  `origin` (`version_line`); where it holds none, the output does not name it.
- "An agent machine gets neither" (the token passed by `setup-dev` from `site.env`,
  and `ssh -A`): an agent machine can still get a token named for it with
  `setup-dev --claude-token-file`; the README does not say so, the reference does.
- `git status` shows `design/research/benefits-readme/field-test.md` as modified in
  the worktree; the draft did not read or change it.
