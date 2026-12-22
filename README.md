# devvm

devvm is one command that makes and manages a separate machine for working on a git
repository: by default a virtual machine (a whole simulated computer, the stronger
separation), or a container (a walled-off part of the workstation's system) made by
Podman or Docker. It lets a coding
agent such as Claude Code, or a project's tests and services, work freely in there, with
what could do more damage than one is willing to absorb kept out of reach, and without
first learning how such machines are set up.

It is for people who let a coding agent work on their own Linux workstation and have
become uneasy about it. There the agent runs as its user, with their keys, logins, other
projects and files in its reach, so it has to be watched. devvm has settled the
questions such a machine poses:

- **Which system, and how big?** By default Debian 13, 8 processor cores, 16 GB of
  memory, 80 GB of disk.
- **How do I get in, and my project?** `devvm ssh` logs in. By default the project's
  folder appears in the machine; changes there are changes in the checkout.
- **What of mine can it reach?** By default the project's folder and nothing else of the
  home folder; see [what stays in reach](#what-it-does-not-do-or-protect).
- **Which machine is mine?** Each is named after project and branch, commands act on the
  current checkout's, and removing one asks first.

After a one-time [installation](#getting-it-running), in a checkout:

```
devvm create       # make the machine and wait for it
devvm setup-dev    # install Claude Code
devvm ssh          # log in; then: claude
```

## Why devvm: what it settles, and what one would do otherwise

### The ways without it

- **The agent directly on the workstation.** Nothing to set up. The agent acts as its
  user, with everything that user can read, change or log in to.
- **A development container**: a container described by a configuration file in the
  project. The file has to be written, a container tool installed, and seeing, stopping
  and removing what runs is done with that tool's own commands: with Docker, among the
  containers of everyone on the workstation.
- **A virtual machine made by hand.** Several tools and documents have to be found and
  combined; system, size, user, login and the folder for the project are each a decision
  or a step, and nothing says when the machine is ready.
- **A virtual machine made with a graphical manager.** The same pieces, by clicks, and a
  desktop is needed where the workstation may be reached by shell only.
- **A container made by hand.** A container is at first no machine to log in to: it ends
  with the program started in it, and who owns the files it writes has to be arranged.

Each of the four ways to a separate machine needs reading outside the tool's own
documentation, and concepts a first user does not have. With devvm, what remains to be
read is in its own output, its help and this README.

### The questions a machine of one's own poses

| The question | By hand | With devvm |
|---|---|---|
| Which system, and where does it come from safely? | Choose among a distribution's downloads and verify the file | Debian 13 by default. For a virtual machine a dated build, checked against its recorded checksum before use; for a container the distribution's own image. `devvm images` lists the others |
| How big is it? | Cores, memory and disk have no default | 8 cores, 16 GB, 80 GB (a container: cores and memory), each shown with where the value comes from and changeable at the question |
| How do I log in? | Set up a user and a key, find the machine's address | `devvm ssh`, with the key named once in `devvm setup`. The machine's identity is made on the workstation before the first connection, and every connection checks it |
| How does my repository get in, and do my changes come back? | A shared folder is set up in two places, and files end up with another owner | The checkout is shared at `/workspaces/<folder>`, and the user in the machine has the same user and group id as on the workstation. Or nothing is shared, and commits travel with `devvm push` and `devvm fetch` |
| What of mine can the machine reach? | Depends on one's own ssh settings and on how the folder is shared | See [the barrier](#the-barrier) below |
| Which one is mine? | A list of machines or containers, other users' among them, some known only by an id | `devvm ls` lists each machine by a readable name, other users' virtual machines among them, and marks this checkout's with `*` |
| Is it ready? | Not said | `devvm create` waits until the machine is set up and says "is ready"; a failed set-up fails `create` |
| How do I go back to a clean state? | Plan a saved state beforehand, or build the machine again | For a virtual machine, `create` records the state "clean" (on a workstation with Ubuntu 24.04, whose software cannot record a running machine that has a shared folder, `create` says that it did not and how to record it with the machine off). `devvm reset` returns to it; where it finds unpushed work in the machine, it lists it and asks first. A container has no reset |
| How do I remove it? | Removal runs without a question on whatever is named | `devvm destroy` acts on this checkout's machine and asks first; `devvm prune` removes downloaded systems that no machine uses and that were not downloaded or used in the last 7 days |
| What do I install, and with which rights? | Package names from several pages | devvm prints the install line for the workstation's distribution, then the next step |

### Why it exists

Its author ran a coding agent directly on the workstation, then in a development
container, and had used virtual machines through a graphical manager. The existing tools
were, in the author's words, too general and "actually too capable": "I need to know and
understand what I want from them, how to use them for the purpose of working on code
reasonably safely." A container was limiting for a project that brings up services of its
own. What was wanted instead: "some VM that works", with "my repo and its
dependencies, Claude, and tools to manage the VM life cycle".

The author gives two reasons for it. One is the barrier: "mere instructions are a weak
safeguard", and an agent needs to be surrounded "with barriers so that one can let it
loose and not watch everything it does". The other is the ease: one command for virtual
machines and for Podman and Docker containers, a GPU passed in "just like this", and a
set-up with which one can "get started with development right off the bat".

The author expects that most people will keep running agents directly on their
workstation unless there is "a very easy path to run them in isolation without needing
to be an IT systems engineer". devvm is meant as that path.

### The barrier

- **Keys and logins stay on the workstation.** ssh can lend a remote machine the
  workstation's loaded keys (agent forwarding), its graphical display (X11) or run a
  local command on connecting. devvm switches all three off on every connection it
  makes, which also overrides a "yes" for lending the keys in the user's own ssh
  configuration. What would switch one on all the same is refused, and nothing is
  connected: the options `-X` and `-Y` (the display), a local command, a `ForwardAgent`
  line of the ssh configuration that names an agent socket, and `devvm ssh -A` (lend the
  keys). Only `-A` can be allowed, in the site settings (`~/.config/devvm/site.env`,
  which `devvm setup` writes), and never into an agent machine.
- **The machine gets the checkout and little else.** An ordinary machine shares the
  checkout and the folders the settings name, and nothing else of the home folder. For
  a linked git worktree it also shares the main repository's git directory, which the
  worktree needs. `setup-dev` copies the git name and email into the machine; they are
  not shared. Before it makes anything, `create` prints each shared folder and whether
  the machine may write to it.
- **Root in a virtual machine is not root on the workstation's files, where the
  workstation's `virtiofsd` (the helper program that serves shared folders) is version
  1.13 or later; Ubuntu 22.04 and 24.04 have an older one.** With the default backend (a
  virtual machine; "backend" is devvm's word for what makes the machine), devvm runs
  that helper as the user, so that an administrator inside the machine cannot leave
  files owned by the workstation's administrator in a shared folder. With an older
  helper that is possible, and `create`, `start` and `reset` warn when the machine has a
  writable shared folder. Details: [Shared folders](docs/shared-folders.md), the
  paragraph "Shared folders are served as you".
- **A container shares a folder writable only where that is safe.** Where the
  administrator inside a container would be the administrator of the workstation (the
  usual Docker installation), `create` refuses a writable shared folder, the checkout
  included, and makes nothing; it names Podman and the unshared way.

What the barrier leaves open is in
[What it does not do or protect](#what-it-does-not-do-or-protect).

## What using it looks like

In a checkout of `myproject`, on the branch `main`:

```
devvm create        # shows the size, takes Enter, makes the machine myproject-main
devvm setup-dev     # git name and email, Claude Code
devvm ssh           # log in; the shell starts in /workspaces/myproject
```

What `create` prints for a virtual machine, as a sketch put together from devvm's
messages, with the lines in between left out and the path as an example:

```
Size of myproject-main:
  cores: 8 (default)
  memory: 16384 MB (default)
  disk: 80 GB (default)
Enter keeps a value; type a number to change it.
...
  shares /home/me/src/myproject at /workspaces/myproject, writable
...
myproject-main is ready, with snapshot "clean" to return to. Next, depending on the use:
```

A snapshot is a recorded state of a virtual machine, disk and running programs, to which
it can be returned.

Later, from the same checkout:

```
devvm ls            # every machine on this workstation; * marks this checkout's
devvm status        # state, size, shared folders and snapshots of this one
devvm stop          # shut it down
devvm start         # boot it again and wait until it can be logged in to
devvm cp :report.md ./report.md   # copy ~/report.md out of the machine
devvm reset         # virtual machine: back to "clean"; asks first if it finds unpushed work
devvm destroy       # remove the machine with its disk and snapshots; asks first
```

`devvm ls`, as [Machines in containers](docs/containers.md) shows it:

```
  VM                           BACKEND  STATE      IP                 USED  SNAPSHOTS
* myproject-main               podman   running    127.0.0.1:40613       -  -
  myproject-other              libvirt  shut off   -                  4.1G  clean
```

The same commands serve a virtual machine and a container; each finds out which of the
two the machine is. `save` (store the running state on disk and free memory and cores),
`snapshot` and `reset` exist for virtual machines only.

A machine lives until it is destroyed, for an afternoon or for months. Only its default
name follows the branch: `devvm use NAME` keeps one machine for a checkout across
branches, and `devvm -n NAME ...` addresses any machine by name.
[Usage](docs/usage.md) has every command in detail.

## Getting it running

### Prerequisites

A Linux workstation with an x86-64 processor (the systems devvm downloads are built for
it), git, and the right to use `sudo` for the installation steps. devvm has install
lines and checks for Debian 13, Ubuntu 22.04, 24.04 and 26.04, and Rocky 9 and 10; its
tests with real machines run on Ubuntu 26.04.
The default virtual machine is given 16 GB of memory and an 80 GB disk, both changeable
at `create`'s question; for the folder that holds the disks, `devvm setup` names about
100 GB per virtual machine. What memory the workstation itself needs is not documented.
The packages do not have to be known beforehand: `devvm setup` prints the line that
installs them. The full list, and what differs per distribution:
[Prerequisites](docs/prerequisites.md).

### Installation

```
git clone https://github.com/modama-rdm/devvm ~/.local/share/devvm
~/.local/share/devvm/install.sh
```

`install.sh` links the `devvm` command into `~/.local/bin`, needs no `sudo`, and ends
with `Next: devvm setup`. When that folder is not on the `PATH`, it says so and prints
the line to add, for example to `~/.profile`: `PATH="/home/you/.local/bin:$PATH"`, with
your home folder; log in again afterwards. More:
[Installation](docs/prerequisites.md#installation).

### First steps

**1. `devvm setup`**, once per workstation. Until everything is in place it stops,
says `Nothing was written.` and names the command to run; then you run it again:

- The packages for virtual machines are missing, and neither Podman nor Docker is
  installed: it prints one `sudo` line that installs them and one that adds you to the
  group `libvirt` (which lets you manage virtual machines without `sudo`). Log in again
  afterwards. Where Podman or Docker is installed, `setup` does not stop for these
  packages: it ends with `devvm create --backend podman` (or `docker`), which makes a
  container ([Machines in containers](docs/containers.md)). Podman is the one that
  needs no administrator rights; with the usual Docker installation `create` refuses
  the default, a writable shared checkout ([the barrier](#the-barrier)). For a virtual
  machine all the same, `devvm create --backend libvirt` names what is missing. When unsure, take that one:
  it is devvm's default and the stronger separation.
- It asks for a folder for the machines' disks and proposes one; Enter takes it. If you
  cannot create that folder, it prints a `sudo install -d ...` line that does.
- It asks which public ssh key may log in to the machines and proposes one it found. If
  there is none, it names `ssh-keygen -t ed25519`, which makes one. The key is what
  devvm logs in to the machines with; if you give it a passphrase, ssh asks for it at
  login unless the key is loaded (`ssh-add`).
- It asks `Make VMs agent machines by default? [Y/n]`. **Answer `n`** for the first
  steps described here. An agent machine is a stricter kind, made from a Git remote (a
  repository's address, such as one on GitHub) and not from a checkout (see
  [below](#which-kind-of-machine-when)). On a first run Enter means yes, and
  `devvm create` in a checkout then stops, makes nothing and names
  `devvm create --no-agent`, which makes an ordinary machine all the same.

It ends with `Next: in a git checkout of your project, run: devvm create`.

**2. `devvm create`**, in the checkout of your project. It shows the size, takes Enter
for each value and for the whole, downloads the system, makes the machine, waits until
it is set up and prints the next steps.

**3. `devvm setup-dev`** copies your git name and email into the machine and installs
Claude Code. By default it installs more: the kaizen plugin, Matt Pocock's skills,
OpenSpec with Node.js, and tools for terminal screenshots. The default is fine for a
first machine;
`devvm setup-dev --parts git,claude` installs only the two named. For a virtual machine
it ends with `Next: devvm ssh, then: claude. Optionally, to keep Claude Code across
resets:` and the `snapshot` line named below. More:
[Development with Claude Code](docs/claude-code.md).

**4. `devvm ssh`**, then `claude`. Log in to Claude Code at its first start, as on the
workstation; the login is stored in the machine.

`devvm reset` returns to "clean", which `create` took before step 3, and so removes
Claude Code, its login and the git name and email. For a virtual machine,
`devvm snapshot dev` after step 4 records the state that has them, and
`devvm reset dev` returns to it.

### Updating

`devvm update` pulls the latest version into the clone, and `devvm version` shows the
installed one. Coming from the copy of devvm that lived in the data management system
repository: [Upgrading](docs/configuration.md#upgrading-from-the-version-in-the-data-management-system-repository).

## Which kind of machine when

- **A virtual machine (the default) or a container.** A virtual machine has an operating
  system kernel of its own, full administrator rights inside, Docker and Docker Compose
  inside for projects that run services, and the clean state to go back to. A container
  (`devvm create --backend podman` or `--backend docker`) needs no virtual machine
  software; with Podman it needs neither administrator rights nor a special group, given
  entries for the user in `/etc/subuid` and `/etc/subgid`
  ([Prerequisites](docs/prerequisites.md)); and `--gpu` gives it the workstation's
  NVIDIA GPUs without taking them from other users (this needs the NVIDIA Container
  Toolkit). The author names a container as the choice "if I want to go easy on RAM";
  devvm sets the same memory limit for both. A container is the weaker
  separation, has no snapshots and no Docker inside. `--gpu` for virtual machines is not
  built: `create` refuses it and names the container way.
  [Machines in containers](docs/containers.md).
- **The checkout shared (the default) or not.** With `DEVVM_SHARE_WORKSPACE=0` the
  machine has no folder of the workstation, unless the settings name one. `devvm push`
  brings commits in, and `devvm fetch` brings the machine's branches back under the
  machine's name, where they can be looked at before they are merged.
  [Without a shared checkout: push and fetch](docs/usage.md#without-a-shared-checkout-push-and-fetch).
- **An agent machine, made from a remote.** `devvm -n NAME create --agent --from REMOTE`
  makes a machine without a checkout on the workstation: it clones the repository
  itself, shares no folder, and gets no forwarded keys, no git identity and no shared
  Claude token. It is for an agent that works under an account of its own, not under its
  user's name; `setup-dev` then runs the site's enrolment in it, the set-up for that
  account that the site settings name. The remote's `.devvm/` folder runs on the
  workstation: while its content is not yet trusted, or has changed since, devvm lists
  its files (or the difference) with the command that prints them, and asks whether to
  trust it, before anything is made. Without `--agent` (with `--no-agent` where agent
  machines are the default), `create --from` makes an ordinary machine from the remote.
  [A VM from a remote](docs/remote-and-agent-machines.md#a-vm-from-a-remote),
  [Agent machines](docs/remote-and-agent-machines.md#agent-machines).
- **Another system than Debian 13.** `devvm create --image ubuntu:24.04`; `devvm images`
  lists `debian:13`, `ubuntu:22.04`, `ubuntu:24.04`, `ubuntu:26.04`, `rocky:9` and
  `rocky:10`. For a virtual machine each name is a dated build with its checksum; for a
  container it is the distribution's image, taken by its tag; devvm builds the machine's
  image on it once, and that image does not get the distribution's later updates by
  itself.
  [The guest's image](docs/configuration.md#the-guests-image).
- **A project's own settings.** A project can carry the settings, set-up script and
  extra commands of its machines in a folder `.devvm/`; `devvm init` writes a first
  file. None is needed for a first machine. Because that folder is code that devvm runs,
  devvm is for repositories whose `.devvm/` folder is trusted.
  [Project configuration](docs/configuration.md#project-configuration).
- **Test runs.** `devvm test` runs the project's test command in the machine and exits
  with its status: for a virtual machine after a reset to "clean", for a container with
  `--no-reset`. [Test runs](docs/usage.md#test-runs).
- **Size limits.** A user can cap the size of their machines in their site settings; a
  project's settings cannot raise the caps. [Configuration](docs/configuration.md).

## What it does not do or protect

- **The network.** The machine reaches the network, the internet included. devvm does
  not limit it.
- **A shared checkout is writable from the machine**, its git directory included. A
  program in the machine can change files there, and with them what the workstation
  runs later: `.devvm/config.env` and `.devvm/commands.sh`, which devvm loads on the
  workstation at every command, and git hooks and git settings, which run at the next
  git command in that checkout. The
  unshared way (`DEVVM_SHARE_WORKSPACE=0`, above) avoids this.
- **A container shares the workstation's kernel**, and with the usual Docker
  installation Docker's service runs as administrator. A virtual machine is the stronger
  separation.
- **The Claude login lives in the machine**, within the agent's reach. The agent needs
  it to work.
- **No editor integration.** The way in is ssh.
- **Other workstations.** devvm runs on Linux, and the systems it downloads are built
  for x86-64 processors only.
- **Left behind.** `devvm destroy` keeps the downloaded system (`devvm prune` removes
  unused ones, but for those downloaded or used in the last 7 days) and the identity key
  of an ordinary machine, so that a machine made again
  under the same name is recognised.

## Where the rest is

devvm's messages and `devvm --help` name sections by the titles below.

| Document | Sections |
|---|---|
| [docs/prerequisites.md](docs/prerequisites.md) | "Prerequisites", "Installation" |
| [docs/configuration.md](docs/configuration.md) | "Configuration", "The guest's image", "Project configuration", "Upgrading from the version in the data management system repository" |
| [docs/usage.md](docs/usage.md) | "Usage", "VM names: one per branch or worktree by default", "Long-lived VMs", "Without a shared checkout: push and fetch", "Copying files", "Test runs" |
| [docs/shared-folders.md](docs/shared-folders.md) | "Shared folders", with the paragraph that starts "Shared folders are served as you" (bold text, not a heading) |
| [docs/containers.md](docs/containers.md) | "Machines in containers" |
| [docs/remote-and-agent-machines.md](docs/remote-and-agent-machines.md) | "A VM from a remote", "Agent machines" |
| [docs/claude-code.md](docs/claude-code.md) | "Development with Claude Code" |
| [docs/developing.md](docs/developing.md) | "Developing devvm" |

`devvm --help` lists every command with its options, also outside a repository.

## Help, development, licence

- **Questions and problems:** the issue tracker at
  [github.com/modama-rdm/devvm](https://github.com/modama-rdm/devvm/issues).
- **Development and tests:** devvm is one bash script with its tests in `tests/`;
  `tests/run.sh` runs the checks that need no machine.
  [Developing devvm](docs/developing.md).
- **Licence:** MIT, see [LICENSE](LICENSE).
