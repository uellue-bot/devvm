# Fact check of README.md at 4b081ea (step 11)

Not reviewed by a person. Written by a sub-agent in the agent machine `werkstatt-dev`, on
branch `why-b`, 2026-12-18. Checked against the code and documents of
`/home/dev/devvm/.worktrees/why-b`; no machine or container was made, started or removed.

## For people: the result in short

- The text is largely correct: every command, option, path and link in it exists, and no
  feature that is only specified reads as built.
- Three findings change what a reader does or expects:
  - **F1** `devvm setup` does not stop at the folder question: it asks all three questions
    first and stops afterwards.
  - **F2** `devvm reset` asks only when it found unpushed work or could not look; with
    nothing found it reverts without a question. The text says "and asks" in three places.
  - **F3** "If you skip this step, `devvm setup` stops and prints the same lines" holds for
    the packages only, not for the group or the key.
- **F4**: the first screen names the two kinds of machine (virtual machine, container) and
  the GPU, but not that other systems than Debian 13 exist, not the ways without a shared
  checkout, and not agent machines.
- Two cells of the comparison say more than their source (F5, F6), and two sentences have
  no line of `why.md` behind them (F7, F8). The other findings (F9 to F20) are small
  corrections of wording or scope.

Everything below is the part for agents.

## Findings

Line numbers of `README.md` are those of the file at 4b081ea.

### F1. `setup` stops after all three questions, not at the first

> "It offers `/var/lib/libvirt/images/devvm`, which your account cannot create. Press
> Enter; setup stops, has written nothing, and prints a line starting with `sudo install
> -d` that creates the folder for you." (lines 105-107)

Wrong order. `cmd_setup` reads the folder (`devvm:482-483`), then the key (`devvm:494`),
then the question about agent machines (`devvm:503`), and only then tries `mkdir -p` and
stops (`devvm:541-545`). A reader who follows the bullets expects the stop after the first
Enter, meets two more questions, and answers all three again on the second run.

Corrected wording: "It offers `/var/lib/libvirt/images/devvm`, which your account cannot
create. Press Enter and answer the two questions below; setup then stops, has written
nothing, and prints a line starting with `sudo install -d` that creates the folder. Run
that line, then `devvm setup` again, with the same answers."

### F2. `reset` does not always ask

> "`devvm reset` returns to it after listing work that is not pushed" (line 49, correct)
> "`devvm reset        # return the machine to "clean"; lists unpushed work first and asks`" (line 164)
> "return to a snapshot ("clean" unless named), after listing changed files and commits in
> the machine that are on no server, and asking" (line 200)

`cmd_reset` asks only if the report is not empty (`devvm:5052-5056`); the specification
says so: "Nothing found: no question (a question every time trains `-y`)"
(`design/spec.md:798`). It also asks when it could not look (`design/spec.md:796-797`).
A reader who expects a question every time loses what the list does not cover (line
304-305 of the README) without having been asked.

Corrected wording, line 164: "return the machine to "clean"; if it finds unpushed work,
it lists it and asks first". Line 200: "... after listing changed files and commits in
the machine that are on no server; it asks if it found any, or could not look".

### F3. What `setup` does when step 1 was skipped

> "If you skip this step, `devvm setup` stops and prints the same lines." (lines 89-90)

Holds for the packages only, and only on a computer without Podman and Docker
(`devvm:460-467`; with a container tool it goes on, `devvm:461-463`, which line 173 of the
README says). Without the group, `setup` does not stop: it completes, writes `site.env`
and prints the `usermod` line at the end (`devvm:582-587`). Without a key it prints the
`ssh-keygen` line and asks for a path; Enter stops it (`devvm:488-498`).

Corrected wording: "If the packages are missing, `devvm setup` stops and prints the
install line and the group line; if only the group or the key is missing, it says so with
the line to run."

### F4. The first screen and the variants

My list from the code, before reading `product-statement.md`:

| Axis | Values, default first | Source |
|---|---|---|
| What the machine is | libvirt virtual machine; Podman container; Docker container | `defaults.env:30-33`, `devvm:3894-3906` |
| GPU | none; the computer's NVIDIA GPUs, containers only | `devvm:4107-4131`, `4402-4406` |
| System inside | `debian:13`; `ubuntu:22.04`, `24.04`, `26.04`, `rocky:9`, `rocky:10`; a cloud image by URL (virtual machine only); an OCI image reference (container only) | `images:18-23`, `devvm:4036-4046` |
| How the work gets in | checkout shared writable; not shared, `push` and `fetch`; made from a remote | `defaults.env:63-67`, `devvm:3463`, `5602-5612` |
| Kind | ordinary; agent machine (from a remote only) | `devvm:4439-4448`, `3495-3499` |
| Which machine a checkout uses | one per branch or worktree; one kept across branches (`use`) | `devvm:1070-1092`, `5418` |
| What `setup-dev` installs | all six parts; a choice (`--parts`); in an agent machine the site's enrolment | `devvm:6355`, `6491-6499` |
| Workstation's system | Debian, Ubuntu, Rocky and kin; another gets Debian's install hint | `devvm:54-75`, `154` |

Compared with `product-statement.md`: its variants table (lines 27-34) has the same axes
except "which machine a checkout uses" (there part of the statement, "one per branch or
worktree") and GPU (there a property of the container backends, line 50). No value in my
list is missing there, and none there is missing in the code. One remark on its row
"Guest": the README names only the short names (line 245-246); the URL and the OCI
reference are in `docs/configuration.md` only, which is a choice, not an error.

The first screen (lines 1-28) against that list:

- Named: virtual machine and container, Podman and Docker, the GPU, Debian 13, one per
  branch, the shared folder, Claude Code.
- **Not named: that the system inside can be another than Debian 13.** "a Debian 13
  system of its own" (line 7) reads as the only one. Corrected wording: "a Debian 13
  system of its own (Ubuntu and Rocky by an option)".
- **Not named: the machine without a shared checkout, the machine from a remote, and the
  agent machine.** "by default, one folder of the workstation" (line 15) hints that the
  default can be changed and no more. A reader who stops there does not know that devvm
  has a stricter kind. Corrected wording, as one sentence after line 9: "A machine can
  also be made without a shared folder, or as an agent machine that shares nothing with
  the workstation ([Which kind of machine](#which-kind-of-machine))."
- **`reset` is unscoped.** "a few more start, stop, list, reset and remove machines"
  (lines 5-6) stands before the sentence that splits the kinds; `reset` holds for virtual
  machines only (`devvm:5037`). `product-statement.md:13` lists this scope as one "the
  text must carry"; the README carries it from line 49 on, not on the first screen.
  Corrected wording: "... start, stop, list and remove machines by names one can read,
  and return a virtual machine to a saved state".

Differences between the first paragraph and "The statement after the round"
(`product-statement.md:9`), in either direction:

| Statement | README | Remark |
|---|---|---|
| "start, stop, snapshot, reset, list and remove" | "start, stop, list, reset and remove" | `snapshot` dropped |
| "with Debian 13 and Docker" | "a Debian 13 system of its own" | Docker inside dropped from the first screen; it is in the table at line 233 |
| "one per branch or worktree" | "one per branch" | worktree dropped; it is at line 208 |
| "the least fuss" | "with little to set up" | weaker; A10 says "the least amount of fuss" |
| no "Linux" | "on a Linux computer" (line 11) | added; true (`README.md:308`), from "What devvm is not", not from A12 |
| no such sentence | lines 14-19 (what an agent reaches; by hand) | added; sources under "Motives" and "Spares" below |

### F5. "that the tools' own documentation does not name"

> "Packages and access rights that the tools' own documentation does not name." (line 51,
> column "A virtual machine by hand")

Says more than its source. `spares.md` row S12 says "packages and access: no source found
(L1, L2)", and L1 says "the package names for Debian or Ubuntu are on none of the pages
read" (`spares.md:187`); the pages not read include "any Debian or Ubuntu page on
libvirt's packages and groups" (`spares.md:76-79`). The count shows that the pages read do
not name them, not that the documentation does not.

Corrected wording: "Packages and access rights; the pages of the tools' documentation
read for this comparison do not name them."

### F6. Two devcontainer cells rest on the author's words alone

> "from a shell, a list of ids of every container on the computer" (line 48)
> "images and volumes stay" (line 50)

Rows S8 and S11 of `spares.md` give `why.md` A5 as the only source for both ("Docker's
list of ids, "not only mine" (`why.md`, A5)", `spares.md:328`; "images and volumes stay
(`why.md`, A5; no page read)", `spares.md:331`; "no documentation page read for it",
`spares.md:167`). The paragraph below the table says the comparison was counted "from the
tools' own documentation and devvm's code" (line 53), which these two cells are not.

Corrected wording, line 53: "... from the tools' own documentation, devvm's code and, in
two cells on devcontainers, the author's own experience". Or check both cells against
Docker's documentation and keep the sentence.

### F7. "devvm is for repositories one trusts"

> "devvm is for repositories one trusts; the question exists only for a machine made from
> a remote." (lines 302-303)

A sentence about whom or what devvm is for, without a line in `why.md`: W13 `[relayed]`
is about the question for a remote, not about this. Its source is requirement N9, "use
devvm only in repositories you trust. [README]" (`design/requirements.md:267-268`), which
cites the old README (old line 1164), an agent's text, as an instruction to the user.

Corrected wording, as the instruction it was: "Use devvm only in repositories you trust;
devvm asks only for a machine made from a remote."

### F8. "Problems and questions go to the repository's issues on GitHub"

> lines 360-361

No source in the repository, and no line in `why.md`; `draft-notes.md:50-52` says the
same and leaves it to the owner. Still open at 4b081ea.

### F9. "The machine holds a clone of its own"

> "Not shared | The machine holds a clone of its own." (line 259)

After `DEVVM_SHARE_WORKSPACE=0 devvm create` the machine holds no repository. The first
`devvm push` makes it with `git init` and pushes the branch (`devvm:5642-5645`); `create`
prints that step first (`devvm:3192-3193`).

Corrected wording: "The machine gets a repository of its own with the first `devvm push`,
which sends a branch in; `devvm fetch` brings ..."

### F10. The sketch of `devvm ls`

> lines 184-186

`USED` and its values stand two columns further right in the real table: the format is
`"  %-28s %-8s %-10s %-16s %6s  %s"` (`devvm:5521`, `5524`), which gives

```
  VM                           BACKEND  STATE      IP                 USED  SNAPSHOTS
* myproject-main               libvirt  running    192.0.2.10         3.1G  clean, dev
```

The text marks it as a sketch; the header words and the state words are right
(`devvm:5521`, `1736-1744`).

### F11. "one folder of the workstation"

> "by default, one folder of the workstation, the repository it works on" (lines 15-16)

In a linked git worktree two folders are shared: the checkout and the main repository's
git directory (`devvm:1996-2003`). The README says so at lines 279-280, not here.

Corrected wording: "by default, the folder of the repository it works on (in a git
worktree also the main repository's git folder)". Or leave it and rely on line 279.

### F12. "What `reset` does not list"

> "files outside git repositories, and repositories below the first level of the home
> folder in the machine. They are lost without a warning." (lines 304-305)

Two gaps and one overstatement. The script looks at `"$HOME"/*/.git` only
(`devvm:4920`), so repositories anywhere outside the home folder are not listed either,
and `git status --porcelain` (`devvm:4930`) does not show ignored files. And when the list
is not empty it ends with "Everything else that changed in the VM since the snapshot is
lost as well." (`devvm:4977`, `5032`): a general warning exists then; there is none when
nothing was found (F2).

Corrected wording: "files outside git repositories, files that git ignores, and
repositories anywhere but directly in the machine's home folder. `reset` names none of
them, and when it finds nothing else it does not ask."

### F13. The conditions for folders served as the person

> "This needs virtiofsd (the program that serves the folder) in version 1.13 or later and
> devvm not run as root." (lines 294-295)

The code tests three options of virtiofsd, not a version (`devvm:2259-2261`); "1.13 and
later" is its comment (`devvm:2249`) and the requirement's wording
(`design/requirements.md:376`). "not run as root" is narrower than the text reads: under
`sudo` by an ordinary user the folders are still served as that user (`USER_NAME` is the
invoking user, `devvm:16-19`; the test is `id -u "$USER_NAME"`, `devvm:2259`).

Corrected wording: "... and devvm not run by root itself (with `sudo` from your account
is fine)".

### F14. The sentence with the counts leaves out what devvm adds

> "Set up by hand, the task needed five ideas that this reader lacks, seven lookups
> outside the tools' documentation and five values to carry from one step to the next;
> with devvm it needed none, one lookup in this text, and none." (lines 54-56)

The six numbers are right (`spares.md:209-211`, `263-265`). The same table counts for
devvm 2 decisions without a default and 3 recoveries (`spares.md:262`, `268`), and notes
that "agent machine" counted as an idea would change the level (`spares.md:263`); by
hand it counts 7 and 2. The sentence names only the three kinds in which devvm is at
zero or one. Steps 1 and 3 of "Getting started" now tell the reader of all three
recoveries beforehand, which the count (made without the README, `spares.md:230`) could
not include.

Corrected wording, added: "devvm added two decisions and three stops on the way, each
with its fix printed; the steps below name them in advance."

### F15. Administrator rights in the last row

> "The packages and the group `libvirt`, set up once with administrator rights" (line 51)

The count has three uses of administrator rights: the packages, the group and the folder
for the disks (`spares.md:275`, "administrator rights 3 (V4, V5, V7)"; `devvm:541-545`).
The row leaves out the third; step 3 has it.

Corrected wording: "The packages, the group `libvirt` and the folder for the disks, ..."

### F16. "A folder shared the usual way is served with root's rights"

> line 47, column "A virtual machine by hand"

Holds for the system's libvirt (`qemu:///system`), not for a session libvirt, which runs
virtiofsd as the user (`devvm:2216-2217`, `2247-2248`). The source is devvm's own probe,
recorded in a comment (`devvm:2206-2211`; `spares.md:202-204`), not a page of libvirt.

Corrected wording: "With the system's libvirt, a shared folder is served with root's
rights, ..."

### F17. "made from a repository on a server, not from a folder on this computer"

> lines 112-114

`create --from` takes a path on the workstation as well; only the repository the machine
works on must be reachable from the machine (`devvm:3521-3525`: "a path works for --from
only"). What is true: an agent machine is not made from the current checkout
(`devvm:4439-4443`).

Corrected wording: "... a stricter kind that is not made from the checkout you stand in:
it clones its work from a Git server itself".

### F18. `create` asks one question more

> "It shows the size of the machine ... and asks for each value: Enter keeps it, a number
> changes it." (lines 124-126)

After the three values it asks "Make NAME with ... ? [Y/n]" (`devvm:1702-1707`); anything
but Enter or `y` makes nothing.

Corrected wording, added: "Then it asks once whether to make the machine; Enter says yes."

### F19. "with its own disk and snapshots"

> "Each branch or git worktree ... gets a machine of its own, with its own disk and
> snapshots" (lines 208-210)

Holds for virtual machines. A container has no snapshots (`devvm:4794`) and no disk of a
set size (`devvm:4218`). Neither the sentence nor the heading says so.

Corrected wording: "... a machine of its own (a virtual machine with its own disk and
snapshots)".

### F20. `devvm test` and machines from a remote

> "In a container it runs only with `--no-reset`." (line 322)

The same holds for a machine made from a remote (`devvm:6088-6092`).

Corrected wording: "In a container, and in a machine made from a remote, it runs only
with `--no-reset`."

## For which variants each passage holds

No section of the README is named after one variant. "VM" stands for a libvirt virtual
machine, "C" for a container (Podman or Docker), "ordinary" for a machine that is no agent
machine.

| Lines | What it says the product does | Holds for | Does the sentence or heading say so? |
|---|---|---|---|
| 3-6 | one command makes the machine, a second puts Claude Code in | `create`: all; `setup-dev` with Claude Code: ordinary machines (`devvm:6491-6499`) | no for `setup-dev`; said at 270-272 |
| 5-6 | start, stop, list, reset, remove | `reset`: VM only | no (F4) |
| 6-9 | VM by default, one per branch, folder shared; container with one option, GPU | as written; "one per branch" and the shared folder also hold for C (rootless Podman; `devvm:2159-2174`) | yes for the kinds; the sentence reads as if only the VM were per branch |
| 15-17 | reaches its disk, one folder, no private keys or logins | all backends, ordinary machines, "by default" | yes ("by default") |
| 18-19 | names each machine after repository and branch | machines made in a checkout; a machine from a remote is named with `-n` (`devvm:3487-3490`) | no here; yes at 189 ("made in a checkout") |
| 40-51 | the column "devvm" | the default VM with a shared checkout | yes, in the paragraph above the table (37-38) and in rows 43, 49, 51 where C differs |
| 71-171 | Getting started | VM, ordinary, shared checkout, Debian or Ubuntu workstation | yes (71-73) |
| 173-175 | setup without the packages | workstation with Podman or Docker | yes |
| 179-192 | `ls`, names, `-n` | all | yes ("virtual machines and containers in one table") |
| 194-206 | the commands | per row | yes, column "Which machines"; line 205 |
| 208-214 | one machine per branch, `use` | all; "disk and snapshots" VM only | no (F19) |
| 216-218 | `ip`, `ssh -L` | all (C: `ip` prints address and port, `devvm:3974-3983`) | not needed |
| 224-273 | Which kind of machine | per column and row | yes |
| 277-282 | the shared checkout | VM and C with a shared checkout | yes ("With the default") |
| 283-284 | the network is not limited | all; a Docker machine gets a network of its own without traffic between containers (`devvm:4235-4241`) | partly; the sentence is true as far as it goes |
| 285-288 | machines of other people | VM on a shared libvirt; rootless Podman lists one's own only | yes ("where colleagues use the same libvirt") |
| 291-297 | folders served as the person | VM on the system's libvirt | no: "Shared folders served as root on some systems" does not say VM; C is in the bullet above |
| 298-300 | agent forwarding | all; agent machines named | yes |
| 301-303 | `.devvm/` runs unasked | machines made in a checkout | yes |
| 304-305 | what `reset` does not list | VM | no; `reset` is VM only by line 200 |
| 313-318 | `.devvm/` of a project | all (`provision.sh` also in C, `devvm:4105`, `3110-3114`) | not needed |
| 320-322 | `devvm test` | VM in a checkout; C and from a remote with `--no-reset` | yes for C; no for from a remote (F20) |
| 325-328 | the limits | `create`, all backends; C has no disk size (`devvm:4215`) | not needed |

## Motives: the line of `why.md` behind each

| README | Sentence | Line of `why.md`, marker |
|---|---|---|
| 3-4 | "with little to set up" | A10 `[answered]` `[stand-in]` |
| 11-12 | "for people who work with coding agents ... not virtualisation or container experts" | A12 `[answered]` `[stand-in]`; "on a Linux computer": none, a fact (line 308) |
| 14 | "can reach every file its user can edit" | A4 `[answered]` `[stand-in]`; the fact: `spares.md:94-96` |
| 61 | "began as a script that brought up a virtual machine for one project" | A11 `[answered]` `[stand-in]`; W1 `[record]` |
| 61-63 | "had run agents directly on the workstation, then in a devcontainer, and then looked at setting up virtual machines by hand" | A1, A2, A3, A9, all `[answered]` `[stand-in]` |
| 63-65 | "these tools are general and very capable ..." | A8 `[answered]` `[stand-in]` ("too general and actually too capable") |
| 65-67 | "that knowledge fixed in a tool for one purpose, meant as a path easy enough that colleagues take it" | A15, A10, A11 `[answered]` `[stand-in]` |
| 191-192 | "So nobody has to pick their machine out of a list of ids." | A6, A15 `[answered]` `[stand-in]` |
| 210 | "so an agent can work on one branch while the tests of another run" | W9 `[answered]`; W16 `[record]` |
| 238-242 | "The author's reasons for each ... not yet complete" | A14 `[answered]` `[stand-in]`, each reason and the last sentence |
| 267-268 | an agent machine "is for an agent that works and pushes by itself" | W16, W20 `[record]`; the owner has said nothing on when to take one (`why.md:74`) |
| 302 | "devvm is for repositories one trusts" | **none** (F7) |
| 325-327 | the limits keep a project from making a larger machine | W16 `[record]` ("host owner who limits VM sizes") |
| 360-361 | where problems and questions go | **none** (F8) |

## Without the product: the row of `spares.md` behind each

| README | Row | Source of the row |
|---|---|---|
| 17-18, "choosing a system to download, composing its options and finding out how to log in" | L3, L7, L6/L8/L9 | Debian's image page, `virt-install --help` and manual, `virsh help` |
| 42 | S1 | D1 to D6; L7 |
| 43 | S2 | D5; L3, L4 |
| 44 | S4 | D7; L6, L8, L9 |
| 45 | S5 | Claude Code's page; L10, L11, libvirt's page on virtiofs |
| 46 | S6 | D5, D9; L12 |
| 47 | S7 | Claude Code's sandboxing page; D3, D8, Docker's post-install page; L11 with `devvm:2206-2211` (F16) |
| 48 | S8 | `why.md` A5 only for the devcontainer cell (F6); L14 |
| 49 | S10 | Claude Code's page; `virsh help` |
| 50 | S11 | `why.md` A5 only for the devcontainer cell (F6); L14 |
| 51 | S12 | D2, D3; L1, L2 "no source found" (F5) |
| 53-58 | the tables of ways 3 and "with devvm" | `spares.md:206-218`, `260-272` (F14) |

Rows S3 (size and place) and S9 (stop and start) of `spares.md` have no row in the README.
The cells themselves were compared with `spares.md` only; the pages it cites were not
read (see "Not checked").

## Questions about the code itself

- `defaults.env:7-8` says "`ls` shows all VMs whose name starts with the prefix";
  `cmd_ls` lists every machine (`devvm:5455-5466`). The comment looks stale.
- `devvm:2` still calls devvm "disposable libvirt/KVM development VMs".
- On a workstation with only Podman, `setup` ends with "run: devvm create --backend
  podman" (`devvm:572-575`, `590`), but the refusal after "agent machines by default"
  names "devvm create --no-agent" without the backend (`devvm:4447`); the reader of README
  lines 173-175 who pressed Enter gets a line that then asks for libvirt.
- `devvm init` writes "# Debian packages installed in the VM" (`devvm:713`), also where the
  system inside is Ubuntu or Rocky.
- `setup` with the packages installed and the group missing writes `site.env` and ends
  with "Then, in a git checkout of your project, run: devvm create" (`devvm:584-590`);
  is that the intended end, compared with the stop for missing packages?

## Checked and found correct

Commands and options, each against `./devvm --help` (run, exit 0) and the code: `devvm
create`, `--backend podman|docker`, `--gpu`, `--image ubuntu:24.04`, `--no-agent`,
`--agent --from REMOTE` with `-n NAME` before the command (`devvm:4441`), `setup`,
`setup-dev`, `setup-dev --parts git,claude` (`devvm:6385-6409`: a name without a sign
starts from nothing), `ssh`, `ssh -L` (`devvm:1792-1797`), `ssh -A` refused
(`devvm:1864-1879`), `ip`, `ls`, `-n NAME start`, `stop`, `start`, `save`, `snapshot
NAME`, `snapshot -l`, `snapshot -u NAME`, `snapshot dev` and `reset dev`
(`devvm:3197`, `6548-6549`), `reset [NAME]`, `cp SRC :DEST` and `cp :SRC DEST`, `status`,
`destroy`, `use NAME`, `use --clear`, `push`, `fetch` as `<machine>/*` (`devvm:5670`),
`test` with `DEVVM_TEST_COMMAND` and `--no-reset` (`devvm:6085-6116`), `init`, `images`
(run: prints the six names of line 246), `DEVVM_SHARE_WORKSPACE=0 devvm create`,
`DEVVM_MOUNTS`, `DEVVM_MAX_VCPUS`, `DEVVM_MAX_RAM_MB`, `DEVVM_MAX_DISK_GB`
(`defaults.env:15-19`, `devvm:999-1006`). `./devvm --help` outside a git repository:
exit 0.

Getting started: the `apt` line and Ubuntu 22.04 without `virtiofsd` (`devvm:63-74`); the
`usermod` line (`devvm:39-41`); the key and `ssh-keygen -t ed25519` (`devvm:485-492`); the
two install lines, the link into `~/.local/bin`, no administrator rights, the PATH line
(`install.sh:6-7`, `33-45`); `~/.config/devvm/site.env` (`devvm:173`); three questions
when the third is answered `n` (`devvm:482`, `494`, `503`; a yes adds a fourth,
`devvm:514-518`); the offered folder and "~100 GB per VM" (`devvm:459`, `479-480`); the
first key found (`devvm:485-487`); the exact prompt "Make VMs agent machines by default?
[Y/n]" and Enter as yes on a first run (`devvm:472-475`, `501-509`); the refusal that
names `devvm create --no-agent` (`devvm:4444-4448`); 8 cores, 16384 MB, 80 GB
(`defaults.env:11-13`); Enter keeps, a number changes (`devvm:1681-1697`); no line of
`devvm` reads the computer's memory or processors (searched: `nproc`, `MemTotal`,
`/proc/meminfo`, `free -`: none); the shares printed with "writable" (`devvm:2082`);
"usually a few minutes" (`devvm:4726-4727`); the last line `<name> is ready, with snapshot
"clean" to return to` (`devvm:3172`, `3189`, `4903`); the three commands where a live
snapshot is refused (`devvm:4876-4881`, `4892-4894`); what `setup-dev` installs and that
it says the set first (`devvm:6355`, `6468`, `6509-6510`; `guest/setup-dev.sh:26-29`,
`106`, `112-120`, `155`); the shell starts in `/workspaces/<folder>` (`devvm:1994`,
`1807-1809`); the token file, opt-in, usable by anything in the machine
(`defaults.env:81-84`); "clean" taken before `setup-dev`; `reset` reverts the disk, not
the shared folder (old README, lines 211-213; `design/spec.md:781-782`); the container
ending of `setup` (`devvm:461-463`, `572-575`, `590`).

Mechanisms: the checksum compared and a differing download not used (`devvm:1328-1331`,
`images:5-6`); the host key made on the workstation and checked at every connection, for
both kinds (`devvm:1413-1421`, `4582-4587`, `4274-4276`); the account with the person's
user id (`cloud-init/user-data.tmpl:9-16`; Podman: `devvm:4245-4247`); folders served as
the person or a warning at `create` and `start` (`devvm:2229-2266`, `2219-2227`, `4514-4525`,
`5320`; `design/requirements.md:376-379`); no agent, X11 or local command forwarded
(`devvm:1420`, `1838-1887`); `create` waits (`devvm:4635`, `4715-4745`); `destroy` asks
with "no" as the answer to Enter, removes disk, snapshots and a container's volumes,
prints it, keeps image and host key (`devvm:392-400`, `5246-5269`, `4322-4346`; help,
"destroy"); `save` (`devvm:5352-5370`); a container refuses `save`, `snapshot`, `reset` in
one line that names what to do (`devvm:1603-1607`, `4794`, `5037`, `5358`); no Docker
inside a container (`devvm:4220-4230`); writable share with rootless Podman, refused with
ordinary Docker (`devvm:2159-2205`, `4200-4206`); `--gpu` refused for libvirt
(`devvm:4402-4406`, `4467`); the GPU tests use stand-ins (`tests/unit/containers.sh:1321-1367`;
no "gpu" in `tests/e2e/`); a container image "that its publisher keeps updating"
(`images:11-13`); packages from current repositories (`cloud-init/user-data.tmpl:22`);
worktrees and the shared git directory (`devvm:1996-2005`); the question for a remote's
`.devvm/`, with remote, commit and files shown (`devvm:3573-3631`); `.devvm/` of a
checkout sourced without a question (`devvm:1001-1005`, `1456-1460`); agent machine: no
share (`devvm:1067`, `4450`), no forwarded agent (`devvm:1865-1867`), no git identity, no
shared token (`devvm:6119-6132`), the public key still goes in (`devvm:4585`,
`cloud-init/user-data.tmpl:20-21`), `setup-dev` runs the site's enrolment
(`devvm:6491-6499`, `6134-6154`); names from repository and branch (`devvm:728-734`,
`1070-1074`); `ls` lists every VM of the libvirt it talks to (`devvm:5466`); a name taken
is refused (`devvm:3907-3945`); no `devcontainer.json` is read (no occurrence in `devvm`).

Links: all 18 files and anchors of "Where the rest is" and all links in the body exist
with the heading the link's title names (`grep -n '^#' docs/*.md`): `docs/install.md`
(Prerequisites, Installation, Upgrading ...), `docs/configuration.md` (Configuration, The
guest's image, Project configuration), `docs/usage.md` (Usage, VM names ..., Long-lived
VMs, Copying files, Test runs), `docs/shared-folders.md` (Shared folders; Without a shared
checkout: push and fetch; the passage "Shared folders are served as you" at line 94),
`docs/remote.md`, `docs/containers.md`, `docs/agent-machines.md`, `docs/claude-code.md`
(with `DEVVM_CLAUDE_TOKEN_FILE`), `docs/developing.md`, `LICENSE` (MIT),
`design/research/benefits-readme/spares.md`; the three anchors inside the README
(`#getting-started`, `#which-kind-of-machine`, `#what-devvm-does-not-protect`).

Old text (`git show f9c3479:README.md`): the 13 facts of the old opening are where
`draft-notes.md:27-39` says, and I found no fourteenth. The old "Prerequisites" and
"Installation" are in `docs/install.md` unchanged but for one link and two blank lines
(`diff` of old lines 21-87 with `docs/install.md:5-73`). What they said and the new first
steps do not: supported systems by version, Rocky, a workstation that also runs Docker,
`sudo devvm`, `~/.profile` and login shells, `devvm update` and `devvm version`; all are
in `docs/install.md`, linked from lines 72-73 and 337-338.

Nothing only specified reads as built: the GPU for virtual machines is "not offered"
(line 234), and the README names no other feature that the code lacks.

## Not checked

- The cells on a devcontainer and on a virtual machine by hand against the tools' own
  pages: web pages were outside this task; they were compared with `spares.md` only.
- Anything that needs a machine: the real output of `setup`, `create`, `ls`, `reset`; that
  `/var/lib/libvirt/images` cannot be written by an ordinary account on systems other than
  the one `spares.md` looked at (`spares.md:242`).
- That virtiofsd 1.13 is the first version with the three options the code tests for, and
  that Ubuntu 22.04 has no `virtiofsd` package (both from comments, `devvm:63-64`,
  `2249-2250`).
- The two addresses on github.com (the clone and the issues); the anchors as GitHub
  renders them (derived from the headings by GitHub's rule, not opened in a browser).
- "other users of the computer keep them too" (line 234): no code decides it; it rests on
  A14 and on `docs/containers.md:141`.
- `tests/run.sh unit` was not run; the README claims nothing about its result.

## True, but possibly irrelevant to these readers (suggestions)

- Lines 54-56, the six counts: the reader who is no expert cannot weigh "values to carry";
  the next sentence already says that the kinds of difference matter more.
- Lines 242-243, "The repository's tests exercise `--gpu` with stand-ins, not with real
  hardware": a statement about the test suite, in a table for choosing a kind of machine;
  "not tried on real hardware by the tests" in `docs/containers.md` would do.
- Lines 241-242, "The author counts the list for containers as not yet complete": tells
  the reader nothing to act on.
- Line 339, the row "Upgrading from the version in the data management system
  repository": for users of one earlier copy only.
- Lines 363-364, "devvm is one Bash script with unit tests and end-to-end tests": for
  someone who changes devvm; it is also not quite one script (`install.sh`,
  `guest/setup-dev.sh`, `container/devvm-start`).
- Lines 107-109, "The question's own text asks for about 100 GB of free space per
  machine": the reader sees it at the prompt; the sentence adds no step.
