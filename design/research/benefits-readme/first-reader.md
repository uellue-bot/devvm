# First reader (step 12)

Reader: the assumed profile of brief 12 (developer on a Linux workstation with `sudo`, Docker at
`docker run` / `docker compose up` level, never used libvirt, `virsh`, `virt-install`, cloud-init,
cloud images, shared folders into a VM, snapshots). Not confirmed by a person.
Started 13:04 UTC (`date`), 2026-12-22.

## Four answers, after the first screen only (README lines 1-32), before reading on

- **1 What is this.** A command-line tool that makes a separate Linux machine for each git
  checkout (each branch or worktree) on my own workstation. By default a virtual machine (libvirt/
  KVM), or a Podman or Docker container if I ask. My checkout is shared into it at
  `/workspaces/<folder>`, I log in with SSH, and there I have root, `sudo` and Docker. Four
  commands: `create`, `ssh`, `reset`, `destroy`.
- **2 For me? How can I tell.** Yes, probably. The second paragraph describes my situation almost
  word for word: Linux workstation, a project whose services and tests need root, system packages
  or Docker, sometimes a coding agent doing the work. It also names what I do today (run it on the
  workstation, or in a project container). What I cannot tell yet: whether my workstation can run
  libvirt/KVM at all, and what I have to install; the first screen does not say what it needs.
- **3 Without it, and the cost.** I keep doing what I do: `sudo apt install` on the workstation,
  my user in the `docker` group, or a container for the project, and an agent running as me. The
  cost the README names: whatever runs as me (an agent, a test) reaches my SSH keys, logins and
  tokens. Costs I add myself: packages and Docker state pile up on the workstation; branches share
  one environment; an agent with `docker` group membership is close to root on my machine. The
  first screen does not say how much time or risk this is in practice; the credential point is the
  one that would make me care.
- **4 Next.** Follow the link "A first machine" to see what `devvm create` needs (install, KVM,
  disk space, time) and whether it works on my workstation without much setup.

Unknown terms on the first screen: **libvirt** (heard the name, never used), **KVM** (know it is
virtualisation in the kernel, not how to check I have it), **Podman** (heard of, not used),
**forward an SSH agent** (know `ssh-agent` vaguely, not what forwarding means here or why it
matters). Understood without help: virtual machine with its own kernel, `sudo` without a password,
worktree, `/workspaces/<folder>`, "same file owner".

## Unknown terms after the first screen (README lines 33-126)

None of these is needed by a step of "A first machine"; they are findings against the text, not
load of the task. In the table "What devvm settles": **the `devcontainer` command**, **cloud
image** (explained in the cell), **cloud-init** (explained as "first-boot configuration"), **`virsh
domifaddr`**, **libvirt storage pool**, **a Docker feature, which runs privileged** (do not know
what "feature" means here), **"serves shared folders as the user where the host allows it"** (row
"Can root in it change my files as root?": could not tell what it means or when the host does not
allow it), **the project's set-up script** (row "Has it finished setting up?": never said what it is
or where it lives, and the first steps do not mention it), **`prune`**, **SHA-256 pinned to a dated
build** (understood roughly). In "A first machine": **virtiofsd** (a package to install, not
explained; acceptable), **"made from a Git remote"** (for agent machines: roughly understood as
"cloned, not shared"), **"the login of the account that agent machines work as"** (which account?
GitHub? a user in the VM?), **Rocky** (know the name only).

## The first steps on paper ("A first machine", README lines 66-125)

Counted on paper, not by a run. Profile as in the brief, not on record. Task: from nothing to
logged in to a VM of my project's checkout, with `sudo docker run hello-world` working. Goal:
isolation (root, packages, Docker and an agent's work off the workstation, my credentials out of
reach). Nothing prepared. Host assumed: Debian 13 or Ubuntu 26.04 with enough disk and memory.

Per step: K = will I know what to do; W = will I know it worked.

| # | Step (source: README) | K | W | Events (indicator; extraneous or intrinsic; cause) |
|---|---|---|---|---|
| S1 | Check the host is supported (l. 68-70) | yes | yes | - |
| S2 | `sudo apt install qemu-system-x86 ...` (l. 73) | partly | yes (apt) | Concept the step needs: "A VM needs KVM": nothing says how to tell whether my workstation has it (CPU virtualisation, BIOS setting, `/dev/kvm`); extraneous, **text**. Lookup outside (a search) for the same; extraneous, **text**. |
| S3 | `sudo usermod -aG libvirt $USER  # then log in again` (l. 74) | partly | no | Feedback missing: "log in again" (out of the desktop? a new terminal? reboot?) and nothing says how to check it took (`groups`); extraneous, **text**. |
| S4 | `git clone ... ~/.local/share/devvm` (l. 81) | yes | yes | - |
| S5 | `~/.local/share/devvm/install.sh` (l. 82) | yes | not from the text | Hidden dependency: links into `~/.local/bin`; if that is not on my `PATH`, the next `devvm setup` gives "command not found" and the text does not say so; extraneous, **text** (could also be the product, if `install.sh` does not warn; not known from the text). |
| S6a | `devvm setup`: folder for images and disks; default `/var/lib/libvirt/images/devvm` (l. 86, 94-96) | yes | yes | Recovery, fix named: the default lies in root's folder, `setup` stops and names `sudo install -d -o USER FOLDER`, then run `setup` again; extraneous, **product** (its default). Intrinsic: check free disk for "about 100 GB per VM" (`df`). Text inconsistency: 100 GB here, 80 GB disk in the table (l. 44); **text**. |
| S6b | `setup`: SSH public key (l. 87, 97-98) | yes | yes | - (I have a key in `~/.ssh`). |
| S6c | `setup`: "Make VMs agent machines by default?", Enter = yes (l. 87-89, 99-102) | partly | yes | Decision without a default that fits the task: the default (yes) gives a machine that shares nothing, while the first screen and my task want the shared checkout; the text tells me to answer `n`, so following it closely avoids the recovery (`create` refuses and names `--no-agent`); extraneous, **product** (its default), mended in part by the text. Left open by the text: I sometimes let an agent work, so which do I want? The first screen promised the agent case in the shared machine; this bullet says agent machines share nothing; **text** (the answer is under "Which machine when", which the first steps do not link). |
| S6d | `setup` finishes (l. 86-105) | - | not from the text | Feedback missing in the text: it lists where `setup` stops, but not what it shows when it is done; **text** (the product may say it). Also "can stop in three places, and the first `create` in one" is followed by four bullets, the fourth about `create`, mixed in with `setup`'s; **text**, cost a re-read. |
| S7 | `cd ~/src/myproject; devvm create` (l. 110-119) | yes | yes | Intrinsic: confirm 8 cores, 16 GB, 80 GB (check my RAM). Feedback: ends with `myproject-main is ready, with snapshot "clean" ...`: good. The text does not say how long the wait is (download, Docker install); noted, not counted. On an Ubuntu 24.04 host: recovery, fix named (three commands, VM off); **product** (host limitation); not on my assumed host, not counted. |
| S8 | `devvm ssh`, then `sudo docker run hello-world` (l. 122) | yes | yes | - (`hello-world` output shows it). |

Counts (extraneous in brackets; all events here are extraneous):

| Indicator | Count | Events |
|---|---|---|
| Decision without a default | 1 (1) | S6c agent-machine default (product) |
| Concept the step needs | 1 (1) | S2 KVM, how to tell I have it (text) |
| Lookup | 1 (1) | S2 outside: a search (text) |
| Value to carry | 0 | |
| Hidden dependency | 1 (1) | S5 `~/.local/bin` on `PATH` (text) |
| Feedback missing or misleading | 3 (3) | S3 re-login (text), S5 install (text), S6d setup done (text) |
| Recovery | 1 (1) | S6a root's folder, fix named (product) |
| Irreversible step | 0 | |
| Something of others in reach | 0 | noted: the table (l. 54) says the system's libvirt lists every user's VMs; devvm acts on the machine named after folder and branch and marks it in `ls`; not counted |
| Goal undone | 0 | noted: l. 56-60 warn that a program in the machine can leave something in the shared checkout that later runs on the workstation; relevant when an agent works in a shared machine; not on the first-steps path |
| Left behind | 0 | |

Causes: text 6 events in 5 causes (KVM check, re-login check, `PATH`, setup's success, agent
choice left open); product 2 (folder default, agent default). Only the text's can be mended here.

Plain numbers: commands typed on the workstation about 10 (`apt install`, `usermod`, re-login,
`git clone`, `install.sh`, `devvm setup` twice, `sudo install -d`, `cd`, `devvm create`, `devvm
ssh`), plus one in the machine; administrator rights used 3 times on the workstation (`apt`,
`usermod`, `sudo install`); documents opened 1 (README; `docs/installation.md` only for other
hosts); distance: "A first machine" starts at line 66, after a 15-row table, but the first screen
links straight to it.

Soft scale (by the rule in load-indicators.md, which rests on little; counts from one reader on
paper are a lower bound): **heavy**, because of one concept plus an outside lookup (KVM). That
event is from the text and one line would mend it; without it the steps would be **moderate**
(the agent-machine decision, the hidden `PATH` dependency).

## Where I would have stopped reading, and why

- In the table "What devvm settles", at about row 8 ("Can root in it change my files as root?"):
  the answer is opaque to me and the rows are long; I would skip to "A first machine" by the
  first screen's link.
- In "A first machine", at the agent-machine bullet (l. 99-102). The first screen told me devvm
  is for work "by a person or a coding agent" with the checkout shared; here an agent machine
  "shares nothing" and is the default. Since I sometimes let an agent work, I would stop to find
  out which I want, and leave the first steps for "Which machine when". A sentence here saying
  which to pick for "I and sometimes an agent, on my checkout" would keep me on the path.
- Before that, I would pause at S2 to find out whether my workstation has KVM, outside the README.

Finished 13:06 UTC (`date`): about 2 minutes of work (13:04 to 13:06).
