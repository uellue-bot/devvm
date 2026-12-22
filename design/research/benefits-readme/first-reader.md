# First reader of the README: on paper

On paper: nothing was run. One agent played the reader the brief describes. The reader runs Claude Code directly on a Debian or Ubuntu workstation that colleagues may share, and is uneasy about it. They know git as a user, can follow shell lines, can run `sudo apt install` and make an SSH key when told how, and know little of Docker. They have never set up a virtual machine, never used libvirt or cloud-init, never shared a folder into a VM and never taken a snapshot.

Files read: `/home/dev/devvm/.worktrees/why-b/README.md`, lines 1 to 30 first and alone, then the rest, and `/home/dev/skills/.worktrees/run-v2/plugins/kaizen/references/load-indicators.md`. A deviation from the brief: the rest of the README was read in one go, to its end, not only up to "Getting started". The judgement of the steps rests on "Getting started" alone. Two places use the section "What devvm does not protect" as well, and that section is linked from the comparison table the reader passes on the way.

## The four answers, after the first screen (lines 1 to 30)

- **1 What is this?** A command-line tool that makes a separate machine, by default a virtual machine, in which a coding agent works on my git repository. One command makes the machine, one puts Claude Code in, `devvm ssh` logs me in. My repository folder is shared into it, and my private keys and logins are not.
- **2 Is it for someone like me?** Yes, and the text says so plainly: "for people who work with coding agents on a Linux computer and are not virtualisation or container experts". The paragraph about what an agent can reach on the workstation names the very thing that made me uneasy. The four-line example looks like something I could type.
- **3 What would I do today without it?** Go on running Claude Code on my workstation, where it can reach every file I can edit, my SSH keys and my logins, and on a shared computer possibly colleagues' things. The other way would be to learn virtual machines or Docker, which I do not want to do. The cost is either a risk I cannot size or days of learning. The screen's own line, "choosing a system to download, composing its options and finding out how to log in", tells me that the by-hand way is not for me.
- **4 What would I do next?** Follow the link to "Getting started" and check whether my workstation can do this at all. I would skip the comparison table that comes next.

## Unknown terms

First screen:

- libvirt/KVM: glossed as "Linux's own virtualisation", which is enough to read on but not enough to check whether I have it.
- Podman.
- Docker container: I know the word, not the thing.
- "agent machine" (linked, not explained).
- "Debian 13 system of its own": understood as a release.
- "the repository's folder shared into it": understood roughly. Whether "shared" means the agent can harm my files was not clear until later.

Getting started:

- hardware virtualisation (KVM)
- the package names `qemu-system-x86`, `qemu-utils`, `libvirt-daemon-system`, `virtinst`, `virtiofsd`, `acl`
- `$USER`, and "log in again" (a new terminal, or logging out of the desktop?)
- `~/.local/bin` and `PATH`
- `site.env`
- "agent machine", "Git server", "clones its work"
- `sudo install -d`
- processor cores and MB of memory, against what my computer has
- snapshot (explained in the text)
- `DEVVM_CONTAINER_TOOLS`, and Docker's group ("as good as root")
- the kaizen plugin, Matt Pocock's skills, OpenSpec, Node.js, "tools for terminal screenshots"
- `/workspaces/<folder>`
- token file

## The indicator count, steps 0 to 7 of "Getting started" (on paper)

**The task.** From a workstation without devvm to being logged in to a new machine that has my checkout, with `claude` started there. **The goal.** What the agent does there cannot damage the workstation or other people's things on it. **Prepared beforehand.** Nothing: a plain Debian or Ubuntu workstation on which I have `sudo` for `apt`.

Every event is marked **E** (extraneous) or **I** (intrinsic), and with its cause, **text** or **product**. Only the text-caused ones can be mended in the README. Events marked *(if)* happen only under the stated condition.

| Step | Will I know what to do? | Will I know it worked? | Events (E/I, cause) |
|---|---|---|---|
| 0 Intro: "hardware virtualisation (KVM)" | No: I do not know whether my workstation has it, and no line checks it. | n/a | Concept the step needs: KVM (E, text: no check line, and the text does not say whether `devvm setup` checks it). Lookup outside: how to check for KVM (E, text). |
| 1 Packages, group, SSH key | Yes for the lines, which I copy. Partly for the Ubuntu 22.04 exception: I may not know my release. | apt: yes. The group: no. "Log in again" may be read as "open a new terminal", and no line shows that the group counts. The key: yes. | *(if Ubuntu)* Lookup outside: which release (E, text: no line). Feedback missing: group membership (E, text: no check line, and "log in again" is ambiguous). Decision: `ssh-keygen`'s passphrase (I, another product, which offers a default). |
| 2 Clone and `install.sh` | Yes. | Partly: if `PATH` is wrong, `install.sh` prints "the line to add", but the text does not say where it goes or that a new shell is needed. Nothing suggests `devvm --help` as a check. | *(if PATH missing)* Lookup outside: where to add the line (E, text). Feedback missing: no check that `devvm` now runs (E, text, mild). |
| 3 `devvm setup`, twice | Yes: the text walks through each question and the stop. | Partly: the stop is described, the end of a successful run is not. | Recovery: setup stops on the folder and names the `sudo install -d` fix (E, product; text explains it well). Value to carry: answer `n` again on the second run (E, product: Enter means yes). Lookup outside: whether I have about 100 GB free there, and on which disk `/var/lib` lies (E, text: no line; product: the default is on the system disk). Feedback missing: what a finished setup prints (E, text). |
| 4 `devvm create` | Partly: the sizes are offered, but "on a small one, type smaller numbers" leaves me to find out what my computer has. On a shared workstation I would not know what is fair to take. | Yes: the progress, "usually a few minutes", and the closing "`<name>` is ready…" line are described. | Decision without a default that fits: machine size on a small or shared computer (E, product: the offer ignores the computer). Lookup outside: number of cores and amount of memory (E, text: no line). Confusion: setup asked for about 100 GB per machine, create offers 80 GB (E, text: not reconciled). *(if Docker installed, not in its group)* Recovery with a decision: "as good as root" or a `DEVVM_CONTAINER_TOOLS` line, whose value the text does not give (E, product; the message names the ways). Hidden dependency: an installed Docker blocks a virtual machine (E, product). *(if Ubuntu 24.04)* Recovery: no snapshot while a folder is shared, three commands named (E, product). Goal partly undone: the shared checkout is writable, so the agent can change git hooks or a Makefile that later run on the workstation. "Getting started" does not say so. "What devvm does not protect" does, linked from the comparison table, and leaves the decision of a commit first or no shared checkout (E, text: no pointer in this step). |
| 5 `devvm setup-dev` | Yes: there is a default, and the narrower `--parts git,claude` is shown. | Partly: "says the list before it starts", but not how it ends. | Decision: the full set or `git,claude`, for a set of unknown names (E, product default; text: the parts are not explained). Feedback missing: the end of the run is not described (E, text, mild). |
| 6 `devvm ssh`, `claude` | Yes. | Yes: the shell starts in `/workspaces/<folder>`, and Claude Code asks to log in. | Token file: optional. The risk is stated in place (I, product option). |
| 7 `reset`, `destroy` (beyond the task's end) | Yes. | Yes: both ask first. | Value to carry: the snapshot name `dev` if I take one (I). The warning that a reset to "clean" removes Claude Code is in place (no event). |

### Counts (extraneous in brackets; *(if)* events not included)

| Indicator | Count |
|---|---|
| Decision without a default | 2 (2): machine size; the `setup-dev` parts (borderline, it has a default) |
| Concept the step needs | 1 (1): KVM |
| Lookup | 3 (3), all outside: KVM check, free disk space, cores and memory |
| Value to carry | 1 (1): `n` on the second setup run |
| Hidden dependency | 0 (*(if)* Docker: 1) |
| Feedback missing or misleading | 4 (4): group membership; `devvm` installed; the end of setup; the end of `setup-dev` |
| Recovery | 1 (1): the setup folder, fix named |
| Irreversible step | 0 |
| Something of others in reach | noted: the shared computer's resources at create; the README's own section says colleagues' machines appear in `devvm ls` |
| Goal undone | 1 (1), partly: the writable shared checkout, not mentioned in "Getting started" |
| Left behind | 0 within the task |

Causes: 9 of the extraneous events are caused by the text (KVM check, release check, group check, PATH and `devvm` check, setup's end, disk-space line, cores and memory line, 100/80 GB, the pointer on the shared checkout, `setup-dev`'s end). 5 are caused by the product (the folder default, Enter meaning yes, sizes that ignore the computer, the Docker refusal, the 24.04 snapshot). Some events share a cause.

The soft scale, by the rule and from extraneous events only, comes out **heavy**: a concept the step needs (KVM), lookups outside the product, and a goal partly undone. All three come from the text and could be mended there, for example with one check line each for KVM, free space, cores and memory, and group membership, and with a pointer from step 4 to "What devvm does not protect". Without them the level would be moderate: one decision without a default, the value to carry, and something of others in reach. As the reference says, the level and the kinds of event carry; a single count does not.

Plain numbers, up to `claude` running: about 12 commands typed (apt, usermod, ssh-keygen, clone, install.sh, devvm setup twice, `sudo install -d`, create, setup-dev, ssh, claude), plus the PATH line if needed. Administrator rights used 3 times (apt, usermod, `sudo install -d`). Documents opened: 1, the README; `docs/install.md` only on Rocky. "Getting started" begins at line 75 of 394, behind a 40-line comparison section.

Terms in the text that no step needs: Podman, NVIDIA GPUs, agent machine and Git server (step 3 says to answer `n`), the package names, the kaizen plugin, Matt Pocock's skills, OpenSpec, Node.js, `DEVVM_CONTAINER_TOOLS` (unless Docker is present), token file.

### A remark outside the persona

This is not counted, because the persona cannot see it. It comes from my own knowledge and was not checked against any source in this run. Membership in the group `libvirt`, with the system's libvirt, is commonly described as close to root on the computer. The comparison table says this of Docker's group, and step 1 says nothing about the group `libvirt`. A reader who weighs the two ways by that table gets an uneven picture. This should be checked against libvirt's own documentation before anything is written.

## Where I would have stopped reading, and why

I would have skipped the section "What it takes without devvm" at once. The first screen sends me to "Getting started". The table is dense, and its closing paragraph ("five ideas that this reader lacks, seven lookups…, two decisions without a default and three recoveries") reads like a research report about readers, not like help for me.

In "Getting started" I would have stalled at the first sentence, because I do not know whether my workstation has KVM. I would probably have gone on anyway, hoping `devvm setup` would tell me. I would have stalled again at step 3, where the long folder paragraph makes me run setup twice and the third answer is against the default. The text carries me through both. I would have stopped reading after step 6, once logged in. I would not have reached "What devvm does not protect", which is where I would learn that the agent can change my git hooks.
