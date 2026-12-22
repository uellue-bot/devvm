# First reader, third version: the README of devvm on paper

Not reviewed by a person. Read from the worktree `/home/dev/devvm/.worktrees/why-d` (branch
`why-d`), file `README.md`, and the counting rules in
`/home/dev/skills/.worktrees/run-v3/plugins/kaizen/references/load-indicators.md`. Nothing
was run; all counts are on paper.

**Profile** (from the brief, not from a stakeholder record): a researcher who lets Claude
Code work on their own Linux workstation and has become uneasy. Knows a shell, `sudo` (may
use it), git and the checkout, Claude Code as a user (`claude`, log in). Has never made a
virtual machine or a container; knows nothing of libvirt, KVM, Podman, Docker, development
containers, images, snapshots, ssh keys or forwarding beyond the words "virtual machine"
and "container". Does not want to become an expert.

**Task and end:** from the link to "Claude Code runs in a separate machine that has my
checkout, and I am logged in to it". **Goal:** the agent cannot reach my keys, logins and
other projects.

**Prepared beforehand:** nothing assumed beyond git and a Linux workstation.

## The four answers (first screen only, lines 1 to 31, read once)

- **1 What is this?** One command that makes a separate machine for my project, a
  simulated computer or a walled-off part of my system, so that Claude Code can work in
  there on my checkout without reaching the rest of my files, and I do not have to learn
  how such machines are built.
- **2 Is it for someone like me, and how can I tell?** Yes. The second paragraph describes
  me almost word for word: an agent on my own Linux workstation, unease, my keys and
  other projects in its reach, having to watch it. The four questions with answers tell
  me I will not have to decide things I do not understand. What leaves me unsure: 16 GB
  of memory and 80 GB of disk; I do not know whether my workstation has that to spare,
  and the screen does not say what the workstation itself needs.
- **3 What would I do today without it, and at what cost?** Keep running `claude` in my
  checkout and watch it, or not let it act without asking. The cost is attention every
  session and the risk that it touches my ssh keys, my logins or another project. The
  other way would be asking our IT for a virtual machine, or reading up on virtual
  machines myself: days of learning I said I do not want to spend.
- **4 What would I do next?** Follow the link "installation", to see how much it needs from
  me (administrator rights, how long), and check whether my workstation qualifies.

## Terms I did not know

First screen:

- Podman, Docker: heard "Docker" at best; the screen only says containers are "made by"
  them, not whether I need either.
- `devvm ssh`: I know ssh as a word, not what logging in with it involves.
- Debian 13: I take it to be a Linux system; whether that matters to me is not said.
- `setup-dev`: the comment says "install Claude Code", enough.
- "machine" for a container: the screen calls a container "a walled-off part of the
  workstation's system" and then calls both a machine; I was unsure whether a container
  is as separate as a virtual machine.

From the rest, up to and including the first steps (terms in the text; the steps only need
the ones marked "needed" below):

- development container, graphical manager (section "The ways without it")
- distribution, checksum, user and group id, `/workspaces/<folder>`, `devvm push` /
  `devvm fetch` (table)
- agent forwarding, X11, `ForwardAgent`, agent socket, `-A`, `-X`, `-Y`,
  `~/.config/devvm/site.env`, site settings, agent machine, `virtiofsd`, backend
  (section "The barrier")
- snapshot (explained under "What using it looks like")
- x86-64, Rocky (prerequisites)
- `PATH` (installation; I know it loosely)
- libvirt, group `libvirt`, `--backend`, the unshared way, public ssh key (needed),
  `ssh-keygen`, `ed25519`, Git remote (step 1)
- kaizen plugin, Matt Pocock's skills, OpenSpec, Node.js, "tools for terminal
  screenshots" (step 3)

## The first steps, step by step

| Step | Will I know what to do? | Will I know it worked? |
|---|---|---|
| 0 Install (`git clone`, `install.sh`) | Yes | Yes: ends with `Next: devvm setup`; if `~/.local/bin` is not on the `PATH`, the README says it "says so" but not what I then do |
| 1a `devvm setup`, packages missing | Yes: run the printed `sudo` lines, log in again | Mostly: "Log in again" leaves open whether a new terminal is enough or I log out of the desktop |
| 1a' Podman or Docker already installed | No: setup proposes a container, the README says Docker then refuses the default, and offers Podman, "the unshared way" or `--backend libvirt` without saying which suits me | No: I learn which it is only when `create` refuses |
| 1b Folder for disks | Yes, Enter | Yes |
| 1c Public ssh key | Partly: if one is proposed I press Enter without knowing what I agreed to; if none, `ssh-keygen` asks for a passphrase and the README says nothing about it | Yes, setup goes on |
| 1d Agent machines `[Y/n]` | Yes: the README says answer `n` | Yes; and if I pressed Enter, `create` names `--no-agent` |
| 2 `devvm create` | Mostly: whether 16 GB and 80 GB fit my workstation is not said | Yes: "is ready". But on Ubuntu 22.04/24.04 it warns about a writable shared folder and, on 24.04, says it took no snapshot; the first steps do not prepare me for either |
| 3 `devvm setup-dev` | Partly: it installs by default four things I do not know into the place where my agent works | Not said what it prints at the end |
| 4 `devvm ssh`, `claude`, log in | Partly: "as on the workstation", but there a browser opened; in the machine I expect none, and the README does not say how the login goes | Yes once Claude Code starts; the shell's folder is said only in "What using it looks like" |

## Load indicators (on paper)

Counts per indicator; extraneous in brackets. Cause: **text** (can be mended in the README)
or **product** (devvm's or another program's behaviour).

| Indicator | Count | Events |
|---|---|---|
| Decision without a default | 3 (3) | 1a': container, Podman, unshared or libvirt when Docker or Podman is present; nothing recommends one for a first user (**product**, a branch the profile cannot judge; **text** could say "if unsure, `--backend libvirt`"). 1c: passphrase for a new key, or none (**text**: missing line; the question is `ssh-keygen`'s). 3: all parts or `--parts git,claude`; the README gives the switch but no advice for an uneasy first user (**text**) |
| Concept the step needs | 2 (2) | 1c: public ssh key, what it is and whether giving it is safe (**text**: not explained). 1a': why Docker's administrator would be the workstation's administrator, needed to understand the refusal (**text**: explained only in "The barrier", in other words) |
| Lookup | 3 (3) | 0: what to do when `~/.local/bin` is not on the `PATH` (**text**, unless the message names it: outside, a search). 2: how much memory and disk the workstation needs for the defaults (**text**: missing in Prerequisites; outside). 4: how to log in to Claude Code without a browser in the machine (**text**: missing line; outside, Claude Code's documentation) |
| Value to carry | 0 | |
| Hidden dependency | 2 (2) | 1c with 4: a passphrase chosen at the key is asked at every `devvm ssh`, unless an ssh agent holds it (**product**, ssh; **text** could say it). 2: the workstation's Ubuntu version decides whether a snapshot is taken and whether a writable shared folder warns (**product**; **text** says it only in the table and "The barrier") |
| Feedback missing or misleading | 2 (2) | 2: the warning about a writable shared folder on Ubuntu 22.04/24.04 alarms an uneasy reader and the first steps do not say whether to go on (**product** warns; **text** does not prepare). 3: nothing said about what `setup-dev` shows at its end (**text**) |
| Recovery | 1 (1) | 1a'/2: `create` refuses with Docker's usual installation; the message names the ways out (**product**; fix named) |
| Irreversible step | 0 | `destroy` and `reset` ask first; not part of the task |
| Something of others in reach | 0 | not met in the first steps (`ls` marks one's own) |
| Goal undone | 0 | none met; the Claude login stored in the machine is inside the agent's reach by design, noted, not counted |
| Left behind | 0 | none visible on paper |

Plain numbers: commands typed about 11 to 14 (`git clone`, `install.sh`, `devvm setup` two
or three times, one or two printed `sudo` lines, logging in again, possibly
`sudo install -d` and `ssh-keygen`, `devvm create`, `devvm setup-dev`, `devvm ssh`,
`claude`); uses of administrator rights 2 to 3; documents opened 1 (the README; the links
to `docs/` were not needed); the first steps start at line 203 of 351, installation at 192,
after about 160 lines of reasons.

Soft scale by the plugin's rule, from extraneous events: **heavy** (concepts the step needs
and lookups outside the product's own documentation). The rule rests on little; a single
count does not carry, the kinds of event do. Counted by an agent pretending to the profile:
a lower bound.

Causes: 12 events from 10 causes; 9 of the events can be mended in the text, mostly with
one line each (ssh key and passphrase, the Claude Code login without a browser, the
workstation's memory and disk, "if unsure" for the backend, what to do on the shared-folder
warning). The product-only events: setup's proposal of a container when Docker or Podman is
there, and the Ubuntu-version behaviour.

## Where I would have stopped reading, and why

At "The barrier" (line 89). The first screen had convinced me, and "The ways without it"
and the table still read as reassurance, but "The barrier" opens with agent forwarding, X11,
`ForwardAgent`, agent sockets and `site.env`, and its third point carries `virtiofsd`
version numbers in a bold heading. I would have taken the first screen's link to
"Getting it running". The cost of skipping: the Ubuntu 22.04/24.04 caveat and the Docker
refusal are explained only there, so I would meet both first as a warning or a refusal in
step 1 or 2. In the first steps, the place I would most likely have stopped is step 1c if I
have no ssh key, or 1a' if our IT has installed Docker.
