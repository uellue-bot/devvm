# Brief: walker (step 7, what it spares)

First read `/home/dev/devvm/.worktrees/why-a/design/research/benefits-readme/briefs/00-rules-for-all.md`;
its rules hold. Everything in this step is **on paper**: nothing is created or started.

Compare doing one task with devvm and without it.

**The task:** on a Linux workstation, get a shell in a fresh machine that holds the checkout of
my project, where I (or a coding agent) can use `sudo`, install system packages and run Docker
containers; return it to its fresh state once; and remove it afterwards. The end the person would
recognise: "I am logged in to a new machine, my project's files are there, `sudo docker run
hello-world` works in it, and I know how to put it back and how to get rid of it." **The goal it
serves:** what is done in there (as root, with Docker, by an agent) does not damage the
workstation and cannot use the workstation's credentials. A step can reach the end and undo the
goal: count that.

**The person doing it** (profile not on record; the session assumed it, taking less where unsure):
a developer or research software engineer on a Linux x86_64 workstation they may use `sudo` on,
with an SSH key and the project's git checkout. They know the shell, git, `ssh` to a server,
Docker at the level of `docker run` and `docker compose up`, and `apt`. They have never made a
virtual machine from the command line; never used libvirt, `virsh` or `virt-install`; never
written cloud-init data, picked or verified a cloud image, shared a folder into a VM, or taken a
snapshot from the command line. Terms they do not know: libvirt, KVM, cloud image, cloud-init,
virtiofs, storage pool, qcow2, libvirt's NAT network, devcontainer.json (they may have used one
through an editor, never written one). Treat all of that as unknown: use a command only after
finding it in a source this person could reach.

Read `/home/dev/skills/.worktrees/run-v2/plugins/kaizen/references/load-indicators.md` and count as
it says (that one file only).

**The ways without devvm** (the alternatives the why names):

- **A. Directly on the workstation:** the person's user in the `docker` group, `sudo` for system
  packages; no machine. Source: Docker's own documentation (`docker --help`, `man docker`, and
  docs.docker.com, e.g. the post-installation page on the `docker` group).
- **B. A devcontainer:** a container for the project made with the `devcontainer` command
  (`devcontainer --help`, `devcontainer up --help`, and containers.dev, its own documentation),
  including what it takes to run Docker inside it and to use `sudo` there.
- **C. A virtual machine by hand with libvirt's own tools:** `virt-install`, `virsh`, `qemu-img`
  (their `--help` and manual pages on this machine: `man virt-install`, `man virsh`; and
  libvirt.org), from a distribution's cloud image, with the checkout shared into it, a snapshot to
  return to, and its removal.

For each, write the steps this person takes to reach the task's end, from that tool's own
documentation or help: name the page or command for every step. You may fetch web pages of those
tools' own documentation only (docs.docker.com, containers.dev, libvirt.org, virt-manager.org's
manual pages, podman.io); where a step needs a source outside them (for example where to get a
cloud image, or how to write cloud-init data), do not fetch it: count the lookup as "outside" and
say which source would be needed. Do not write steps from memory, and where you could not find a
step's source, say so. Include what the person has to find out before the first step.

Then the same task **with devvm**, from its help (`./devvm --help` in the worktree) and its code
(`devvm`, `install.sh`, `defaults.env`, `images`, `cloud-init/`, `guest/`), not from `README.md`,
counted by the same rules, for its default (a libvirt VM with the checkout shared). Read the
messages and questions that `setup` and `create` print from the code, since they may not be run.
Where devvm itself adds an event (a question it asks before anything explains the term, a default
that makes a later step fail, a prerequisite it names only when it is missing), list it apart, with
its source (`file:line`).

Write `/home/dev/devvm/.worktrees/why-a/design/research/benefits-readme/spares.md`: per way, the
steps with their sources and the two questions per step, then the indicator table (extraneous in
brackets, the events listed with their step and cause, the plain numbers, the soft level by the
rule, with the caveat the reference asks for); then one table with a row per question the task
poses (which system runs in the machine and where it comes from, how big it is, how to log in, how
to know it is the right machine, how the project's files get in and who owns them there, what of
the workstation the machine can reach, how to get back to the fresh state, what to remove
afterwards, ...): the question; how each way without devvm meets it, with the source; how devvm
settles it (a default, a command, a check), with the source (`file:line`) and the variants it holds
for, or "not settled"; the indicator. Give each row an id (`S1`, `S2`, ...). Word each question as
that person would ask it, without a term of any of the tools. Label everything "on paper". Say
that the counts are a lower bound and that the pretence of not knowing is weak, as the reference
asks.

Final message: the indicator table per way, the five rows where devvm removes most, the events
devvm adds, and the minutes you worked (`date -u +%H:%M` at start and end).
