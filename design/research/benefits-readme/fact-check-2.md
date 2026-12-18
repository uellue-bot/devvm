# Fact check of the README draft and the corrections under `docs/`

Checked: `README.md` of the worktree `why-a` (the draft, commit e524a01) and
`git diff dab9e9f -- docs/`, against `devvm`, `install.sh`, `defaults.env`, `images`,
`cloud-init/`, `container/`, `tests/`, `design/requirements.md` and the old text
(`git show upstream/main:README.md`). Not reviewed by a person. Nothing was created, started or
installed; the only commands of devvm run were `./devvm --help` and `./devvm images`.

**In short.** No command, option, path or link of the README is wrong, and every linked file and
anchor exists. The findings are of three kinds: sentences that hold for fewer hosts or variants
than they say (the snapshot "clean" on Ubuntu 24.04 hosts, the "ordinary machine" default after
`setup`, the name "after repository"); three cells of the "Without devvm" column that say more
than `spares.md` does; and one reader group ("research software engineers") with no marked line of
`why.md` behind it. The first screen names the backends but not agent machines, the unshared
checkout or the guest systems.

## The variants, listed from the code, and the first screen

From the code: backend libvirt (VM), podman, docker (`devvm:4423`, `4462-4466`;
`defaults.env:33`); guest `debian:13`, `ubuntu:22.04`, `24.04`, `26.04`, `rocky:9`, `rocky:10`
(`images:18-23`), a cloud image's URL for a VM, an OCI reference for a container
(`docs/containers.md:39-40`); host family debian, ubuntu, el or unrecognised (`devvm:54-62`);
checkout shared (`defaults.env:67`), unshared with `push`/`fetch`, or from a remote
(`devvm:4411`); ordinary or agent machine (`devvm:4433-4450`); the machine named after the branch,
`-n`, `use` (`devvm:1076-1091`); size with site limits (`defaults.env:11-19`); settings layers
(`defaults.env:1-3`); the parts of `setup-dev` (`defaults.env:86-92`); a project's `.devvm/`
(`devvm:1456-1459`, `3110-3124`).

This list has the same axes as `product-statement.md`; no difference in either direction. (Its
count of 28 top-level commands was not recounted.)

**F1. The first screen names one axis of variants in full.** A reader who stops before
"## What devvm settles" knows: VM by default, or a Podman or Docker container (line 3-5); that the
checkout is shared "by default" (line 10, 19); a machine per branch or worktree (line 18). They do
not learn that there are agent machines (line 9 says "or who let a coding agent work on it", with
no word that a kind of machine exists for it and that it is made from a remote), that the checkout
can be left unshared or the machine made from a remote, which guest systems exist, or that a
machine can be kept across branches. Source: the axes above. Corrected wording, as one sentence
after the four points: "Otherwise: a machine that shares nothing and gets commits by `devvm push`,
or is made from a Git remote; an agent machine, for a coding agent, which never shares; Ubuntu or
Rocky instead of Debian 13 in it; one machine kept across branches
([Which machine when](#which-machine-when))."

## Findings

Each with the quoted line, what is wrong, the source and a corrected wording.

**F2. The snapshot "clean" is not taken on every supported host.**
README:47 "In a VM, `create` takes the snapshot "clean" (a saved state); `reset` returns the disk
to it", README:108-109 "On the branch `main` it ends with `myproject-main is ready, with snapshot
"clean" to return to.`", README:113 `devvm reset`. On an Ubuntu 24.04 host (which README:64 names
as a host devvm runs on) with the default shared checkout, QEMU refuses the live snapshot,
`create` ends "is ready, but without the snapshot "clean", which reset goes back to."
(`devvm:4888-4898`, `4861-4883`; `docs/installation.md:11-13`), and `devvm reset` then stops with
`No snapshot "clean"` (`devvm:5043`). README:203-204 says only that the snapshot is taken while
the VM is off. Corrected wording for README:203-204: "On Ubuntu 24.04 hosts a VM with a shared
folder cannot be snapshotted while it runs: `create` leaves it without "clean" and names the
commands (`stop`, `snapshot`, `start`) that take it." and in the table row: "In a VM, `create`
takes the snapshot "clean" (not on Ubuntu 24.04 hosts, see Day to day) ...".

**F3. "Default: an ordinary machine" does not hold after the `setup` the README describes.**
README:151 "| For whom | an ordinary machine | `create --agent --from REMOTE`: an agent machine |".
The built-in default is ordinary (`devvm:1031`, `site_value DEVVM_AGENT_DEFAULT 0`), but on a
first `setup` Enter answers yes (`devvm:472-475`, `503-509`), and then `create --from` makes an
agent machine without `--agent` and `create` in a checkout refuses (`devvm:4444-4448`,
`606-608`). README:91-94 says this; the table does not. Also the command needs `-n NAME`
(`devvm:4440-4441`, `1087-1088`). Corrected wording: "| For whom | an ordinary machine, unless
`setup` made agent machines the default | `devvm -n NAME create --agent --from REMOTE`: an agent
machine; `create --no-agent`: an ordinary one where agent machines are the default |". The same
`-n NAME` is missing in README:150 ("`create --from REMOTE`").

**F4. "named after repository and branch": the name is the folder's, not the repository's.**
README:18, README:50 ("the machine named after this checkout's repository and branch"), README:153
("after project and branch"). The prefix is the name of the folder that holds the main clone's
`.git` (`devvm:728-734`), and characters outside `A-Za-z0-9` of both parts become `-`
(`devvm:734`, `1073`). So README:50 "Two clones of a repository on the same branch name the same
machine" holds only where both clones' folders have the same name, and two different repositories
in folders of the same name also name the same machine; under the system libvirt this is so
across users too (names are libvirt's, `devvm:4477-4488`: `create` then says "already exists",
other commands act on the machine of that name). Corrected wording for README:50: "A command acts
on the machine named after the clone's folder and the branch, which `ls` marks. Two clones in
folders of the same name on the same branch, of one user or of two, name the same machine."
README:18: "named after the clone's folder and the branch".

**F5. "Has it finished setting up? | Nothing reports it."** README:48. `spares.md` S13 and C8 say
"nothing reports cloud-init" within the documents read, and "`cloud-init status` only outside";
devvm itself waits with `cloud-init status --wait` (`devvm:4730`). The cell states as a fact what
the source limits to the pages read. Corrected wording: "Find out that `cloud-init status --wait`
in the machine reports it; libvirt's tools do not."

**F6. "How do I get back to a fresh state? | On the workstation there is none."** README:47.
`spares.md` A5: "no Docker page offers it; would need a file-system snapshot or a reinstall".
Corrected wording: "On the workstation: a file-system snapshot or a reinstall."

**F7. "Remove machine, disk, snapshots and leftover files one by one."** README:49. `spares.md`
C13: `virsh destroy`, then one `virsh undefine NAME --snapshots-metadata --remove-all-storage`
removes VM, snapshots and pool-managed disks; by hand remain the overlay outside a pool, the base
image, the user-data and the `known_hosts` line. Corrected wording: "Two `virsh` commands, then by
hand what they leave: files outside a libvirt pool, the system image, the `known_hosts` line."

**F8. "`destroy` asks, then removes all three."** README:49. True for a VM (`devvm:5247`,
`5253-5270`); the middle cell names four things (machine, disk, snapshots, leftover files), so
"all three" has no clear referent, and of the leftover files the host key and the system image
stay (README:141 says the first). Corrected wording: "`destroy` asks, then removes machine, disk
and snapshots; the host key of an ordinary machine stays. `prune` deletes ...".

**F9. "research software engineers" has no marked line behind it.** README:7 "It is for
developers and research software engineers on a Linux workstation whose project needs root,
system packages or Docker for its services and tests, or who let a coding agent work on it."
Behind its parts: "developers ... coding agent": `why.md:112-115` `[record]` (the requirements'
table of users, agent-written); "needs root, system packages or Docker for its services and
tests": `why.md:74-75` `[record]` and `why.md:32-36` `[record]`; "Linux workstation":
`why.md:121-122` `[derived]`. "research software engineers" appears only in the profile of
`spares.md:18`, "not on record; assumed by the session", and `draft-notes.md:101-102` calls the
sentence `[assumed]`. `why.md:110` (`[derived]`) says every first-hand line is about the owner's
own use. Corrected wording: "It is for developers on a Linux workstation whose project needs
...", or keep the group and mark the sentence for the owner's confirmation.

**F10. "Today that work runs directly on the workstation, or in a container made for the
project."** README:9-10. Rests on `why.md:32-39`, both `[record]` (agent-written requirements;
the first README, co-written with an agent); `why.md:6-11` says no first-hand words tell what was
done before. Admissible by the brief's rule (a `[record]` line exists), reported because the
sentence states it as the reader's present. No rewording needed if the owner confirms it; else:
"Without it, such work runs ...".

**F11. "A first run can stop in three places" counts a refusal of `create` as a stop of `setup`,
and leaves out a question.** README:82-94. The third point is `devvm create` refusing after
`setup` completed (`devvm:4444-4448`). `setup` itself also stops where no public key is found or
given (`devvm:488-498`), and after a yes to agent machines it asks a fourth question, the login of
the agent account (`devvm:514-518`), which README:82-84 ("asks for the folder ..., for the SSH
public key ..., and whether machines are agent machines by default") omits. Corrected wording:
"`setup` asks for ..., and whether machines are agent machines by default (after a yes, also for
the login of the agent account; Enter for none). A first run can stop twice, and the first
`create` once; each time devvm says what to do:".

**F12. "`devvm reset` # lists unpushed work in the machine's home folder and asks, then
reverts".** README:113; also README:47 "after listing work in the machine that would be lost".
`reset` lists and asks only when it finds something (`devvm:5052-5056`); in the machine of the
example, whose checkout is shared, it reverts at once. Corrected wording: "reverts; where the
machine's home folder holds unpushed work, lists it first and asks".

**F13. "Docker is installed and checked before `create` returns".** README:43. `wait` prints
Docker's version; where Docker does not work it prints "Docker is installed but not working" and
`create` goes on to "is ready" (`devvm:4734-4743`: the `||` branch leaves the status 0). With
`create --no-wait` nothing is waited for (`devvm:4631-4634`), and Docker comes from the default
`DEVVM_PACKAGES` (`defaults.env:56`), which a project may change. Corrected wording: "In a VM,
Docker is installed by default and `create` shows its version before it returns; a container
gets none."

**F14. "snapshots, `reset`, `save` and Docker inside are not offered, and each refusal says what
to do instead."** README:180-181. `snapshot`, `reset`, `save` and `test` with a reset are refused
with what to do (`devvm:4794`, `5037`, `5358`, `6086`). Docker inside is not refused: `create`
goes on and says "left out @docker of DEVVM_PACKAGES: Docker inside a container is not offered"
(`devvm:4219-4229`), with nothing to do instead. Corrected wording: "snapshots, `reset` and `save`
are refused, each with what to do instead; Docker is left out of the packages, and `create` says
so."

**F15. "(from 1000 up)" cannot be read.** README:44 "The machine's user has the workstation
user's uid and gid (from 1000 up)." The code: an id below 1000 (root, a system user) becomes 1000
(`devvm:1107-1113`); if the gid is taken in the image, the group gets any gid
(`cloud-init/user-data.tmpl:7-10`). Corrected wording: "... the workstation user's uid and gid
(1000 where the workstation's is below 1000, as for root)."

**F16. The README and `docs/installation.md` differ on Ubuntu 22.04.** README:64-65 "(Ubuntu 22.04
has an install line, and is tried as a host in unit tests only)", from
`design/requirements.md:355` and `devvm:68-69`. `docs/installation.md:5-7` "Hosts of Debian 13,
Ubuntu 22.04, 24.04 and 26.04 and Rocky 9 and 10 are supported" (unchanged from the old text).
One of the two is to change; by the requirements, the document: "Hosts of Debian 13, Ubuntu 24.04
and 26.04 and Rocky 9 and 10 are supported; Ubuntu 22.04 has an install line and is tried in unit
tests only." `draft-notes.md:62-66` leaves it to the owner.

**F17. devvm's messages send readers to the README for things it no longer holds.** The seven
headings the brief names exist under exactly these names (README:157, 164, 170, 177, 184, 191,
237). Not in the README:
- "Shared folders are served as you" (`devvm:2386-2387`, `2401-2402`, `defaults.env:27`): the
  paragraph is `docs/shared-folders.md:93`; the README has `### Shared folders` with the words
  "served as you" (README:161). `draft-notes.md:12-15` knows it.
- `devvm:1505` and `defaults.env:22` ("`DEVVM_SSH_FORWARD_AGENT=1` ... (README)"): README:121-122
  says "unless the site settings allow it" and does not name the setting; it is in
  `docs/push-fetch.md:45-47`.
- `devvm:1511` ("Out of a VM, it stops at a link in the destination (README)"): only
  `docs/copying.md`.
- `design/requirements.md:354` ("two `DOCKER-USER` rules allow it (README)"): now
  `docs/installation.md:19-26`.
- `install.sh:47` ("see the prerequisites in .../README.md"): holds for Debian and Ubuntu
  (README:69-70); Rocky's line is in `docs/installation.md:14`.
Corrected wording for README:121-122: "`devvm ssh -A` is refused unless
`DEVVM_SSH_FORWARD_AGENT=1` stands in `~/.config/devvm/site.env`". The messages themselves are
code (see the questions below).

**F18. "none is forwarded" leaves out what devvm lets through.** README:46 "By default none is
placed in the machine and none is forwarded.", README:120-123 "What can change that: a folder you
share, the shared checkout's own `.git/config`, and a Claude Code token you opt into." Port and
socket forwardings are not refused: a `RemoteForward` of the user's `~/.ssh/config` stays, and
`devvm ssh -R /tmp/a.sock:$SSH_AUTH_SOCK` does what `-A` does (`docs/push-fetch.md:48-52`;
`devvm:1830-1838` checks only agent, X11 and local command). Corrected wording, added to the
list: "... and a port or socket forwarding of your own (`-R`, or a `RemoteForward` line of your
SSH configuration), which devvm leaves as it is."

**F19. "Network. A VM sits on libvirt's default network; devvm does not restrict what a machine
reaches."** README:137-138. The first half is about VMs only; for containers the point says
nothing, though devvm decides there: a Docker machine gets a network of its own without traffic
between containers and no published port, a Podman machine's sshd is published on 127.0.0.1
(`devvm:4235-4244`), and `create` warns about the host's FORWARD policy (`devvm:4164-4165`).
"Does not restrict what a machine reaches" (outward) holds for all three. Corrected wording: add
"A container's network is its tool's; who reaches a container, and what a Podman machine reaches
of the workstation: [docs/containers.md](docs/containers.md)."

**F20. "The guest's image" leaves out what a container takes.** README:166-168 "A VM also takes
any cloud image ... by URL with its checksum". A container takes the six short names (key `oci`,
`images:11-13`) or an OCI reference (`docs/containers.md:39-40`); the short names are pinned to a
dated build only for a VM (README:39 says so), a container's base is "a tag that its publisher
keeps updated" (`images:12-13`). Corrected wording, added: "A container takes the short names
too, there as the distribution's current container image, not a dated build, or an OCI
reference."

**F21. The comparison names three sources; the table uses two.** README:58-59 "against the
documentation of Docker, of the devcontainer command and of libvirt's own tools". Every cell of
the middle column comes from way A (the workstation: rows of README:45-47) or way C (libvirt by
hand: the others) of `spares.md`; none from way B. The table's lead (README:33-34) does not say
which way a cell means. Corrected wording for README:33-34: "the middle column says what each
takes without devvm: with a VM made by hand with libvirt's tools, or, where it says so, on the
workstation itself."

## Sentences outside the sections named after one variant: for which variants they hold

| Lines | Sentence (short) | Holds for | Says so? |
|---|---|---|---|
| 12-14 | root, packages, Docker in the machine | VM (a container has no Docker) | yes: "by default", "a virtual machine" |
| 15-17 | credentials stay out | all | "by default" stands above; holds beyond the default |
| 18 | each branch or worktree its machine | all backends; not after `use`, `-n` | "by default" |
| 19-20 | checkout shared at `/workspaces/<folder>`, same owner | shared checkout, VM and container; not agent machines, not `--from` | "by default" |
| 23-26 | the four commands | `create`: refuses where agent machines are the default (said at 91-94); `reset`: VM, says so | partly |
| 38 | `setup` names what is missing | hosts of the three families; with Podman or Docker installed it does not stop | the second at 96-97 |
| 39 | `debian:13`; pinned builds | default all; pinning VM | yes ("For a VM") |
| 40 | size proposal | all; disk VM | yes |
| 41, 42, 44 | `ssh`, host key, uid | all (`devvm:4275`, `4583`, `1107-1113`) | no need |
| 43 | `sudo`, Docker | says VM and container | yes |
| 45 | shares served as the user | VM | yes ("In a VM"); a container's case is at 134-136 |
| 46 | keys and logins | all | "By default" |
| 47 | "clean", `reset` | VM, not on Ubuntu 24.04 hosts with a share | VM yes; the host no (F2) |
| 48 | `create` returns when set up | all, without `--no-wait` | no; minor |
| 49 | `destroy`, `prune` | `destroy` all ("disk, snapshots": VM); `prune` VM images and container images | not said; minor |
| 50 | the machine a command acts on | all | - |
| 64-97 | hosts, install, `setup` | VM path; containers at 96-97 | yes |
| 106-115 | the first `create`, `ssh`, `reset`, `destroy` | default VM with shared checkout, not on Ubuntu 24.04 (F2) | the VM by example; the host no |
| 119-124 | credentials | all; "`setup-dev` also copies the git name": ordinary machines only | not said here (said at 186, 193) |
| 125-129 | shared checkout writable, `.git` included | shared checkout, VM and container | yes ("The shared checkout") |
| 130-136 | root in the machine | says VM and container | yes |
| 137-138 | network | first half VM | F19 |
| 139-140 | `.devvm/` runs on the workstation | all; for `--from` after the trust question (173-174) | no; minor |
| 141-143 | host key stays; AppArmor rule | "ordinary machine" said; the rule: VM whose shares devvm serves | host said, VM not |
| 200-201 | `stop`, `start`, `save` | says VM for `save` | yes |
| 202-204 | snapshots | says VM | yes |
| 205-207 | `devvm test` | says VM; a container and a machine from a remote take `test --no-reset` (`devvm:6086-6091`) | VM yes |
| 208-212 | `cp`, limits, passphrase, `ls`, `--help` | all (disk limit: VM) | - |

## Questions about the code itself

- `devvm:1505`, `1511`, `2386`, `2401`, `defaults.env:22`, `27` name the README for content that
  is now under `docs/` (F17). Should the messages name the documents?
- `devvm:4734-4737`: a Docker that is installed and does not work lets `create` end with "is
  ready". Is that meant?
- `devvm:728-734`: the machine's name comes from the folder's name; under `qemu:///system` two
  users with folders of the same name on the same branch address one VM. Is a check against
  another user's VM wanted (the host key and `known_hosts` are per pool, so `ssh` would fail on
  the key; `destroy` would not)? Not tried.
- `devvm:1324`: the download of a system image reads the user's `~/.netrc`
  (`--netrc-optional`). It stays on the workstation; noted since the README says what of the
  workstation's logins devvm uses.

## Checked and found correct

- **Links.** Every relative link of `README.md` and of the fourteen files under `docs/` points to
  a file that exists, and every anchor to a heading that exists (checked by script over all
  `[text](target)`); `docs/installation.md#prerequisites`, `docs/configuration.md#the-guests-image`,
  `../images`, `LICENSE`, `design/`, `design/research/benefits-readme/spares.md` included. The
  fourteen rows of "Where the rest is" match the fourteen files.
- **The old text.** Every line of the old README from line 21 on stands in a file under `docs/`
  at dab9e9f (compared line by line; the old file has 1236 lines, not 1290 as
  `draft-notes.md:22` says). Of the old opening, all dropped statements are listed in
  `draft-notes.md:24-31`; the others are in the README (guests, shared checkout, further folders
  and volumes, unshared, the Claude Code token, `.devvm/`).
- **Corrections under `docs/`.** `--help` outside a repository (`devvm:1093`,
  `tests/unit/cli.sh:98-107`); the container image's packages (`container/Containerfile:17`,
  `27-28`); `curl` and `python3` (`devvm:1324`, `5568`; not among `devvm:118`); QEMU's user on
  Rocky (`devvm:77-79`); `status` and `ip` for a container (`devvm:5133-5134`, `1720-1721`); the
  eleven changed references each point to the file that holds the old section.
- **First screen.** The first sentence equals the product statement's. Passwordless `sudo`, the
  group `docker`, the public key (`cloud-init/user-data.tmpl:14-21`); no credential in the
  user-data (`cloud-init/user-data.tmpl:2-5`); `/workspaces/<folder>` (`devvm:1994`,
  `defaults.env:67-68`).
- **"What devvm settles", right column.** Install line and group (`devvm:65-75`, `149-159`);
  `debian:13`, six names, sha256, "it is not used" (`defaults.env:49`, `images:18-23`,
  `devvm:1325-1330`; `./devvm images` lists the six); 8 cores, 16384 MB, 80 GB, Enter
  (`defaults.env:11-13`, `devvm:1681-1707`; no disk for a container, `devvm:4215`); `ssh` starts in
  the checkout (`devvm:1794-1810`); host key made on the workstation and
  `StrictHostKeyChecking=yes` (`devvm:1415-1421`, `4583`, `4275`); shares served as the user, else
  a warning (`devvm:2239-2254`, `2220-2227`, `4516-4526`); the end of the log on failure
  (`devvm:4730-4741`); `prune` and 7 days (`devvm:5555`, `5557-5591`); `ls` and its mark (help).
  Middle column against `spares.md`: S1 (C0), S2 (C2), S3 (C4, C6), S4 (C7), S5 (C8), S6 (C5),
  S7 (C9), S8 (A), S10 (A4), S14 (C13), S15 (C6c); the three that differ are F5 to F7.
- **"A first machine".** Hosts (`design/requirements.md:346-355`); the apt line (`devvm:71`,
  `73`); `install.sh` links into `~/.local/bin` and pulls when run again (`install.sh:14`,
  `28-30`, `39`); the three questions and "about 100 GB" (`devvm:479-503`); packages missing:
  nothing written (`devvm:435`, `460-467`); the pool's default and
  `sudo install -d -o USER FOLDER` (`devvm:459`, `541-545`); Enter is yes on a first run and the
  refusal names `--no-agent` (`devvm:472-475`, `4444-4448`); with a container tool `setup` goes on
  and ends with `create --backend TOOL` (`devvm:461-463`, `572-575`, `590`); the order of
  `create` (`devvm:4492`, `4505`, `4540`, `4603`, `4635`); the two quoted outputs (`devvm:2082`,
  `3189` with `4902`); user `dev` (`defaults.env:61`); the machine's name `myproject-main`
  (`devvm:734`, `1073`).
- **"What the machine can reach".** The three ssh options against the user's configuration and
  the refusal of `-A` (`devvm:1417-1421`, `1838-1888`); `setup-dev` copies name and e-mail
  (`devvm:6515-6516`); `.git` and a worktree's common git folder are shared writable
  (`devvm:1993-2003`); `reset` does not revert shared folders (`docs/commands.md:45-46`; the
  snapshot is the VM's); virtiofsd 1.13, system libvirt, not root (`devvm:2239-2254`); Ubuntu
  22.04 and 24.04 (`design/requirements.md:299`, `376`); the refusal for Docker and rootful
  Podman (`devvm:2159-2175`, `4203-4208`); the network (`defaults.env:43`); `.devvm/commands.sh`
  is sourced on the workstation (`devvm:1456-1459`); the host key stays (`devvm:5262-5268`); the
  AppArmor rule with `sudo` (`devvm:2379`, `2395-2402`), which no command removes (no code that
  deletes it found).
- **"Which machine when" and its sections.** `--backend`, `--image`, `-n`, `use`, `--from`,
  `--agent`, `--gpu`, `DEVVM_SHARE_WORKSPACE=0`, `DEVVM_MOUNTS` (help; `devvm:4415-4428`,
  `3464-3479`; `defaults.env:63-78`); shares listed before anything is made (`devvm:4505`,
  `4218`, both before the download and the image's build); the clone without credentials
  (`devvm:4643-4651`); the trust question, asked again for a changed content
  (`devvm:3590-3627`); `--gpu` refused for a VM (`devvm:4403-4406`) and covered by
  `tests/unit/containers.sh` only (no `--gpu` in `tests/e2e/`); the agent machine shares nothing
  and keeps its mark (`devvm:4450`, `4620-4621`, `1066`); `--parts git`
  (`devvm:6483-6485`, help); the token on standard input (`devvm:6524-6535`).
- **"Day to day".** `save` (`devvm:5355-5358`, help); `snapshot -u`, `reset NAME` (help,
  `devvm:5035-5043`); Ubuntu 24.04 (`devvm:4861-4883`); `devvm test` (`devvm:6064-6100`, help);
  `cp` (`devvm:5673`); the limits, which a project's file cannot raise (`defaults.env:15-19`,
  `devvm:1000`, `1632-1646`); the passphrase prompt (`devvm:4723-4725`).
- **"Developing devvm".** `tests/run.sh` (`tests/run.sh:2-10`, `25`); the hook
  (`.githooks/pre-push`, `docs/developing.md:19`); the nested host (`.devvm/provision.sh:3`);
  `LICENSE` is MIT.
- **Nothing only specified reads as built.** `--gpu` for VMs is said to be absent
  (`docs/containers.md`), the README's `--gpu` sentence carries "no end-to-end test covers it",
  and the comparison carries "on paper, not by trial".
- **Motives.** Beyond F9 and F10 the README states none of the owner's; `why.md`'s `[answered]`
  lines (the token against repeated logins, `why.md:51`) match README:195-196 in substance.

## Not checked

- Nothing was run on a machine: every output is read from the code, not seen. The outputs of
  `setup` and `create`, the refusals, and the behaviour on Ubuntu 24.04, 26.04 and Rocky hosts are
  from the code and its comments.
- "rootless Podman maps root to an id of yours" (README:134-135): the code passes
  `--userns=keep-id --user 0:0` (`devvm:4247`) and its comment says root is "the container's
  own"; which id of the host that is was not looked up in Podman's manual.
- Whether AppArmor's unix-socket mediation is on Ubuntu 26.04 only: from the comment
  `devvm:2334-2335` ("as on Ubuntu 26.04").
- That `https://github.com/modama-rdm/devvm/issues` is where questions are wanted
  (`draft-notes.md:110`: no source), and the external links of `docs/`: not fetched.
- `tests/run.sh unit` was not run; the tests cited were read.
- The count of top-level commands, and the files of the research folder the brief does not name
  (among them `outline.md`, `readers.md`, `arguments.md`, which `draft-notes.md` cites).

## True, but of little use to the README's readers (suggestions)

- README:58-60, the link to `design/research/benefits-readme/spares.md`: a working paper in the
  agents' notation (Q1, `DEC`, `HID`), with a path of another machine in its head; a user gains
  nothing from it. The sentence "on paper, not by trial" can stand without the link.
- README:65, "(Ubuntu 22.04 has an install line, and is tried as a host in unit tests only)": a
  statement about devvm's tests in the line that says where it runs; "Ubuntu 22.04 is not tried
  with VMs" says what the reader needs.
- README:179-180, "(`--gpu`; no end-to-end test covers it)": test coverage in a user's overview;
  it belongs in `docs/containers.md` or "Developing devvm".
- README:211, "An SSH key with a passphrase needs no ssh-agent at a terminal: ssh asks.": answers
  a question only a reader of the old behaviour has.
- README:241-242, "devvm can be developed in its own VM, which is then a devvm host with nested
  VMs": for devvm's developers, and `docs/developing.md:51` holds it.
- README:245-246, "Coming from the version in the data management system repository": for the
  few who used that version; the table at README:230 already links the document.
