# First reader: devvm README, first screen and "Getting started"

On paper: nothing was run. The profile comes from the brief, not from a stakeholder
record. I use Claude Code on my Linux workstation and am uneasy about what it can
reach. I know git as a user, paste shell commands and have an SSH key. I have used
Docker only to run a container I was given. libvirt, KVM, `virsh`, cloud-init,
virtiofs, Podman, "rootless", "backend", "guest" and "snapshot" are unknown to me.

How the reading went: my first read of `README.md` returned lines 1 to 40. That
covers the first screen (lines 1 to 25) plus the heading "Without devvm, and with it",
its first two paragraphs and the first table row. I wrote the answers below from lines
1 to 25. Because I saw those extra lines, the answers are not strictly from the first
screen alone, but nothing in them comes from the extra lines. My second read went past
"Getting started" up to "Usage" (line 199). Where something from beyond "Getting
started" shaped a remark below, the remark says so.

## Four answers, from the first screen

- **1 What is this?** A command-line tool that makes an isolated machine for one git
  checkout with one command: by default a virtual machine, otherwise a container. The
  machine has the project's packages and my checkout in it, and a second command adds
  Claude Code. My SSH keys and logins stay out of it. I manage the machine by its
  project and branch, not by an id.
- **2 Is it for someone like me, and how can I tell?** Yes. The second paragraph
  describes me almost word for word: I let an agent work on my code, I am uneasy about
  what it can reach, and I do not want to learn VMs or containers first. "Linux
  workstations" fits too. The first bullet ("root rights end at the machine", no SSH
  agent, only named folders) answers exactly what worries me.
- **3 What would I do today without it, and what would that cost me?** Keep running
  Claude Code directly on my workstation, where a command it runs can use my SSH keys,
  my logins and my other projects. The alternatives it names, a devcontainer or a
  hand-made VM, mean learning tools I do not know. I cannot tell how long that would
  take, which is why I have not done it.
- **4 What would I do next?** Follow the "Getting started" link and see whether the
  steps look like an afternoon or a week.

Terms I did not know on the first screen:

- devcontainer
- Podman (I know the name only)
- "forwards an SSH agent" (I have a key, but I have not met agent forwarding)
- "hand-made virtual machine": made with what?
- "the machine of its checkout": does it mean one machine per checkout?

Questions it left open:

- What technology runs the virtual machine, and does my workstation need anything
  special for it?
- Which command is the "second command" that adds Claude Code?

## Unknown terms, all reading

- From the first screen: devcontainer, Podman, SSH agent forwarding.
- From "Getting started":
  - QEMU, libvirt and `virtiofsd`. "The programs that run virtual machines" explains
    them well enough to paste the line, but not what `virtiofsd` or `acl` are for.
  - The group `libvirt`.
  - "agent machine". It is linked, but the name confuses me: I *am* someone who lets
    an agent work, so why should I answer `n`?
  - "saved state" and "snapshot". The text explains them in passing.
  - "the machine's distribution". Which one is it? "Getting started" does not say;
    "Debian 13" appears only further down.
  - "the kaizen plugin", "Matt Pocock's skills", OpenSpec, and "tools for terminal
    screenshots".
- From the extra lines I saw before answering (not used in the answers): `virt-install`.

## Indicator table: task "logged in to a new virtual machine that has my checkout, with Claude Code started"

Counted on paper, against the brief's profile. The scale is a rule from
`load-indicators.md`, not a felt rating; it rests on little, and a person's own rating
replaces it when one is given. The counts are a lower bound.

Per step, two questions: will I know what to do, and will I know it worked?

| Step | Know what to do? | Know it worked? |
|---|---|---|
| 1 Prerequisites | Mostly: paste the `apt` line and the `usermod` line. Not whether the Docker remark applies to me. | Packages: `apt` shows it. Group: nothing says how to check it, or whether "log in again" means the desktop session. |
| 2 Install, `devvm setup` | The commands, yes. The three questions: two have an answer in the text; the key question does not say whether a key is offered. | Partly. Setup checks the step 1 programs. Nothing says what a finished setup prints. |
| 3 `devvm init`, packages | No: which packages, and named for which distribution? Do pip or npm dependencies belong here? Do I commit `.devvm/config.env`? | No feedback until `create`. |
| 4 `devvm create` | Yes, with defaults throughout. | Yes: it says what it waits for and prints the next commands. |
| 5 `setup-dev`, `ssh`, `claude` | The commands, yes. Whether to accept five extra parts I do not know, no. How a Claude login works without a browser in the machine, no. | Yes: a shell, then Claude starts. |
| 6 snapshot, reset, destroy | Yes, and the note that `reset` does not touch the checkout is clear. | Not said for `snapshot` or `destroy`. |

Counts per indicator: total, with the extraneous count in brackets.

| Indicator | Count (extraneous) | Events, with step |
|---|---|---|
| Decision without a default | 3 (2) | 2: which public key; the text does not say one is offered (intrinsic). 3: which project packages, and whether the pip or npm dependencies belong there (intrinsic for "which"; the unclear scope is extraneous). 5: accept or refuse five parts I do not know, with no hint at what they do for me (extraneous). |
| Concept to know beforehand | 6 (6) | 1: `virtiofsd`/`acl` (pasted blind) and the `libvirt` group: what does membership let me, or anything I run, do? 2: "agent machine" (linked; the name contradicts my situation). 3: "the machine's distribution", not named in "Getting started". 5: kaizen plugin, Matt Pocock's skills, OpenSpec. 6: saved state/snapshot (explained in passing, enough to go on). |
| Lookup | 3 (3) | 1: "hosts that also run Docker" sends me to `docs/reference.md#prerequisites` (the product's docs). I have Docker on my workstation, so I would have to go; I did not read it, per the brief. 2: if `~/.local/bin` is not on my `PATH`, how do I add it? Not in the text, so outside it (conditional). 3: Python and Node.js dependencies would send me to "Project configuration" (README). |
| Value to carry | 1 (0) | 6: the name `dev` given at `snapshot`, needed at `reset`; "Getting started" shows no way to list it. |
| Hidden dependency | 2 (2) | 1 to 2: Docker on the host and libvirt affect each other in a way the text does not state. 2 to 4: the answer to "agent machines by default" decides whether `create` works; the text and the refusal both name it, so it is half hidden. |
| Step without feedback | 2 (2) | 1: no way to check the `libvirt` group after logging in again. 3: nothing checks `config.env` until `create`. |
| Recovery | 1 (1) | 2: the offered images folder under `/var/lib/libvirt` cannot be made as my user on a fresh host, so setup stops; I run the printed `sudo` line and start setup again. This is expected on a first run, not a mistake of mine. |
| Irreversible step | 1 (0) | 6: `destroy` removes the machine. "Getting started" does not say it asks first; "Usage", beyond the section, says it does. |
| Something of others in reach | 0 | none |

Scale, by the rule: **heavy**. Step 2 has a recovery. Step 5 has concepts that nothing
at hand explains. Step 2 needs a lookup outside the product if `PATH` is not set.
Without step 5's concepts and the recovery, it would be moderate. Step 4 is light, and
is the best step of the walk.

Other remarks:

- Step 2 offers an images folder of "about 100 GB per machine"; step 4's default disk is
  80 GB. I do not know whether these add up, and I have to check my free disk space
  first.
- Step 4's defaults, 8 cores and 16384 MB of memory: are they taken away from my
  workstation while the machine runs? The section does not say. "Usage" mentions `save`
  to "free memory and cores", which suggests yes.
- In step 5, the default puts three third-party plugins or toolkits into the machine
  that the agent then uses. For a reader who came because of unease about what the
  agent does, a default that installs unknown extras pushes against the reason I came.
  I would use `--parts git,claude` and wonder why that is not the default.
- Step 1 makes me join the `libvirt` group. The section "What devvm does not protect",
  which I read past "Getting started", says that membership in `docker` is as good as
  root. I would then want to know whether the same holds for `libvirt`, and the README
  does not say.

## Where I would have stopped reading, and why

I would read the first screen completely and jump straight to "Getting started",
skipping the comparison table. Within "Getting started" I would stall at step 1's
"hosts that also run Docker": I run Docker, the line implies it matters, and it does
not say how. I would follow the link before installing anything. If the reference
answers it in a paragraph, I would go on and try steps 1 to 5. The other places I would
slow down are the `n` answer for agent machines and the five unknown parts in step 5.
After "Getting started" I would stop reading and try it. I would come back later only
for "What devvm does not protect", which belongs closer to the top for someone in my
position: its first point, that the machine can change my checkout and its git hooks,
answers "what can the agent reach" more honestly than the first screen does.
