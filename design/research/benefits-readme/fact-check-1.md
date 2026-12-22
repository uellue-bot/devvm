# Fact check of the README draft and the corrections under docs/

Step 11 of the benefits run (brief `briefs/11-fact-checker.md`, rules `briefs/00-rules-for-all.md`).
Checked: `README.md` in the working tree (= e524a01) and `git diff dab9e9f -- docs/`, against the
code of the worktree. Not reviewed by a person. Line numbers: `README.md` of the working tree,
`devvm` of the worktree.

## Findings

### First screen and variants

The variants, listed from the code before reading `product-statement.md`: backend (libvirt VM;
Podman or Docker container: `devvm:4403-4406`, help of `create`); how the checkout reaches the
machine (shared, `DEVVM_SHARE_WORKSPACE=1`; unshared with `push`/`fetch`; cloned from a remote,
`create --from`: `defaults.env:63-67`, `devvm:1061-1064`); ordinary or agent machine
(`devvm:4436-4450`); guest (six short names, a cloud image URL for VMs, an OCI reference for
containers: `images:18-23`, `devvm:1231`); which machine (branch, `-n`, `use`: `devvm:1069-1105`);
`setup-dev` parts; what a project adds (`.devvm/`).

- **F1** README 3-5 and 10-20. "with the checkout shared into it" and the four bullets name the
  backends but not the agent machine, the machine without a shared checkout, or the machine from
  a remote. A reader who stops before the second heading does not learn that these variants
  exist (agent machines first appear at line 91, the other two at line 150). Source:
  `devvm:4436-4450`, `defaults.env:63-67`, help of `create --from`. Suggested addition after
  line 20: "Instead of sharing the checkout, a machine can get commits by `devvm push`, clone
  its repository from a Git remote, or be an agent machine for a coding agent, which shares
  nothing with the workstation."
- **F2** `product-statement.md:32` versus the code. The statement says "Podman (rootless) maps
  root of the machine to an id of the user; Docker does not". Podman run as root (devvm as
  root) does not map either, and a writable shared folder is then refused as for Docker
  (`devvm:2153-2155`, `2166-2171`). The README (line 135) has it right; the product statement
  misses it. The statement also does not count the libvirt connection (`DEVVM_LIBVIRT_URI`,
  `qemu:///system` by default, `defaults.env:42`) on which serving shares as the user depends
  (`devvm:2219`, `2255`); the README names it as "the default system libvirt" (line 130). No
  difference the other way: every axis of the statement is in the code.

### Statements and their scope

- **F3** README 50: "Two clones of a repository on the same branch name the same machine." and
  README 18 "named after repository and branch". The name is the folder name of the main
  checkout plus the branch (`devvm:728-734`, `devvm:1070-1074`), not the repository: two clones
  in folders of different names get different machines; two different repositories in folders
  of the same name share one. Corrected: "named after the checkout's folder and branch" and "Two
  clones in folders of the same name, on the same branch, name the same machine."
- **F4** README 16 "devvm's connections pass none on" and 122-124 "What can change that: a folder
  you share, the shared checkout's own `.git/config`, and a Claude Code token you opt into."
  Port forwardings are left as they are: a `RemoteForward` in `~/.ssh/config`, or `devvm ssh -R
  /tmp/a.sock:$SSH_AUTH_SOCK`, forwards the agent and is not refused (`docs/push-fetch.md:49-53`;
  `devvm:1417-1420` sets only ForwardAgent, ForwardX11, PermitLocalCommand). Corrected, at the
  end of 122-124: "..., a Claude Code token you opt into, and a port or socket you forward
  yourself (`-R`, `RemoteForward`)." A related detail: a `ForwardAgent` line with a socket path
  in the user's configuration makes devvm refuse the connection, not switch it off
  (`devvm:1882-1884`); "whatever the user's SSH configuration says" (121) is otherwise right.
- **F5** README 47 (row "How do I get back to a fresh state?") and 108-109. "In a VM, `create`
  takes the snapshot "clean"" and "it ends with `... is ready, with snapshot "clean" to return
  to.`" On a host whose QEMU cannot take a live snapshot of a VM with a shared folder (Ubuntu
  24.04), `create` ends "is ready, without the snapshot "clean"" (`devvm:4886-4897`,
  `4901-4907`, `4858-4883`). Line 203-204 says so for `snapshot`, not for `create`. Corrected
  row: "... `create` takes the snapshot "clean" (on Ubuntu 24.04 hosts with a shared folder it
  names the commands to take it with the VM off) ...".
- **F6** README 43 "In a VM, Docker is installed and checked before `create` returns". `wait`
  prints Docker's version, or "Docker is installed but not working", and goes on: a Docker that
  does not work does not stop `create` (`devvm:4732-4741`). Corrected: "installed, and its
  version shown before `create` returns".
- **F7** README 44 "The machine's user has the workstation user's uid and gid (from 1000 up)."
  The code gives the user's ids if they are 1000 or above, else 1000 (`devvm:1110-1113`).
  "(from 1000 up)" does not say what happens below. Corrected: "the workstation user's uid and
  gid (an id below 1000 becomes 1000)".
- **F8** README 82-84. `setup` asks for pool, key and the agent default, and, if the answer is
  yes, for "Login of the agent account" (`devvm:513-522`, the question at 517). The first run with Enter (yes) asks
  that fourth question. Corrected: "... and whether machines are agent machines by default (if
  so, the login of the account they work as)."
- **F9** README 113 "`devvm reset` # lists unpushed work in the machine's home folder and asks,
  then reverts". It asks only when there is unpushed work (`devvm:5051-5055`). Corrected: "lists
  unpushed work in the machine's home folder and, if there is any, asks; then reverts".
- **F10** README 130-133 "with virtiofsd ... 1.13 or later and devvm not run as root". The
  condition is that the invoking user is not root: under `sudo` devvm takes `SUDO_USER`
  (`devvm:16-19`) and still serves the shares as that user (`devvm:2256`). Corrected: "and the
  user devvm acts for not root (also under `sudo`)".
- **F11** README 151 and 150. "`create --agent --from REMOTE`" and "`create --from REMOTE`"
  fail without `-n NAME`: "create --from needs the VM's name: devvm -n VM create --from REMOTE"
  (`devvm:1097`, `3488`). Line 172 has the right form. Corrected: "`devvm -n NAME create --agent
  --from REMOTE`", "`devvm -n NAME create --from REMOTE`".
- **F12** README 173-174 "The remote's `.devvm/` runs on the workstation only after devvm listed
  its files and you said you trust that content". `--trust-unread-definition` trusts it without
  listing (`devvm:3588-3590`, help of `create --from`). Corrected: "... only after devvm listed
  its files and you said you trust that content, or you passed `--trust-unread-definition`".
- **F13** README 150 "`DEVVM_SHARE_WORKSPACE=0` at `create`: nothing shared". Folders of
  `DEVVM_MOUNTS` are still shared (`docs/push-fetch.md:3-4`, `defaults.env:69-79`). Corrected:
  "the checkout not shared".
- **F14** README 64 "devvm runs on Linux x86_64 with KVM". A container machine needs no KVM or
  libvirt (`devvm:458-462`, line 96-97 of the README itself). Corrected: "devvm runs on Linux
  x86_64; VMs need KVM. Hosts: ...".
- **F15** README 159-160 "makes volumes on the machine's own disk". For a container, a volume is
  the container tool's volume `NAME-VOLUME`, not on a disk of the machine (`devvm:2086-2088`).
  The section is not named after one variant. Corrected: "makes volumes in the machine (on a
  VM's disk, or the container tool's volumes)".
- **F16** README 49 "`prune` deletes system images unused for 7 days." It deletes base images
  that no VM disk and no current setting uses and that were not downloaded or used in the last
  7 days, and devvm's container images no container uses (help of `prune`, `devvm:1538-1540`).
  "unused for 7 days" reads as if an image of a living VM could go. Corrected: "`prune` deletes
  system images that no machine uses and that were not used for 7 days."
- **F17** README 49 "`destroy` asks, then removes all three." For a container there is no disk
  and no snapshot; it removes the container and its volumes (`devvm:4346`). The row is not
  marked VM-only. Corrected: "removes all three (a container: it and its volumes)."

### Motives, readers and the time before

- **F18** README 7-9 "It is for developers and research software engineers on a Linux
  workstation whose project needs root, system packages or Docker for its services and tests,
  or who let a coding agent work on it." A sentence of whom it is for. Lines of `why.md` behind
  parts of it: "services ... and Docker-based tests" `[record]` (why.md:74-75, e11fd57, agent
  co-written); "system-wide installs" `[record]` (why.md:32-36, agent-written); "a developer with
  a coding agent" `[record]` (why.md:112-115, the requirements' table, agent-written); "VM in VM
  where Claude can go ham" `[answered]` (why.md:71-72, a hope, not whom it is for). "research
  software engineers" and "on a Linux workstation" as an audience have no `why.md` line
  (draft-notes.md:101-102 names another file, marked `[assumed]` there). `product-statement.md:20-26`
  leaves the purpose out for this reason. Finding: the audience rests on `[record]` lines
  written by agents and one assumption. Corrected, without a motive: "It suits a project that
  needs root, system packages or Docker for its services and tests, or a coding agent at work
  on it, on a Linux workstation." (and drop "research software engineers" until the owner
  confirms it).
- **F19** README 9-10 "Today that work runs directly on the workstation, or in a container made
  for the project." Rows: spares.md Way A (line 56-66) and Way B (68-80); why.md:32-39
  `[record]`. The profile behind it is "not on record; assumed by the session" (spares.md:18).
  The sentence states it as a fact about the reader. Corrected: "Without it, such work
  typically runs ..." or keep and mark the assumption in the hand-over.
- **F20** README 33-34 and the middle column. Line 9-10 says the reader works on the workstation
  or in a container (ways A and B); nine of thirteen rows of "Without devvm" describe a VM made
  by hand (way C: rows "What do I install first?" C0/C1, image C2, size C4/C6, login C7, host
  key C8, sudo/Docker C5, owner C9, finished C8, removal C13), and none describes way B. A row
  source exists for each (spares.md S1-S16, 203-220), but the column's subject changes from row
  to row without saying so. Corrected heading of the column: "Without devvm (a VM by hand, or
  on the workstation)", and line 33: "the middle column says what each takes with libvirt's own
  tools, or on the workstation itself".

### Links and messages

- **F21** The phrase "Shared folders are served as you", which `devvm:2386`, `devvm:2401-2402`
  and `defaults.env:27` name as a place in the README, is no heading of the README; it is a bold
  paragraph of `docs/shared-folders.md:93`. Known to the drafter (draft-notes.md:12-15, 106-107).
  The seven headings the brief names exist under exactly these names (README 157, 164, 170,
  177, 184, 191, 237).
- **F22** Places that devvm's messages send to the README for a detail the README no longer
  holds: `devvm:1505` and `defaults.env:22` (`DEVVM_SSH_FORWARD_AGENT`, now
  `docs/push-fetch.md:45-47`), `devvm:1511` (cp stops at a link, now `docs/copying.md`),
  `devvm:4164-4165` (the FORWARD policy, "Machines in containers": the README section does not
  name it, `docs/containers.md` does), `install.sh:47` ("the prerequisites in README.md": Rocky's
  line is only in `docs/installation.md`), `tests/run.sh:15` (`act`, "Developing devvm": only
  `docs/developing.md:38`). Each README section named links the document, so a reader gets
  there in one step. See question Q1.

## Questions about the code itself

- **Q1** Should devvm's messages and comments (`devvm:1505`, `1511`, `2386`, `2401`, `4164-4165`,
  `defaults.env:22`, `27`, `install.sh:47`, `tests/run.sh:15`) name the file under `docs/`
  instead of the README?
- **Q2** `cmd_wait` reports "Docker is installed but not working" and returns success
  (`devvm:4737-4741`); `create` then says the VM is ready. Intended?
- **Q3** `docs/installation.md:6-7` lists Ubuntu 22.04 among the supported hosts;
  `design/requirements.md:354` says "as a host only in unit tests in a container, not with
  VMs" (already noted, draft-notes.md:62-66, 108-109). The CI matrix (`.github/workflows/tests.yml:38`)
  runs unit tests on 22.04 only.
- **Q4** `container/Containerfile:20-25`: Rocky 10 gets catatonit, not tini. The corrected list
  in `docs/containers.md:42-43` still says "tini" for all (a correction of item 2 that stops
  short). Suggested: "tini (catatonit on Rocky 10)".

## Checked and found correct

- Commands, options, paths: `devvm create/ssh/reset/destroy/setup/use/images/test/cp/save/
  snapshot -u/stop/start/ls/--help/setup-dev --parts/add-work/push` exist as written (help,
  `devvm --help` output). The apt line and `usermod` line (README 69-70) equal
  `devvm:65-75`, `155-158`. `git clone` URL and `install.sh` (README 77-78) equal
  `install.sh:6-7`, `13-14`, `27-38` (links into `~/.local/bin`, pulls again when re-run).
- Setup (README 82-97): `~100 GB per VM` (`devvm:478`), pool default
  `/var/lib/libvirt/images/devvm` (`devvm:458`), `sudo install -d -o USER POOL`
  (`devvm:541-544`), "Nothing was written" (`setup_stop`), Enter = yes on a first run
  (`devvm:472-473`), the refusal naming `--no-agent` (`devvm:4444-4448`), the container route
  and its last line (`devvm:459-462`, `571-576`).
- Messages quoted: "shares ... at ..., writable" (`devvm:2082`), "is ready, with snapshot
  "clean" to return to." (`devvm:3172`, `4903`), "Make VMs agent machines by default?"
  (`devvm:503`).
- Table rows: install line per family (`devvm:62-75`); six short names pinned with sha256,
  default `debian:13` (`images:18-23`, `defaults.env:49`; `./devvm images` printed the six);
  size 8/16384/80, disk only for VMs (`defaults.env:11-13`, `devvm:1630`, `4215`, `1700-1705`);
  host key made on the host and checked (`devvm:1413-1420`, `4274-4276`, `1782-1784`); passwordless
  `sudo` (`cloud-init/user-data.tmpl:19`); no Docker in a container (`devvm:4220-4229`); wait
  fails with the last 30 log lines (`devvm:4732-4744`); `destroy` keeps an ordinary machine's
  host key, removes an agent machine's (`devvm:5266`, `4344`); `ls` marks the own machine (help).
- Credentials: ForwardAgent/X11/LocalCommand off and checked (`devvm:1417-1420`, `1849-1888`);
  `-A` refused unless `DEVVM_SSH_FORWARD_AGENT=1` in site.env, always for an agent machine;
  `setup-dev` copies `user.name`, `user.email` only (`devvm:6514-6515`, `guest/setup-dev.sh:28-29`);
  token only from `DEVVM_CLAUDE_TOKEN_FILE` (`devvm:6518`, `6502`).
- Root in the machine: own virtiofsd on `qemu:///system` with `--translate-uid` (`devvm:2228-2261`),
  warning otherwise (`devvm:2215-2227`); rootless Podman / Docker / rootful Podman and the
  refusal (`devvm:2149-2203`).
- `.devvm/` runs on the workstation: `config.env` and `commands.sh` are sourced (`devvm:1004`,
  `1436`). The shared checkout includes `.git` (spares.md E5; `devvm:1991-2003`).
- AppArmor rule with `sudo`, not removed (`devvm:2375-2404`, `docs/shared-folders.md:118-134`).
- Containers: GPU only for containers (`devvm:4401-4405`), no end-to-end test of `--gpu`
  (`tests/e2e/*.sh` have none; unit `tests/unit/containers.sh:683`); refusals name the way on
  (`devvm:5037`, `6086`).
- Snapshots on Ubuntu 24.04 taken with the VM off, commands named (`devvm:4858-4883`);
  `devvm test` resets, runs `DEVVM_TEST_COMMAND`, exits with its status (help); site limits not
  raisable by a project (`defaults.env:15-19`, help of `init`).
- Developing: `tests/run.sh` default suites private, lint, unit (`tests/run.sh:2-11`, `25`);
  `.githooks/pre-push` exists; `.devvm/` makes a devvm host with nested VMs
  (`.devvm/provision.sh:2-3`); `LICENSE` is MIT.
- Links: every relative link and anchor in `README.md` and in `docs/*.md` resolves (a script
  over all `](...)` targets, GitHub's anchor rule; no broken target). `docs/configuration.md#the-guests-image`
  and `#what-the-machine-can-reach-and-what-it-cannot` exist.
- docs corrections (item 1 `--help` outside a repository: `devvm:1093`, `tests/unit/cli.sh:100-107`;
  item 2 ca-certificates and lsb-release: `container/Containerfile:17`, `27`; item 5 curl and
  python3, not checked by devvm: `devvm:1324`, `5568`, `117-124`; item 7 `qemu` on Rocky:
  `devvm:77-79`; item 9 `status` and `ip` for containers: help of `ip`, `status`). Each new link
  target exists.
- Nothing of the old README is lost: its lines 21-1236 are all in the files under `docs/` at
  dab9e9f (sorted-line diff: only the two new titles and blank lines differ). The opening's
  facts are in the README or listed as dropped in `draft-notes.md:24-31`. A small slip there:
  draft-notes.md:21-22 says "old lines 21 to 1290"; the old README has 1236 lines.
- Nothing only specified or proposed reads as built: `--gpu` carries "no end-to-end test covers
  it"; the comparison carries "on paper"; no line names a feature absent from the code.

## Not checked

- Anything that needs a machine: the output order of a real `create`, the real setup dialogue,
  virtiofsd's version on each host, the AppArmor behaviour on Ubuntu 26.04.
- `tests/run.sh unit` was not run; the claims about the tests were checked from the files.
- The issues of modama-rdm/devvm (none was needed). The GitHub issues link (README 235) was not
  fetched.
- One line of `readers.md` came up in a search across the folder (its line 31); it was not
  used for any finding.

## True, but perhaps not for this reader (suggestions)

- README 58-60, the link to `design/research/benefits-readme/spares.md`: a reader of a tool's
  README gets a research file of how the README was written; the "on paper" note can stay
  without the link.
- README 211 "An SSH key with a passphrase needs no ssh-agent at a terminal": answers one
  person's question (why.md:56-58); a reader without the problem stops at it.
- README 141-143, the AppArmor rule: true and a thing left behind, but only for Ubuntu 26.04
  hosts; the link to `docs/shared-folders.md` alone would do.
- README 245-246, coming from the data management system repository: only for its earlier users;
  the row in "Where the rest is" (line 230) already says it.
