# Brief: walker

First read `/home/dev/devvm/.worktrees/why-pilot/design/research/benefits-readme/briefs/rules.md`
and keep to it. Of the research folder you may read: that file, this one,
`inventory.md` and `variants.md` (for the rows and their ids). Not `why.md`,
`readers.md`, `product-statement.md` or anything else there.

Compare doing one task with devvm and without it. Everything is **on paper**: nothing
is created, started or installed; label every count "on paper".

**The task:** on a Linux workstation (Debian 13) with a project in a git checkout, get
a coding agent (Claude Code) to work on that project in a place where it has root
rights and Docker but cannot reach the workstation's credentials or the rest of the
workstation. The end the person would recognise: "I am logged in to a machine that has
my checkout and my project's packages, `claude` starts there, and I know how to throw
the machine away and get a fresh one."

**The person doing it:** a colleague who works with coding agents and became uneasy
about what an agent can reach on their workstation, and who is not willing to become
an expert in containers or virtualisation first.
- Knows: git as a user (clone, branch, commit, push); a shell well enough to paste and
  run commands and read their output; Claude Code in an editor or terminal; that a
  virtual machine is a computer inside the computer; has an SSH key and has used `ssh`.
- Has: the workstation, `sudo` on it, the checkout.
- Has never, and treat each as unknown to them: libvirt, KVM, `virsh`, `virt-install`,
  virt-manager; a cloud image, cloud-init, a storage pool, virtiofs; how to reach into
  a VM and get files in and out; Docker beyond running a container someone gave them;
  Podman; devcontainers' configuration file; the words rootless, backend, guest,
  snapshot.

Read `/home/dev/skills/.worktrees/run-v1/plugins/kaizen/references/load-indicators.md`
and count as it says. An agent under-counts lookups and missing concepts: count
against the profile above, not against what you know.

**The ways without devvm**, each to the same end:

- A. A devcontainer: the configuration file and the `devcontainer` command line (or
  the editor), with Docker inside it for the project's services.
- B. A libvirt VM made by hand, from the shell (the person reaches hosts through a
  shell; a GUI is no help there): a cloud image, cloud-init, `virt-install`, `virsh`,
  SSH into it, the checkout made available in it, a state to return to.
- C. A container made by hand with Docker or Podman, kept running, with the checkout
  in it.
- D. Nothing: the agent runs on the workstation itself, as before. Write what the
  person has to decide and watch while it works (its permission prompts, what is in
  reach), from Claude Code's own documentation; this way has few steps and its load is
  of another kind: say so, and do not force it into the step table where it does not
  fit.

For each, write the steps this person takes to reach the task's end, from that tool's
own documentation or help: name the page or command for every step. You may run
`--help` and `man` for `virt-install`, `virsh`, `podman`, `docker`, `devcontainer`
where they are installed here, and fetch pages of these tools' own documentation
(libvirt.org, cloud-init's documentation, the Debian cloud images page, docs.docker.com,
docs.podman.io, containers.dev, code.visualstudio.com for devcontainers, Claude Code's
documentation at docs.claude.com or code.claude.com); no other sites, no search engine
results as a source, and send nothing about this project or its owner to any service.
Do not write steps from memory, and where you could not find a step's source, say so
in that step. Include what the person has to find out before the first step.

Then the same task with devvm, twice, from its help (`./devvm --help`) and code
(`devvm`, `install.sh`, `defaults.env`), not from `README.md` (do not read it):

- E. devvm with its default, a libvirt VM: prerequisites, `install.sh`, `devvm setup`,
  `devvm create`, `devvm setup-dev`, `devvm ssh`, `devvm reset`.
- F. devvm with `--backend podman`, for a person without `sudo` and outside the groups
  `libvirt` and `docker`: say from the code what they still need from someone with
  root (for instance entries in `/etc/subuid`), and what they give up.

Read what devvm prints at each step from the code (the messages and "Next:" hints),
since nothing is run: the second question per step (will they know it worked?) is
answered from those.

Write `/home/dev/devvm/.worktrees/why-pilot/design/research/benefits-readme/spares.md`:

1. Per way, the steps with their sources and the two questions per step, then the
   indicator table (each indicator's count, extraneous in brackets, the events listed
   with their step), and the soft scale by its rule. Never one sum.
2. One table with a row per question the task poses (which image; how to check it;
   how the machine gets a user and a key; how to log in without accepting an unknown
   host key; how the checkout gets in and who owns its files; how the project's
   packages get in; how Claude Code gets in and logs in; which credentials are in
   reach; how to tell my machine from others'; how to get back to a clean state; what
   to remove afterwards; and the others you meet). Columns: the question; how each of
   A to D meets it, with the source; how devvm settles it (a default, a command, a
   check), with the inventory row id, the source in the code and the variants it holds
   for, or "not settled by devvm"; the indicator it removes or leaves.
3. What devvm adds as load of its own (its prerequisites, its own concepts, its
   questions at `setup` and `create`): the same count, not softened.

Final message: the indicator table per way (A to F), and the five rows of table 2
where devvm removes most, and the three where it removes nothing or adds load.
