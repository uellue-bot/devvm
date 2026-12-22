# Fact check of README.md (branch why-d), second checker

Checked: `/home/dev/devvm/.worktrees/why-d/README.md` (working tree; `git log -1 -- README.md`
shows b3d7ad1) against `devvm`, `defaults.env`, `install.sh`, `images`, `container/`,
`cloud-init/`, `docs/`, `.github/workflows/tests.yml`, `./devvm --help` (run, inside and outside
the repository), `./devvm images`, `./devvm --version`, and the old text (`git show f980c78:README.md`).
Of the research folder only the five files the brief names. Line numbers of the README are those
of the working tree. Not reviewed by a person.

## Variants, from the code

My list, before reading `product-statement.md`:

1. Backend: libvirt VM (default); Podman container; Docker container (`devvm:4403-4470`, `defaults.env:33`).
   Inside it: rootless Podman vs. rootful Podman vs. Docker (with or without id mapping) decides whether a
   writable shared folder is allowed (`docs/containers.md`, "Docker, and Podman run as root, share folders read-only").
2. Kind: ordinary machine; agent machine (`create --agent --from`), also as a container; the site default
   `DEVVM_AGENT_DEFAULT` (`devvm:4437-4448`).
3. Where the project comes from: checkout of the current folder; Git remote (`create --from`, with or without `--agent`).
4. How files get in: checkout shared writable; nothing shared (`DEVVM_SHARE_WORKSPACE=0`, `push`/`fetch`);
   extra folders and volumes (`DEVVM_MOUNTS`); shared folders served by devvm itself or by libvirt
   (`own_virtiofsd`, `devvm:2255`).
5. Guest: six short names; for a VM also a cloud-image URL with checksum; for a container also an OCI reference.
6. Host: family by `ID`/`ID_LIKE` (`devvm:54-61`, install line `devvm:64-75`), Linux x86-64.
7. Size: defaults, site caps. Parts of `setup-dev`. GPU for containers.

Against `product-statement.md`: same axes. Differences:

- The statement's table has "Where the project comes from" (checkout / Git remote) as an axis with its own row; the README body
  names only the agent-machine case of it (finding 4).
- The statement's "Guest system" row includes the URL and OCI-reference forms; the README body names only the short names (finding 5).
- The statement calls the host axis "per family"; the code works by family (only Ubuntu 22.04 is special-cased,
  `devvm:68`), the README names six versions. Not wrong (finding 14, low).
- The statement does not list the site default `DEVVM_AGENT_DEFAULT` or rootful/rootless Podman as variants; the README
  covers the first in "First steps" and the second only as "the usual Docker installation".
- Statement P2/P5 agree with the code.

First screen (lines 1-31, before `## Why devvm`): names VM (default) and Podman/Docker container once, in the first paragraph. Correct;
no further variant is asked for.

## Findings

**1. The list of what a writable shared checkout lets the machine change is incomplete.**
Line 280-283: "A program in the machine can change files there, and also git hooks and git settings, which then run on the workstation at the next git command in that checkout."
Wrong by omission: `.devvm/config.env` and `.devvm/commands.sh` are in the checkout; `devvm` loads them on the host at every call
(`devvm:1451-1457` sources `commands.sh`; `docs/shared-folders.md:77-83` lists both, plus the project's own tree: Makefile, virtualenv).
The old text said this ("files in `.devvm/` that are changed in the machine run on the workstation at the next `git` or `devvm` command");
`draft-notes-v3.md` does not list it as dropped. "devvm is for repositories you trust" (l. 267-268) does not cover it: it is about a
remote's folder, not about the machine changing it.
Corrected: "A program in the machine can change files there, also git hooks and git settings, and the files of `.devvm/`, which devvm
itself loads; they run on the workstation at the next git or devvm command in that checkout."

**2. "create records the state clean" holds for every virtual machine except on some hosts; the sketch is unconditional.**
Lines 68, 137, 151 ("For a virtual machine, `create` records the state "clean""; sketch "is ready, with snapshot "clean" to return to").
Where QEMU cannot take a live snapshot of a VM with a shared folder (Ubuntu 24.04 host), `create` leaves the VM without "clean" and says
so (`devvm:4850-4885`, `create_snapshot_clean`, `clean_said`; `docs/prerequisites.md:14-16`, `docs/usage.md:29-32`). The old README said it;
the new one does not (`draft-notes-v3.md` leaves it "to the reviewer"). It is still true and a first user on that host meets it.
Corrected, after line 68's sentence: "`create` records the state "clean" (not on a host where QEMU cannot snapshot a running VM with a
shared folder, as Ubuntu 24.04: `create` then says so, and [Prerequisites](docs/prerequisites.md) has the commands)."

**3. The sketch of `create`'s output is a virtual machine's and does not say so.**
Lines 125-138. For a container the disk line is absent (`SIZE_ITEMS`, `devvm:4215`) and the last line reads "is ready, a podman container (no snapshots)."
(`devvm:3173`). Corrected lead-in: "What `create` prints for a virtual machine, as a sketch ...".

**4. A virtual machine from a remote that is not an agent machine is not named in the body.**
Line 251-259 only names `create --agent --from`. `create --from REMOTE` also makes an ordinary VM (the default of `DEVVM_AGENT_DEFAULT=0`,
`devvm:3463`, help l. 1490-1500), which clones in the VM, shares nothing and asks about `.devvm/` the same way. `docs/remote-and-agent-machines.md#a-vm-from-a-remote`
is linked, but the text does not say the variant exists. The brief asks the body to name every variant.
Corrected: "**Made from a remote.** `devvm -n NAME create --from REMOTE` makes a machine without a checkout on the workstation ... Add `--agent` for an agent machine: ..." (then the existing agent text).

**5. The ways to name a guest are incomplete.**
Line 260-264 names only short names. `create --image` also takes a cloud image's URL with checksum (VM) or an OCI reference (container) (help l. 1485-1489; `devvm:4033-4045`, `images:1-23`).
Corrected: add "; a cloud image's URL with its checksum (virtual machine) or a container image's reference (container) also works; see [The guest's image](...)".

**6. "devvm shows the remote's `.devvm/` folder ... and asks whether it is trusted" overstates and omits when.**
Line 255-257. The code lists the files with their sizes and prints the command that shows their content, or, when it changed since it was trusted, the difference
(`devvm:3620-3623`, `3608-3617`); it asks only when the content is not yet trusted (`3586`), and no question when the commit has no `.devvm/` (`3583`).
Corrected: "Before anything is made, devvm lists the files of the remote's `.devvm/` folder, which runs on the workstation, says how to read them, and asks whether it is trusted (once for each content)."

**7. "with Podman it needs neither administrator rights nor a special group" leaves out what rootless Podman does need.**
Line 238-240. `docs/prerequisites.md:42-45` says rootless Podman needs entries for the user in `/etc/subuid` and `/etc/subgid`, and Podman has to be installed (administrator, once).
No line of `devvm` checks it for the README's reader; `why.md` W25 is itself unsure ("not sure how far that actually works"). The owner's own wording (W40) is "without special groups or root privileges".
Corrected: "with Podman it runs as the user, needs no special group and no administrator rights once Podman is installed (and the user has subordinate ids, which most distributions give a new user)", or point to [Prerequisites](docs/prerequisites.md).

**8. "devvm setup ... Until everything is in place it stops" and "the packages ... do not have to be known" are scoped to virtual machines only in part.**
Lines 176-181 and 196-200. On a host with Podman or Docker installed, `setup` does not stop for missing libvirt packages: it goes on, offers `~/.local/state/devvm` and ends with
`devvm create --backend <tool>` (`devvm:454-466`, `564-583`). On a host with neither tool, it prints libvirt's line only, also for someone who wants a container. And a missing group `libvirt`
does not stop `setup`; it prints the group line at the end (`devvm:573-583`). Line 181 "The packages do not have to be known beforehand: `devvm setup` prints the line that installs them" is true for virtual machines only.
Corrected: "For virtual machines the packages ... `devvm setup` prints the line that installs them."

**9. "The author also uses containers to go easy on memory" turns a rule into a habit.**
Line 241-242. `why.md` W40 [answered]: "Container if I want to go easy on RAM, ..." is when the owner would pick a container, not that they do. Corrected: "The author's reason for a container is to go easy on memory; ...". (The code fact "same memory limit for both" is right: `--memory`, `docs/containers.md`.)

**10. "The barrier is the point of it" has no line that ranks it.**
Line 82. W13, W15, W19 [answered] give the wish for barriers. W20 [answered] names something else as "the strong reason for devvm": "being able to drive libvirt, podman and docker with just one command, passing in a GPU ... and enrolling sth that let's you get started ...". W18 adds "the least amount of fuss". The README quotes W7, W13, W15, W17, W6 but not W20 and ranks barriers first. Corrected: "A reason for it is the barrier: ..." and add the W20 reason (one command for libvirt, Podman and Docker, a GPU passed in, a set-up to start at once) with its quotation, or leave "the point" out.

**11. "or hold back from it" (line 10-11) rests on no line of `why.md`.**
W33 [answered]: the reader "got uncomfortable after realizing what could happen ... but also not ready to become a ... expert"; W6: most will run agents directly. Nobody there holds back from letting an agent work. `readers-v3.md` R1 has no such person either. Corrected: "who let a coding agent work on their code on their own Linux workstation, and have become uneasy about it" (the old README's wording; W33 supports "uneasy").

**12. "A development container ... among the containers of everyone on the workstation" holds for Docker only.**
Lines 39-42. `spares.md` B5 gives it for "the host's Docker"; for rootless Podman the same file (C, after C6) says "lists and acts on the person's own containers only". A devcontainer tool can run on either.
Corrected: "...with that tool's own commands, and with Docker among the containers of everyone who uses it on the workstation."

**13. "`devvm ls` ... lists every machine" does not say that it also lists other users' libvirt machines.**
Lines 66, 146. `cmd_ls` lists every domain `virsh list --all` shows on `qemu:///system` (`devvm:~5453-5500`), not only devvm's and not only the user's; containers are filtered by label `devvm.machine=1` (`devvm:221`, `container_names`).
The "By hand" cell complains of "a list of every user's machines", so the contrast is only readable names and the mark. Not false; the contrast is smaller than the cell suggests.
Corrected cell: "`devvm ls` lists every machine of the host with a readable name (also other users' virtual machines) and marks this checkout's with `*`".

**14. Hosts are named by version, the code works by family (low).**
Line 176-178 "devvm has install lines and checks for Debian 13, Ubuntu 22.04, 24.04 and 26.04, and Rocky 9 and 10". Code: `host_family` by `ID`/`ID_LIKE`, one version-specific line (22.04, `devvm:68`). True for the listed hosts, narrower than the code; CI's tests with real machines are on an Ubuntu 26.04 host (`.github/workflows/tests.yml:64`), correct.

**15. "the user in the machine has the same user and group id as on the workstation" has an exception (low).**
Line 64. `cloud-init/user-data.tmpl:7-8`: "if that gid is taken, with any gid". Corrected: "(the group id too, unless it is taken in the machine's system)".

**16. "The same commands serve a virtual machine and a container" (line 163-165) lists three exceptions; there are more (low).**
`test` without `--no-reset` is refused for a container (said in "Test runs", l. 270-272) and `create --gpu` is for containers only (said above). Fine as it stands; the sentence could end "...; `test` differs, see below".

**17. "`create` ... waits until the machine is set up" (l. 67, 214-216) is the default; `create --no-wait` returns at boot (low).**
Help l. ~1480; `devvm:4627-4630`. Not wrong; the row could say "by default".

**18. "`devvm prune` removes downloads no machine uses" (l. 69).**
Help: base images no VM disk and no current setting uses and that were not downloaded or used in 7 days, plus devvm's container images no container uses (`docs/configuration.md:75`). The row is shorter than the rule; a reader who runs `prune` right after `destroy` finds the image kept for 7 days. Corrected: "`devvm prune` removes downloads that no machine uses and no setting names, after 7 days".

**19. "the sentence 'for a container the distribution's image, which its publisher updates'" (l. 262-263) says nothing about devvm.**
`docs/containers.md:40-58`: the base is taken by its tag, the built image "stays as built ... does not get the distribution's later updates by itself". True of the publisher, but a reader takes "updates" as something devvm brings. Corrected: "for a container it is the distribution's image by its tag; devvm builds on it once and does not pull a later one by itself".

**20. "`setup-dev` then runs the site's own set-up for that account in it" (l. 254-255).**
Help (l. 1499-1500, 1543-1550): "run the site's enrolment in the VM". Nothing ties the enrolment to the agent account in devvm (the account is only a hint for `create --from`, `devvm:520-530`). Corrected: "`setup-dev` then runs the site's own enrolment in it."

**21. Fix link text: "Shared folders are served as you" is bold text, not a heading (l. 304).**
`docs/shared-folders.md:94`. The README's table lists it under "Sections" and says messages name "sections by the titles below"; `defaults.env:27` cites it as `README "Shared folders are served as you"`. The link on l. 106 goes to the document, correct. Table: say "(bold paragraph)" or drop to "Shared folders".

## Questions about the code itself

- Q-a. `cmd_ls` lists every libvirt domain on the connection, not only devvm's (`devvm:~5460`), while containers are filtered by label. Intended?
- Q-b. After `setup` finishes on a host with libvirt but without the group, the "Next:" line becomes "Then, ..." (`devvm:575-580`); is the first steps' text meant to show this?
- Q-c. Nothing in `devvm` checks `/dev/kvm` (`grep` finds none): on a host without hardware virtualisation the default backend's failure comes from libvirt/QEMU. The README (and `docs/prerequisites.md` beyond the package line) does not say that a processor with virtualisation support is needed for a VM. Is a check wanted, or a sentence in the README's prerequisites?
- Q-d. `install.sh:51` prints "see the prerequisites in $DIR/README.md"; the README has a "Prerequisites" section that now only summarises and links `docs/prerequisites.md` (a variant of the known open point).

## Checked and correct

- Anchors and files: all eight `docs/*.md` exist; `#installation`, `#the-guests-image`, `#project-configuration`, `#test-runs`, `#a-vm-from-a-remote`, `#agent-machines`,
  `#without-a-shared-checkout-push-and-fetch`, `#upgrading-from-the-version-in-the-data-management-system-repository` match headings; in-page anchors (`#getting-it-running`, `#the-barrier`,
  `#what-it-does-not-do-or-protect`, `#which-kind-of-machine-when`) match; `LICENSE` exists; every section name in the table "Where the rest is" is a heading (except the bold one, finding 21);
  every README section name that `devvm`, `defaults.env` and `install.sh` cite is in that table.
- `./devvm --help` works outside a repository and lists every command with options; command names and options in the examples exist (`create`, `setup-dev --parts`, `ssh`, `ls`, `status`, `stop`, `start`, `cp :PATH`, `reset`, `destroy`, `use`, `-n`, `push`, `fetch`, `test --no-reset`, `images`, `prune`, `init`, `update`, `version`, `create --agent --from`, `--image`, `--backend`, `--gpu`, `DEVVM_SHARE_WORKSPACE=0`).
- Defaults: Debian 13, 8 cores, 16384 MB, 80 GB (`defaults.env:11-13,49`); container sizes cores and memory only (`devvm:4215`); output lines of `create_size`, `print_shares`, `next_steps`, and "Enter keeps a value; type a number to change it." exist as sketched.
- `setup`: `Make VMs agent machines by default? [Y/n]`, Enter yes on a first run, `create` then stops and names `--no-agent` (`devvm:503`, `4443-4448`); "Nothing was written." (`devvm:435`); `sudo install -d` line; `ssh-keygen -t ed25519`; final line "Next: in a git checkout of your project, run: devvm create"; one sudo install line and one `usermod -aG libvirt` line (`devvm:149-165`, `32-41`).
- `install.sh`: links into `~/.local/bin`, no sudo, PATH hint, last line "Next: devvm setup" while no `site.env` exists.
- Barrier: ssh options and `-A`/`-X`/`-Y` refusal, including a user configuration with a `ForwardAgent` path (`devvm:1411-1414`, `1838-1890`; `tests/unit/ssh_options.sh:147-198`); `-A` refused unless `DEVVM_SSH_FORWARD_AGENT=1` is in `site.env`, and never into an agent machine; helper `virtiofsd` 1.13 or later and the warning of `create` and `start` (`devvm:2249-2263`, `2211-2225`); linked worktree's git directory shared (`devvm:730`, `1998`); refusal of a writable folder for Docker/rootful Podman (`docs/containers.md:96-110`).
- Agent machine: shares nothing, no forwarded agent, no git identity, no shared Claude token (help; `devvm:3031-3033`, `3178-3183`; `docs/remote-and-agent-machines.md:79-90`).
- `--gpu` refused for VMs and names the container way (`devvm:4426-4429`); needs the NVIDIA Container Toolkit (`docs/containers.md`); containers have no snapshots, reset, save, no Docker inside (`docs/containers.md:62-68`, `150-156`); `test` for a container with `--no-reset`.
- Table rows "Which system", "How big", "How do I log in" (host key made on the workstation, strict checking: `devvm:1411-1420`, `1328-1331` checksum), "Is it ready" (`cmd_wait`: a cloud-init error fails `create`), "go back to a clean state" (`reset` lists unpushed work and asks; docs say: nothing found, no question), "remove" (`destroy` asks, `-y` skips).
- "Left behind": `destroy` keeps the base image and an ordinary machine's host key, removes an agent machine's (help; `cmd_destroy`).
- Why-it-exists quotations match `why.md` word for word (W7, W13, W15, W17, W6) and rest on [answered] lines; the sentence "ran a coding agent directly ... then in a development container ... virtual machines through a graphical manager" is W1, W2, W4; "limiting for a project that brings up services" is W8; "for an agent that works under an account of its own" is W42 (open Q1).
- "The ways without it" rows and "Each ... walked on paper ... Each needed reading outside the tool's own documentation and concepts a first user does not have": `spares.md` indicator table (lookups outside: A 3, B 2, C 1, D 3; concepts: A 6, B 3, C 2, D 3); the desktop need for a graphical manager is D2 there.
- Only-specified-as-built: nothing found; "not built" is said for `--gpu` on VMs; every command in the README exists.
- Tests: "one bash script with tests in `tests/`; `tests/run.sh` runs the checks that need no machine" (`tests/run.sh:1-10`); CI e2e on `ubuntu-26.04`.

## Could not check

- The "By hand" column beyond what `spares.md` states (counted on paper by an earlier run; nothing was run here), including the cell on the "graphical manager" (virt-manager was not installed there) and "Removal runs without a question".
- That the registry updates `docker.io/library/debian:13` (not asked; no web).
- That `docs/` sections not read in full are correct (only the parts cited above were read).
- The NVIDIA Container Toolkit's behaviour, virtiofsd 1.13's behaviour, Podman's need for `/etc/subuid` (only the repository's own statements).
- Anything that needs a machine: nothing was created, started or run beyond `--help`, `images`, `--version`.

## Passages true but perhaps irrelevant to the readers (suggestions)

- l. 150 `devvm cp :report.md ./report.md`: a command R1 does not need on a first day; the explanation ("copy ~/report.md out") is enough with `cp` in the table.
- l. 167-170 `devvm use NAME` and `-n NAME`: useful, but the first-day reader works in one checkout.
- l. 241-244 "devvm sets the same memory limit for both": a code detail next to a motive.
- l. 291-293 "Left behind": the first reader cannot act on the kept host key; the sentence is for the later reader.
- l. 316-318 how devvm is built (one bash script, `tests/`): for a developer; the link is enough.
- l. 125-141 the second half of the sketch's explanation of "snapshot" is needed; the part "with the lines in between left out and the path as an example" could be shorter.
