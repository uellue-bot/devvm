# devvm

devvm is one command that makes and manages a separate machine for working on a git
repository: by default a virtual machine (run by libvirt), or a container run by Podman or
Docker. It lets a coding agent, or one's own tests and services, work freely in that
machine, with what could do more damage than its user is willing to absorb kept out of
reach, and without becoming an expert in virtual machines or containers first.

It is for people who let a coding agent work directly on their Linux workstation, have
become uneasy about it, and know git, a shell and ssh.

There the agent runs as its user, with that user's ssh keys, tokens and files in reach, so
its steps have to be watched. A machine made by hand means deciding which system runs in it
and working out the login, how the repository gets in and what the machine may reach. devvm
has made these decisions:

- By default the machine runs a pinned Debian 13; `devvm ssh` logs in, in the repository's
  folder.
- By default the checkout (the repository's working folder) is shared into the machine, and
  no other folder of the workstation.
- By default no connection hands the machine the workstation's ssh keys, so that a session
  that is tricked cannot act with them.
- A machine is named after the project and the branch; commands act on the current
  checkout's machine, and `devvm ls` marks it among all.

```
devvm create      # in a checkout: make the machine, share the checkout, wait until ready
devvm ssh         # log in, in the checkout
```

The first steps start at [A first machine](#a-first-machine).

## What it takes off you

The questions a first machine for an agent poses, what each takes with the general tools
(libvirt by hand or through its graphical manager, a development container, a container by
hand), and what devvm does instead:

- **Which system runs in it, and how big is it?** By hand: choose an image, verify the
  download, and choose cores, memory and disk, with no default offered. devvm takes
  `debian:13`, for a VM a dated build checked against its sha256, and shows the size (8
  cores, 16 GB memory, 80 GB disk by default) with where each value comes from.
- **How do I log in?** By hand: set up a user and a key in the machine, then find its
  address. `devvm ssh` logs in, checking a host key devvm made before the first connection.
- **How does my repository get in?** By hand: a shared folder needs settings on both sides,
  and files can show another owner inside than outside. devvm shares the checkout, also that
  of a linked worktree, and gives the machine's user the ids of the workstation's.
- **What of mine can it reach?** By hand this is left to the user's own ssh configuration.
  With devvm, forwarding of the ssh agent, X11 and local commands is off by default, also
  against that configuration. What is shared stays in reach (see below).
- **Which one is mine, and how do I remove it?** The general tools list machines by id or
  for every user of the host, and remove whichever is named without a question. devvm's
  commands act on the current checkout's machine unless `-n NAME` names another, and
  `devvm destroy` asks first.
- **How do I get back to a clean state?** By hand: plan a snapshot, whose revert can fail.
  For a VM, `devvm create` takes the snapshot "clean" (on an Ubuntu 24.04 host it names the
  commands that take it instead), and `devvm reset` returns to it after listing unpushed
  work in the VM and asking. Containers have no reset.

This comparison was made on paper, from the tools' own documentation; nothing was timed.
Each way by hand needed reading outside the tool's documentation. With devvm, what remains
to look up is in its output, its help and this file: the stops a first user meets (missing
packages, a missing group, the folder for the disks) each print the command that fixes
them. Not every error does; some pass on libvirt's message.

devvm exists because its author found that the general tools ask their user to know first
what to want from them for this purpose, and that an agent has to be surrounded by barriers
before it can be left to work unwatched. It began as a script for a VM that works, with the
repository, its dependencies, Claude Code and the commands for the VM's life.

## A first machine

### Prerequisites

A Linux host on x86-64. For the default, a VM:

- Debian, Ubuntu:
  `sudo apt install qemu-system-x86 qemu-utils libvirt-daemon-system virtinst virtiofsd acl`
  (Ubuntu 22.04: without `virtiofsd`)
- Rocky: `sudo dnf install qemu-kvm qemu-img libvirt virt-install virtiofsd acl`, then
  `sudo systemctl start virtqemud.socket virtnetworkd.socket virtstoraged.socket`
- then `sudo usermod -aG libvirt $USER`, and log in again.

For a container instead, Podman or Docker is enough
([Machines in containers](#machines-in-containers)). devvm has install lines for hosts of
Debian 13, Ubuntu 22.04 to 26.04 and Rocky 9 and 10; its tests with real machines run in CI
on an Ubuntu 26.04 host. More: [docs/prerequisites.md](docs/prerequisites.md).

### Install and set up

```
git clone https://github.com/modama-rdm/devvm ~/.local/share/devvm
~/.local/share/devvm/install.sh
devvm setup
```

`install.sh` needs no root: it links the `devvm` command into `~/.local/bin` and says so if
that folder is not on your `PATH`. `devvm setup` asks a few questions once and writes the
answers to `~/.config/devvm/site.env`; no file has to be written by hand. Where the packages
are missing, it stops, prints the lines above and writes nothing. Two questions need a word:

- **The pool**, the folder for images, disks and host keys. On a host with libvirt, setup
  proposes `/var/lib/libvirt/images/devvm`, which a user usually cannot create. It then
  stops and prints the `sudo install -d ...` line that creates it; run that line, then
  `devvm setup` again.
- **"Make VMs agent machines by default?"** On the first run, Enter means yes. An
  [agent machine](#agent-machines) shares nothing with the workstation and is made from a
  Git remote. For a machine that shares your checkout, answer `n`; after a yes,
  `devvm create` in a checkout makes nothing and names `devvm create --no-agent`.

### Create, log in, set up Claude Code

```
cd ~/src/myproject
devvm create
```

`create` shows the size and asks (Enter keeps each value), lists the folders it shares,
downloads the image, makes the machine and waits until it is provisioned; a failure there
fails `create`. Its last lines name what comes next (from the code's messages, shortened):

```
myproject-main is ready, with snapshot "clean" to return to. Next, depending on the use:
  Interactive development:
    devvm setup-dev          git identity from the host, install Claude Code
    devvm ssh                log in, then: claude
```

`devvm setup-dev` installs more than Claude Code unless told otherwise: also the kaizen
plugin, Matt Pocock's skills, OpenSpec with Node.js, and tools for terminal screenshots.
`devvm setup-dev --parts git,claude` installs only the git identity and Claude Code. You log
in to Claude at its first start in the machine.

```
devvm ls         # every machine on this host; * marks this checkout's
devvm stop       # shut the machine down
devvm start      # boot it again
devvm reset      # VM only: back to the snapshot "clean"
devvm destroy    # remove the machine, its disk and snapshots; asks first
```

`reset` reverts the VM's disk, not the shared folders: they are the workstation's files.
`destroy` keeps the base image (`devvm prune` deletes unused ones) and the machine's host
key in the pool, so that a machine made again under that name keeps its identity; no command
removes that key.

## What the machine can reach, and what it cannot

- **Keys.** By default no ssh agent, X11 or local command is forwarded. devvm resolves each
  connection against the user's ssh configuration first and refuses one that would forward.
  `devvm ssh -A` is refused unless `DEVVM_SSH_FORWARD_AGENT=1` stands in `site.env`.
- **Credentials.** An ordinary machine gets the git name and email. It gets a Claude Code
  token only if `site.env` names a token file (`DEVVM_CLAUDE_TOKEN_FILE`); anything running
  in the machine can then use it, as it can use a login made in the machine.
- **Files.** The machine gets the checkout (for a linked worktree also the main repository's
  git directory), the folders that `DEVVM_MOUNTS` names, and nothing else of the home
  folder.
- **The shared checkout is writable.** An `rm -rf` in the machine acts on the workstation's
  checkout. Git hooks, git settings and the files in `.devvm/` that are changed in the
  machine run on the workstation at the next `git` or `devvm` command there. Where that
  matters, make the machine [without a shared checkout](#sharing-the-checkout-or-not).
- **The network.** The machine reaches the network; devvm does not limit it, and is no
  sandbox for an agent's network traffic.
- **A project's `.devvm/` folder is code** that devvm runs on the workstation: it is for
  trusted repositories only.

devvm is no editor integration (the way in is ssh), and not for hosts other than Linux on
x86-64.

## Which machine when

| | VM (libvirt, the default) | Container (`--backend podman` or `docker`) |
|---|---|---|
| Kernel | its own | the host's: the weaker separation |
| Inside | `sudo` without a password, Docker and Docker Compose | `sudo`; no Docker inside |
| A clean state | snapshots, `reset`, `save` | none; these commands are refused |
| GPU | not built | `--gpu`: the host's NVIDIA GPUs, which other users keep using |
| The host needs | libvirt's packages, the group `libvirt` | Podman or Docker |

A container fits where memory is short (a use, not a measurement: devvm sets the same
memory limit for both), a GPU is to be shared, or libvirt cannot be installed. The commands
after `create` find the backend from the machine.

### Sharing the checkout, or not

A machine made with `DEVVM_SHARE_WORKSPACE=0 devvm create` has no folder of the workstation
unless `DEVVM_MOUNTS` names one. `devvm push` sends the branch into it, and `devvm fetch`
brings its branches into the workstation's repository under the machine's name, where they
can be read before they are merged ([docs/usage.md](docs/usage.md)).

### The guest's image

`devvm images` lists the short names: `debian:13`, `ubuntu:22.04`, `ubuntu:24.04`,
`ubuntu:26.04`, `rocky:9`, `rocky:10`; `devvm create --image rocky:9` takes one. For a VM
each is a dated build checked against its sha256; for a container, the distribution's image
by its tag, which its publisher updates
([docs/configuration.md](docs/configuration.md#the-guests-image)).

## A VM from a remote

`devvm -n NAME create --from REMOTE` makes a machine from a Git remote, without a checkout
on the workstation: the machine clones the repository itself. Before anything is made, devvm
shows the remote's `.devvm/` folder, which runs on the workstation, and asks once whether it
is trusted ([docs/remote-and-agent-machines.md](docs/remote-and-agent-machines.md)).

## Agent machines

`devvm -n NAME create --agent --from REMOTE` makes a machine for an agent that works under
an account of its own. It holds nothing of its user: no shared folder, no forwarded ssh
agent, no git identity, no shared Claude token. `devvm setup-dev` runs the site's enrolment
in it, which gives the agent what it works with
([docs/remote-and-agent-machines.md](docs/remote-and-agent-machines.md#agent-machines)).

## Machines in containers

`devvm create --backend podman` (or `docker`) makes the machine a container. Podman runs it
as the user, without root rights or a special group. Docker needs the group `docker`, which
is as good as root on the host; with the usual Docker install, root of the container is root
of the host, so `create` refuses a writable shared folder there: the unshared way and
read-only folders remain. `--gpu` needs the NVIDIA Container Toolkit. More:
[docs/containers.md](docs/containers.md).

## Shared folders

By default the checkout is shared read-write at `/workspaces/<folder>`: commits made in the
machine are commits in the workstation's repository. `DEVVM_MOUNTS` adds folders, read-only
if wished, and volumes on the machine's disk; mounts are fixed when the machine is made.

**Shared folders are served as you.** For a VM on libvirt's system connection, with
virtiofsd 1.13 or later and devvm not run as root, devvm serves each shared folder as the
user: root in the VM cannot leave root-owned or setuid-root files or device nodes on the
workstation. Elsewhere `create`, `start` and `reset` warn about writable shared folders.
Everything else: [docs/shared-folders.md](docs/shared-folders.md).

## Development with Claude Code

`devvm setup-dev` prepares an ordinary machine for work with Claude Code, as shown in
[A first machine](#create-log-in-set-up-claude-code). The parts, the token file and
forwarding in detail: [docs/claude-code.md](docs/claude-code.md).

## The commands

`devvm` without arguments, or `devvm --help`, prints every command with its options:

```
setup, init                  the site's settings; a starting .devvm/config.env
create, wait                 make a machine; wait until it is provisioned
ls, status, ip, use          list, inspect, print the address; keep one across branches
ssh, cp                      log in or run a command; copy files in or out
start, stop, save            boot, shut down; (VM) save the state to disk
snapshot, reset              (VM) named states, and back to one
test                         run the project's tests, for a VM from the snapshot "clean"
push, fetch                  commits into and out of a machine without a shared checkout
setup-dev, add-work          Claude Code and tools; (agent machine) one more repository
destroy, prune, images       remove a machine; delete unused images; list the guests
update, version, --version   devvm itself
```

A machine lives as long as wished. `devvm cp` copies out of a machine without trusting it:
ownership, setuid bits and links leading out do not arrive, and it stops at a link in the
destination. Each command in detail: [docs/usage.md](docs/usage.md).

## A project's own settings

A project can carry a `.devvm/` folder: `config.env` for settings (`devvm init` writes a
starting one), `provision.sh`, which runs once in a new machine, and `commands.sh` for
commands of its own. `DEVVM_TEST_COMMAND` in `config.env` is what `devvm test` runs.
`DEVVM_MAX_VCPUS`, `DEVVM_MAX_RAM_MB` and `DEVVM_MAX_DISK_GB` in `site.env` cap the size of
a user's machines; a project cannot raise them
([docs/configuration.md](docs/configuration.md)).

## Where the rest is

- [docs/prerequisites.md](docs/prerequisites.md): the packages per host, and installing
- [docs/configuration.md](docs/configuration.md): settings, the guest's image, `.devvm/`
- [docs/usage.md](docs/usage.md): commands, names, push and fetch, copying, test runs
- [docs/shared-folders.md](docs/shared-folders.md),
  [docs/containers.md](docs/containers.md),
  [docs/remote-and-agent-machines.md](docs/remote-and-agent-machines.md),
  [docs/claude-code.md](docs/claude-code.md), [docs/developing.md](docs/developing.md)
- [design/requirements.md](design/requirements.md) and [design/spec.md](design/spec.md):
  why devvm is built as it is

## Updating

`devvm update` pulls the latest version into the clone; a clone checked out at a tag stays
at it. `devvm --version` prints the commit devvm runs from, its date and whether it is a
release.

## Help, and how devvm is developed

Questions and bugs go to the tracker: https://github.com/modama-rdm/devvm/issues.

## Developing devvm

`tests/run.sh` runs the private-data check, the lint and the unit tests, without a VM;
`tests/run.sh e2e` makes real machines. CI runs both on pull requests. Most commits in the
history carry the co-author line of a coding agent. More:
[docs/developing.md](docs/developing.md).

## Licence

MIT, see [LICENSE](LICENSE).
