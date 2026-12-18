# Brief: what devvm spares (step 7, the walker)

First read `/home/dev/devvm/.worktrees/why-b/design/research/benefits-readme/briefs/00-rules-for-all.md`: its rules hold for you.

Compare doing one task with devvm and without it. Everything is counted **on paper**: you run nothing but help and manual pages.

**The task:** a coding agent (Claude Code) is to work on my git repository in a machine separate from my workstation. The end the person would recognise: "I am in a shell inside a new machine, my repository is there, Claude Code is installed there, and I can start it." **The goal it serves:** whatever the agent does in there cannot damage my workstation or other people's things on it. A step can reach the end and undo the goal; count that as the load indicators say.

**The person doing it** (the owner's words, given by a stand-in, and the session's profile; read it in full in `/home/dev/devvm/.worktrees/why-b/design/research/benefits-readme/readers.md`, section "After the round", which holds over the rest of that file): a colleague who works with coding agents, runs one directly on the workstation today, "got uncomfortable after realizing what could happen, but is also not ready to become a containerization and virtualization expert"; a novice; little Docker knowledge. Knows git as a user, a shell well enough to follow commands from a text, and `sudo apt install` when told the line. Has a Linux workstation (Debian or Ubuntu; possibly shared with colleagues), a git repository, and can make an SSH key when told how. Has never used libvirt, `virsh`, `virt-install`, cloud-init, a devcontainer configuration, a folder shared into a virtual machine, or a snapshot. Does not know the words libvirt, KVM, cloud-init, cloud image, qcow2, virtiofs, storage pool, rootless container.

Read `/home/dev/skills/.worktrees/run-v2/plugins/kaizen/references/load-indicators.md` (that one file; do not follow its web links) and count as it says. You know this field from training and the person does not: treat as unknown everything the profile lacks, and use a command only after finding it in a source this person could reach.

## The ways without devvm

The ways the owner named (`/home/dev/devvm/.worktrees/why-b/design/research/benefits-readme/why.md`, section "The owner's answers", A1 to A9; you may read that file):

1. **Nothing at all**: the agent runs directly on the workstation, as today. Write what the person does and what is then within the agent's reach; this way reaches the end in name only and undoes the goal. Source for what Claude Code itself says about permissions or sandboxing: only if you find it in a page of Claude Code's own documentation (docs.claude.com or code.claude.com); otherwise say "no source read".
2. **A devcontainer**: from the Dev Containers documentation (containers.dev, code.visualstudio.com/docs/devcontainers, the `devcontainer` command's help if installed, and Claude Code's own documentation page on devcontainers if there is one).
3. **libvirt by hand**: a virtual machine made with `virt-install` and managed with `virsh`, from a distribution's cloud image, set up with cloud-init, the repository brought in, Claude Code installed. From `virt-install --help` and `man virt-install`, `virsh help`, libvirt.org, cloud-init's documentation (cloudinit.readthedocs.io or docs.cloud-init.io) and the distribution's page for its cloud images.

For each way write the steps this person takes to reach the task's end, from that tool's own documentation or help: name the page or command for every step. You may fetch web pages of those tools' own documentation only (the sites named above, plus docs.docker.com and podman.io for what a devcontainer needs installed); no search engine results as a source, no blogs, no forum answers. Do not write steps from memory; where you could not find a step's source, say so in the step ("no source found: …"), and count the lookup as outside. Include what the person has to find out before the first step (which tool, which image, where to put it). Name what you take as prepared and do not count.

## The same task with devvm

From devvm's help (`./devvm --help`, run in `/home/dev/devvm/.worktrees/why-b`), its code (`devvm`, `install.sh`, `defaults.env`, `images`, `guest/setup-dev.sh`, `cloud-init/`) and the inventory (`/home/dev/devvm/.worktrees/why-b/design/research/benefits-readme/inventory.md`, rows `I1` to `I171`), **not from `README.md`**: do not read `README.md`. The default way first (a libvirt virtual machine with the checkout shared): prerequisites, `install.sh`, `devvm setup`, `devvm create`, `devvm setup-dev`, `devvm ssh`. Count by the same rules. Where devvm itself adds an event (a question it asks before anything explains the term, a default that makes a later step fail or that undoes the goal, a prerequisite it names only when it fails), list it apart, with its source (`file:line`). Then, in a few lines, what changes in the count with `--backend podman`.

## What to write

Write `/home/dev/devvm/.worktrees/why-b/design/research/benefits-readme/spares.md`:

- per way, the steps with their sources and the two questions per step, then the indicator table as `load-indicators.md` says (extraneous in brackets, events listed with step and cause, the plain numbers, the level by the rule, and the sentence that the level and the kinds of event carry while a single count does not);
- then one table with a row per question the task poses (for example: where does the machine come from, which system goes into it, how do I get in, how does my repository get in, how does the agent get in, what can the agent reach, how do I see what is running and tell mine from others', how do I go back to a clean state, how do I get rid of it): the question, worded as that person would ask it, without a term of any of the tools; how each way without devvm meets it, with the source; how devvm settles it (a default, a command, a check), with the source, the inventory row (`I…`) and the variants it holds for, or "not settled by devvm"; the indicator. Give each row an id (`S1`, `S2`, …);
- then the events devvm adds, each with its source.

Label everything "on paper". Final message: the indicator table per way, the five rows where devvm removes most, and the events devvm adds.
