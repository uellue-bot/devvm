# Arguments (step 8)

By the session (Fable 5.2), 2026-12-18. Each row: the argument as a plain claim, its reader
(`readers.md`), its scope, the mechanism, and its sources: the why's line with its marker
(`why.md`), the row of what it spares (`spares.md`, S-rows and E-events) and the inventory rows
(`inventory.md`). No ranking was added (none wished; no area is left without an argument). The two
blind checkers' tables are `arguments-check-1.md` and `arguments-check-2.md`; what became of their
doubts is at the end.

Kinds: **fixed** = a first-hand, relayed or record line of the why that the product statement and
the code bear out; **spared** = a row of `spares.md` where devvm removes a counted event, in the
order of what it removes (a goal undone, a lookup outside the documentation, a concept or a
recovery first); **variant** = what a variant is for and when to choose it; **area** = what a large
or recent area gives its reader.

"VM" means a machine of the libvirt backend; "container" one of the podman or docker backend;
"by default" means a libvirt VM with the checkout shared, as an ordinary (not agent) machine.

| id | kind | argument | reader | scope | mechanism | sources |
|---|---|---|---|---|---|---|
| A1 | fixed | Each git branch or worktree gets a machine of its own without naming it; a machine can also be kept across branches. | R3, R7 | all | the machine is named after the project and the branch; `-n` and `devvm use` name another | why: Pull `[answered]` 1b229a0 "by default one per git branch"; `[record]` d2c34a5; inv D1, D2, D3 |
| A2 | fixed | A coding agent (or a test) can be root, install system packages and run Docker in the machine, and is not root on the workstation. | R4, R2 | VM: its own kernel, Docker inside. Container: root of the machine is not root of the host with rootless Podman only; no Docker inside | passwordless `sudo` and Docker set up in the guest; the work happens in a separate machine | why: Pull `[answered]` 1b229a0 "VM in VM where Claude can go ham"; `[record]` e11fd57 "isolated from the host"; inv C9, C18, M7, M8 |
| A3 | fixed | A new machine needs no new login to Claude Code. | R4 | ordinary machines, on opt-in (`DEVVM_CLAUDE_TOKEN_FILE` in `site.env`); not agent machines | `setup-dev` passes a token of its own, which can be revoked apart from the host's login | why: Push `[answered]` pull request 1 "Logging in to claude over and over again was annoying"; inv J3, L8 |
| A4 | fixed | Services and tests that need Docker's root-equivalent rights or privileged containers run in the machine instead of on the workstation. | R2, R5 | VM (Docker inside is refused for containers) | Docker is installed in the guest; the workstation's user needs no `docker` group for it | why: Before `[record]` first README e11fd57 "Membership in the host's `docker` group is effectively root"; inv C9, M8 |
| A5 | fixed | The checkout is in the machine at `/workspaces/<folder>` as on the workstation, with the same file owner, as in a devcontainer; edits on either side are the same files. | R2, R3 | default; not with `DEVVM_SHARE_WORKSPACE=0`, not agent machines | the checkout is shared read-write; the machine's user has the host user's uid and gid | why: Pull `[record]` c3df199 "like devcontainers"; spares S7; inv F1, F2, F3, C18 |
| A6 | fixed | The owner of a workstation sets upper limits for CPUs, memory and disk that no project's settings can raise. | R9 | all (disk: VMs) | `DEVVM_MAX_*` in `site.env`; `create` stops above them | why: Anxiety `[relayed]` F10 "an upper limit for storage, CPU and RAM"; inv B9, B8 |
| A7 | fixed | A snapshot taken too early can be brought up to date instead of making a second one. | R7 | VM | `snapshot -u` | why: Push `[relayed]` F7 "I have now a dev2 since dev was taken too early"; inv E6 |
| A8 | fixed | An SSH key that needs a passphrase works without starting an ssh-agent: devvm asks for it at the terminal. | R2, R8 | all; `setup-dev` asks once for the whole run | devvm's connections ask at a terminal and say when they wait for it | why: Push `[relayed]` F11 "I don't want to start SSH agents left and right"; inv H8, L9 |
| A9 | fixed | A machine can be a Podman or Docker container instead of a VM: one switch at `create`, and the later commands work the same. | R10 | containers; snapshots, `reset`, `save`, `test` with a reset and Docker inside are refused, each with what to do instead | `create --backend podman\|docker`; every later command finds the backend from the machine | why: Pull `[relayed]` F16 "A switch specified in `create` ..., and after that it works the same"; inv M1, M2, M9 |
| A10 | fixed | Hosts and guests may be Debian, Ubuntu or Rocky; the guest is chosen by a short name or a cloud image's URL with its checksum. | R11 | guests: `debian:13` (default), `ubuntu:22.04`, `24.04`, `26.04`, `rocky:9`, `rocky:10`; URL: VM only; amd64 | the table `images`; `create --image`; messages name the host's own install commands | why: Variants `[relayed]` "all supported stable versions of Debian, Ubuntu and Rocky"; inv C4, C5, C8, B13 |
| A11 | fixed | A remote repository's machine definition runs on the workstation only after it was shown and the person said they trust exactly that content. | R8, R6 | `create --from` | the definition is fetched, shown and asked about once, and again when it changed | why: Anxiety `[relayed]` N9 "do you trust this folder / remote"; inv K2, K3, K6 |
| A12 | fixed | The workstation's SSH agent is not forwarded into a machine, whatever the user's SSH configuration says; `-A` is refused unless the site allows it, and always into an agent machine. | R2, R4, R8 | all | devvm's connections set `ForwardAgent=no`, `ForwardX11=no`, `PermitLocalCommand=no` | why: Anxiety `[relayed]` N1 "Make the state off, refused the default"; spares S10; inv H2, H3 |
| A13 | fixed | A file that root in the machine writes into a shared folder is not root's on the workstation; where devvm cannot arrange that, it warns or refuses and says so. | R2, R4 | VM on `qemu:///system` with virtiofsd 1.13 or later and devvm not run as root: arranged; older virtiofsd (Ubuntu 22.04, 24.04): a warning; rootless Podman: mapped; Docker and rootful Podman: a writable shared folder is refused unless Docker maps ids | devvm runs virtiofsd as the user with the guest's ids mapped to the user's | why: Anxiety `[relayed]` N10 "Yes let's fix that here", "I'd state it openly"; spares S8; inv F6, F7, F8, M7 |
| A14 | fixed | A machine lives as long as its user likes: it can be stopped, saved to disk across a host reboot, and kept under a name of its own. | R7 | `save`: VM; `stop`, `use`: all | `save`, `start`, `use` | why: Anxiety `[record]` d2c34a5 (a colleague "read 'disposable' ... as short-lived"); inv E1, E2, E3, D3 |
| A15 | fixed | Copying a file or folder into or out of a machine follows the rules of `docker cp`. | R6, R8 | all; the machine must run | `devvm cp` | why: Habit `[relayed]` F14 "follow docker here"; inv G6, G7, G8 |
| A16 | fixed | An agent machine holds nothing of the workstation: no shared folder, no forwarded agent, none of the person's git identity; it clones its repositories itself and can take further ones. | R8 | agent machines (`create --agent --from`), VM or container | a mark set at `create` for the machine's life, read before any project file | why: Variants `[relayed]` F15; `[record]` pull request 25; inv L1, L3, L4, L10 |
| A17 | fixed | Each step ends by naming the next command, and devvm's messages say what to do in its own words where libvirt's would not. | R12, R2 | all | `install.sh`, `setup`, `create` print the next step; prerequisite hints come in the order to follow | why: Push `[record]` modama-rdm/devvm#16 "I liked the guidance after `./install.sh` - next step is clear"; inv B6, B13, O4, O5 |
| A18 | spared | The machine cannot use the workstation's SSH keys, git login or other credentials: none is placed in it and none is forwarded. On the workstation itself, whatever runs has them all. | R2, R4 | all; the opt-in Claude token (A3) and the copied git name and e-mail are the exceptions, and the default shared checkout is reachable (A30) | nothing but a public key goes into the guest; forwarding is off on every connection | spares S10 (goal undone in way A); inv H2, H9 |
| A19 | spared | What to install is named by devvm for the host at hand, in the order to do it. Without it, libvirt's own documentation does not say which packages a first VM needs. | R2 | hosts Debian, Ubuntu, Rocky; other hosts get Debian's line | `setup` and every command that uses libvirt check and print the line | spares S1 (a lookup outside); inv B13, B14, A3 |
| A20 | spared | Which system runs in the machine, where it comes from and whether the download is genuine are settled: a release pinned with its checksum, refused on a mismatch. | R2 | VM; the six short names; a URL needs its checksum | the table `images`; sha256 check before use | spares S2 (a lookup outside, a decision without a default); inv C4, C6 |
| A21 | spared | `sudo` and Docker work in the machine when `create` returns; nobody writes the machine's first-boot configuration. | R2 | VM (Docker); `sudo`: all | cloud-init data that devvm ships; packages per guest family | spares S6 (a concept, lookups outside); inv C9, C18 |
| A22 | spared | The login goes to the right machine: devvm makes the machine's host key on the workstation and checks it at every connection, so no unknown key is accepted on trust. | R2 | all | the key is generated on the host, given to the guest and pinned | spares S5; inv H1 |
| A23 | spared | The machine returns to its fresh state with one command, and `reset` first lists work in the machine that would be lost and asks. | R2, R5 | VM | `create` takes the snapshot "clean"; `reset` reverts to it; unpushed commits and changed files are listed first | spares S12 (recoveries in way C); inv E6, E8, E9 |
| A24 | spared | `create` returns when the machine is set up, not when it has booted, and a failed set-up fails `create` with the end of the log. | R2 | all | `create` waits for SSH and cloud-init and the project's provisioning | spares S13 (feedback missing in way C); inv E4, C17, C1 |
| A25 | spared | The size is proposed, shown with where each value comes from, and confirmed with Enter. | R2 | VM: CPUs, memory, disk; container: CPUs, memory; at a terminal | defaults 8 CPUs, 16 GB, 80 GB | spares S3 (a decision without a default in way C); inv C3 |
| A26 | spared | Logging in is one command, and the shell starts in the project's folder. | R2 | all | `devvm ssh` | spares S4 (a value to carry in way C: the address); inv H6, F16 |
| A27 | spared | Removing a machine is one command that takes its disk and snapshots with it; unused system images go with `prune`. | R2 | all; the ordinary machine's host key stays (E6) | `destroy`, `prune` | spares S14; inv E11, C19 |
| A28 | spared | On a workstation shared with others, a command acts on the checkout's own machine unless told otherwise. | R2, R9 | all | the name from the branch; `ls` marks this checkout's machine | spares S15 (noted); inv D1, D4 |
| A29 | variant | A VM is the default: its own kernel, Docker inside, snapshots and reset. A container needs no libvirt, starts from the distribution's container image and can get the host's NVIDIA GPUs; it shares the host's kernel and has no snapshots. | R10, R2 | as stated; `--gpu` has no end-to-end test | `--backend`, `--gpu` | product statement; why: Variants `[derived]` (no words of the owner on when to take which); inv M1, M5, M8, M9, M10, M12 |
| A30 | variant | A shared checkout is the default and makes editing on the workstation and running in the machine one tree; it also means the machine can change the checkout, its git hooks included. A machine that must not reach the checkout is made unshared and gets commits by `push`. | R6, R2 | shared: default; unshared: `DEVVM_SHARE_WORKSPACE=0` at `create`; fixed for the machine's life | `push`, `fetch`; the machine's keys stay on the host | product statement; spares S9 (not settled by the product, E5); why: Variants `[record]` e11fd57, c3df199; inv F1, G1, G2, G4, G5, F15 |
| A31 | variant | A machine made from a Git remote needs no checkout on the workstation: it clones its repository itself and can push from inside with credentials of its own. | R8 | `create --from`, with `-n` | the definition is stored for the machine in the pool | why: Variants `[record]` pull request 25; inv K1, K4, K6, L4 |
| A32 | area | The project's tests run from a known state with one command that exits with the tests' status. | R5 | VM from a checkout; containers and machines from a remote only with `--no-reset` | `devvm test` resets to a snapshot and runs `DEVVM_TEST_COMMAND` | inv I1, I2, I4; requirements F8 `[record]` |
| A33 | area | A project carries its machine's settings, its provisioning script and its own commands in `.devvm/`, so that every checkout's machine is set up alike. | R3, R13 | all; the folder is code that runs on the workstation, as a Makefile is | `.devvm/config.env`, `provision.sh`, `commands.sh` | inv N1, N2, N3, N4; requirements F9, N9 `[record]` |
| A34 | area | `setup-dev` puts the git identity, Claude Code and a chosen set of tools into a machine; each part can be left out. | R4, R12 | ordinary machines; Debian, Ubuntu, Rocky guests | `setup-dev --parts` | why: Push `[record]` modama-rdm/devvm#16 "I don't always need claude, but git identity is almost always useful"; inv J1, J2 |
| A35 | area | devvm is developed and tested in its own machines: unit tests without VMs and end-to-end tests with real ones. | R13 | unit: run here, 661 passed; end-to-end: in CI for three guests, not run here | `tests/run.sh` | why: Pull `[answered]` pull request 1 "Make sure devvm is self-hosting"; inv N5, P1, P2, P3 |

## What the checkers found

Two blind checkers (`arguments-check-1.md`, `arguments-check-2.md`) checked every row. One doubted
13 rows, the other 18; 9 rows were doubted by both (A1, A2, A6, A9, A11, A18, A21, A23, A31), 22 by
at least one. No row was found false as a whole: every doubt is a scope that was too wide or a word
that claimed too much. None was left out; each is corrected below against the lines the checkers
cite, and **the correction holds over the table's wording**. Rows not listed stand (A10, A12, A14,
A15, A17, A20, A22, A24, A25, A29, A30, A32, A33, A34). Neither checker found a duplicate except
A4, which one calls a duplicate of A2 for the reader R2: the text strikes them together (pressure
point 1). "Recognised" was "unclear" for the reader who lives in the before (R2) on A8, A12, A13,
A20, A22 and A28: those go to the body, not the first screen.

| id | doubted by | corrected wording or scope | source |
|---|---|---|---|
| A1 | both | Each branch of a checkout, and each of its worktrees, gets a machine of its own by default. The name is the repository's folder name plus the branch, with punctuation turned into `-`: two clones of one repository on the same branch, or branches that differ only in punctuation, name the same machine unless `-n` or `devvm use` is given; a checkout on no branch has none | `devvm:734`, `1073`, `1092-1103` |
| A2 | both | Not root on the workstation: in a VM where devvm serves the shared folders itself (A13) or nothing is shared writable; in a container with rootless Podman, or Docker that runs rootless or with userns-remap. Where libvirt serves a writable shared folder as root (virtiofsd older than 1.13, devvm run as root), root in the VM can leave a setuid-root program there, and devvm warns | `devvm:2161-2166`, `2206-2227`, `2255-2266` |
| A3 | one | Ordinary machines: `DEVVM_CLAUDE_TOKEN_FILE` (in any settings file), sent by `setup-dev` with its part `claude`. Agent machines: a token per machine with `setup-dev --claude-token-file FILE` | `devvm:6127-6132`, `6176-6183`, `6516-6535` |
| A4 | one | In a container, Docker's packages are left out and `create` says so; not "refused" | `devvm:4220-4230` |
| A5 | one | Same owner for a host user whose uid and gid are 1000 or more; a lower one becomes 1000 in the machine | `devvm:1110-1113` |
| A6 | both | Each user can set, in their own site settings (`~/.config/devvm/site.env`), upper limits per machine for CPUs, memory and disk that a project's settings cannot raise. Not a total over machines; the environment can set them too | `devvm:173`, `999-1007`; `defaults.env:15-19` |
| A7 | one | VM; on hosts whose QEMU cannot snapshot a running VM with a shared folder (Ubuntu 24.04's), the snapshot is refused with the commands to take it while the VM is off | `devvm:4842-4851`, `4866-4883` |
| A8 | one | A key that needs a passphrase works without an ssh-agent at a terminal: ssh asks, at each connection; `setup-dev` on an agent machine asks once for its whole run. Connections devvm makes under a time limit cannot ask | `devvm:1426`, `4723-4725`, `6211-6219` |
| A9 | both | Add to the scope: a writable shared folder, the default shared checkout included, only with rootless Podman or a Docker that maps ids; otherwise `create` refuses it and the machine is made unshared. Docker inside is left out, with a line saying so | `devvm:2159-2205`, `4200-4206`, `4227-4229` |
| A11 | both | A remote's definition runs on the workstation only after its files were listed, with the command to read them, and the person said they trust exactly that content, or said they trust it unread (`--trust-unread-definition`); a changed content asks again; a remote without `.devvm/` asks nothing | `devvm:3479`, `3584-3602`, `3620-3622` |
| A13 | one | Add to the scope: with a session libvirt (`qemu:///session`) devvm neither serves the shares itself nor warns (libvirt's virtiofsd runs as the user there) | `devvm:2216-2220`, `2247-2263` |
| A16 | one | An agent machine gets no shared folder, no forwarded agent and none of the person's git identity. What goes in: the public key, the user's uid and gid, and a Claude token if one is named for it | `cloud-init/user-data.tmpl:14-21`, `devvm:6176-6183` |
| A18 | both | By default, none of the workstation's SSH keys, logins or tokens is placed in the machine and no agent is forwarded. What can change that: `ssh -A` where the site allows it, a folder shared with `DEVVM_MOUNTS`, the shared checkout itself (its `.git/config`), the opt-in Claude token | `devvm:1864-1881`, `1992-2003`, `2007-2064` |
| A19 | one | devvm names the packages and the group it checks; `curl` and `python3` are used but neither checked nor named (a question about the product). The sentence about libvirt's documentation rests on `spares.md` S1 (on paper), not on the code | `devvm:116-124`, `1324`, `5568-5569` |
| A21 | both | `sudo` works, and Docker is installed and checked when `create` returns; a Docker that does not work is reported, and `create` still succeeds. Docker is there unless a project's package list drops it; `--no-wait` returns earlier | `devvm:4631-4634`, `4734-4737` |
| A23 | both | The machine's disk returns to its fresh state with one command; `reset` first lists unpushed or changed work in the git repositories of the machine's home folder and asks. Shared folders, the shared checkout included, keep their state. On hosts where QEMU refuses the live snapshot, `create` leaves no "clean" and says so | `devvm:4886-4897`, `4909-4924`, `5095` |
| A26 | one | An unshared machine starts in the home folder until the first `push` has made the checkout | `devvm:1808`, `5642` |
| A27 | one | Unused system images go with `prune` once they were not downloaded or used for 7 days | `devvm:5550-5590` |
| A28 | one | A command acts on the machine named after this checkout's project and branch; devvm does not check who made a machine, so two users with the same project and branch name the same one | `devvm:1073`, `1579-1585` |
| A31 | both | It clones its repository itself, without credentials; devvm places none for pushing. With credentials given to the machine (by the site's enrolment, or by the person), it can push from inside | `devvm:4643-4671` |
| A35 | one | devvm can be developed in its own VM, which is then a devvm host with nested VMs; unit tests run without VMs (661 passed here, 0 skipped), end-to-end tests with real VMs and containers run in CI on GitHub's runners for three guests | `.github/workflows/tests.yml:60-132`, `.devvm/provision.sh` |

Events: both checkers confirmed E1, E1b, E2, E3, E4, E5/S9, E6, S11 and S12 against the code, with
three qualifications: E2 depends on the host's permissions; E4 arises only where devvm serves the
shares itself and AppArmor mediates unix sockets; S11: nothing limits what a machine reaches
outward in any backend, and for containers the inbound side is partly settled (Podman publishes
its SSH port on 127.0.0.1 only; Docker machines get a network of their own, with a warning when the
host's FORWARD policy is not DROP).

## Events and open rows the text must carry where the reader meets them

From `spares.md`; none is an argument, each goes into the first steps or the limits, and into the
hand-over as a question about the product.

- **E1, E2:** the first `setup` stops while prerequisites are missing, and the pool it offers
  cannot be made by the user; both name the fix.
- **E1b:** with Docker or Podman installed and libvirt missing, `setup` takes the container route.
- **E3:** on a first `setup`, Enter answers yes to "Make VMs agent machines by default?", after
  which a plain `devvm create` in a checkout refuses and names `--no-agent`.
- **E4:** on hosts whose AppArmor mediates unix sockets, two `sudo` lines write a rule no devvm
  command removes.
- **E5 / S9:** the shared checkout includes `.git`, writable from the machine (A30).
- **E6:** an ordinary machine's host key stays after `destroy`.
- **S11:** what the machine reaches on the network is not settled by devvm.
- **S12:** `reset` does not revert the shared checkout.

## The pressure points

The fixed arguments, then the spared events in their order, then the rest. The first screen carries
the first of them, the body the others.

1. **A2 with A4** (fixed, first-hand and record): root, system packages and Docker in a machine of
   its own, for a person's tests or a coding agent, instead of on the workstation.
2. **A18 with A12** (spared, a goal undone without it; fixed, relayed): the machine has none of the
   workstation's credentials and no forwarded agent.
3. **A1** (fixed, first-hand): a machine per branch or worktree, without naming it.
4. **A5** (fixed, record; spared S7): the checkout is in the machine with the same owner.
5. **A19, A20, A21, A22** (spared, lookups outside and concepts): what to install, which system,
   the genuine download, `sudo` and Docker, the right machine: settled by `create`.
6. **A23, A24** (spared, recoveries and missing feedback): back to fresh with `reset`; `create`
   returns when the machine is ready.
7. **A13** (fixed, relayed): root in the machine leaves no file of root's on the workstation, with
   its scope.
8. **A9, A29** (fixed, relayed; variant): a container instead, and when.
9. **A30, A31, A16** (variant, fixed): unshared, from a remote, agent machines.
10. **A3, A34** (fixed, first-hand): Claude Code in the machine without a new login.
11. The rest in the body or the documents: A6, A7, A8, A10, A11, A14, A15, A17, A25 to A28, A32,
    A33, A35.
