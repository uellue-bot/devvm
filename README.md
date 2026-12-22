# devvm

devvm is a command-line tool that gives each git checkout its own Linux machine: by
default a virtual machine (VM), a computer in software with its own Linux, or a
container, a lighter enclosure made with Podman or Docker. The machine holds the
checkout and, on request, Claude Code; a VM also gets its own Docker. The work and a
coding agent can act freely inside while the workstation's other files and the user's
keys stay out of reach.

It is for people who work with a coding agent on a Linux workstation, are uneasy about
what it can reach there, and do not want to become experts in virtualisation or
containers first.

Without devvm, the agent usually runs on the workstation as its user: every file, key
and login of that user is within its reach, and what holds it back are the agent tool's
permission prompts and its instructions. The other way is to build an isolated
environment by hand: choose a tool, write its configuration, and work out how to log in,
move files in and out, and tell one's own machine from the others.

devvm takes both off its user:

- **The barrier is the machine, not a rule.** By default devvm shares only the checkout;
  the workstation's other files are out of the agent's reach, and devvm's logins switch
  off the SSH feature that would let the machine use the user's keys (agent forwarding).
  Inside, the agent may use `sudo` and install what it needs, unwatched.
- **One set of commands for the machine's life.** `devvm create` makes the machine,
  named after the repository and branch; `devvm ssh` logs in; `devvm destroy` removes it.
- **No configuration to write.** `devvm setup` asks a few questions once; `create` shows
  the machine's size and what it shares before making anything.

The first steps follow. The comparison with doing it by hand:
[What it settles](#what-it-settles). Limits:
[What it does not protect](#what-it-does-not-protect).

## A first machine

These steps lead from nothing to a shell in a virtual machine with your checkout and
Claude Code. They need a Linux workstation with an x86_64 processor, `sudo` to install
packages, and an SSH key, the pair of files with which `ssh` logs in to another machine.
This lists the public files of your keys; step 3 offers one of them and takes another by its path:

```
ls ~/.ssh/id_*.pub
```

If it names no file, `ssh-keygen -t ed25519` makes a key; where one of that kind
exists, it asks before replacing it. VMs also need KVM, the part of Linux that lets it run
virtual machines; where it is usable, this file exists:

```
ls /dev/kvm
```

**1. Install the prerequisites.** On Debian 13 and Ubuntu:

```
sudo apt install qemu-system-x86 qemu-utils libvirt-daemon-system virtinst virtiofsd acl
sudo usermod -aG libvirt $USER
```

The first line installs the programs that run VMs, among them libvirt, the service that
manages VMs and that devvm drives; the second adds you to the group that may use
libvirt without `sudo`. Ubuntu 22.04 has no package `virtiofsd` (the program that serves
shared folders to a VM), so the line goes without it there. The steps are the
same on 22.04, but devvm's tests have not run VMs on a 22.04 workstation, so what
happens there is not known from them. Rocky, and what to know on each Ubuntu release, is
in [Prerequisites](docs/reference.md#prerequisites).

Where `/dev/kvm` does not exist, or you cannot join the group `libvirt`, a container
machine is the alternative: with the container tool Podman run as your own user
("rootless"), it needs neither (see [Which machine when](#which-machine-when)).

**2. Install devvm.** It runs from a git clone; `install.sh` links the `devvm` command
into `~/.local/bin` and needs no root:

```
git clone https://github.com/modama-rdm/devvm ~/.local/share/devvm
~/.local/share/devvm/install.sh
```

Now log out and in again, once for both steps: the group takes effect at a login, and on
Debian and Ubuntu a login puts `~/.local/bin` on your `PATH` when the folder exists
(`install.sh` says when it is not on the `PATH`, and what to add elsewhere). Afterwards
both of these answer:

```
groups          # the list includes libvirt
devvm version
```

**3. Answer the setup's questions, once.**

```
devvm setup
```

It asks for:

- the folder for images and disks (about 100 GB per VM). Enter takes the offered one.
  If devvm cannot create it, setup stops, writes nothing and prints the one `sudo` line
  that creates the folder; run that line, then `devvm setup` again.
- the public key that may log in to the machines: the `.pub` file of your SSH key.
  Enter takes the one it found.
- whether machines are agent machines by default. Type `n` for these steps: on a first
  run the question ends in `[Y/n]`, and Enter alone means yes.

An agent machine is a different kind, for an agent that works under an account of its
own, such as a bot's GitHub account; it does not use your checkout (see
[Which machine when](#which-machine-when)). If you answered yes, setup goes on to ask
for the login of that account (Enter: none), and step 4 then needs
`devvm create --no-agent`, which makes the ordinary machine of these steps.

Setup ends with the line `Next: in a git checkout of your project, run: devvm create`,
or names what is still missing first.

**4. Create the machine,** in the checkout of your project:

```
cd ~/src/myproject
devvm create
```

Run the commands of the following steps in this checkout too: devvm acts on the machine
of the checkout it is run in.

`create` shows the machine's size (8 cores, 16 GB of memory and an 80 GB disk by
default; Enter keeps a value, a number changes it) and the folders it will share, and
asks before it makes anything. Then it downloads Debian 13, boots the VM, waits until it
is set up and saves that state as the snapshot "clean": a snapshot is a stored state of
the VM, to which step 7 can revert it. Later machines reuse the
downloaded image. Its output includes these lines (a sketch from devvm's messages, for a
checkout `myproject` on branch `main`; hints for running a project's tests follow them
and are left out here):

```
  shares /home/you/src/myproject at /workspaces/myproject, writable
...
myproject-main is ready, with snapshot "clean" to return to. Next, depending on the use:
  Interactive development:
    devvm setup-dev          git identity from the host, install Claude Code
    devvm snapshot dev       optional: a baseline that keeps Claude Code (devvm reset dev)
    devvm ssh                log in, then: claude
...
```

"Host" in devvm's messages is the workstation.

On an Ubuntu 24.04 workstation, a snapshot cannot be taken while a VM with a shared
folder runs. The machine is ready and works there, and `create` says that it has no
"clean". To take it, run `devvm stop`, which shuts the VM down, then
`devvm snapshot clean`, then `devvm start`, which boots it again.

**5. Put your git identity and Claude Code in.**

```
devvm setup-dev
devvm snapshot dev
```

`setup-dev` copies your git name and email and installs Claude Code. By default it also
installs further tools for work with Claude Code: the kaizen plugin, Matt Pocock's
skills, OpenSpec and tools for terminal screenshots. These steps need none of them;
`devvm setup-dev --parts git,claude` installs only the first two, and `setup-dev` prints
what it installs before it starts. The snapshot "dev" keeps this state, so that a reset
does not remove Claude Code (on Ubuntu 24.04, take it as in step 4: stop, snapshot,
start).

**6. Log in and work.**

```
devvm ssh
claude
```

`devvm ssh` starts in the checkout, at `/workspaces/myproject`. Claude Code asks for a
login on its first start; that login is stored in the VM only. The VM user has `sudo`
without a password and may use Docker. Commits made in the VM are in your checkout on
the workstation at once; push them upstream from the workstation, since the VM holds no
credentials for that. The checkout is writable in the VM with its `.git` folder, so a
git hook written there runs on the workstation at your next commit: see
[What it does not protect](#what-it-does-not-protect).

**7. Go back to a known state.**

```
devvm reset dev
```

`reset` reverts the VM to the snapshot (`devvm reset` alone goes back to "clean",
without Claude Code). Before that it looks into the git repositories in the VM user's
home folder, those cloned inside the VM, for changed files, commits on no remote and
stashes; where it finds any, it lists them and asks. The shared checkout is neither
looked at nor reverted: its files are the workstation's.

**8. Remove the machine** when it is no longer needed:

```
devvm destroy
```

It asks first, then removes the VM, its disk and its snapshots. The downloaded Debian
image stays for the next machine. `devvm prune` keeps the image of the default Linux
(Debian 13, unless the setting `DEVVM_IMAGE` names another) and removes other downloaded
images once nothing has used them for 7 days.

## Everyday commands

devvm acts on the git repository of the current directory, the project, and on the
machine of its checkout; `-n NAME` names another machine. `devvm help` prints every
command with its options, also outside a repository.

| Command | What it does |
|---|---|
| `devvm ls` | list the machines devvm sees on the host, with backend (the tool that runs the machine), state, address, disk use and snapshots; `*` marks this checkout's |
| `devvm create` | make and start the machine of this checkout, wait until it is ready |
| `devvm ssh [CMD]` | log in, or run `CMD`, in the checkout |
| `devvm cp :SRC DEST`, `devvm cp SRC :DEST` | copy a file or folder out of or into the machine |
| `devvm status` | state, address, size, shared folders, snapshots |
| `devvm stop`, `devvm start` | shut the machine down; boot it and wait until it answers |
| `devvm save` | VMs: write the running state to disk and stop, which frees memory and CPUs and survives a reboot of the host; `start` restores it |
| `devvm snapshot [NAME]` | VMs: take a snapshot (default "clean"); `-u` updates, `-l` lists, `-d` deletes |
| `devvm reset [NAME]` | VMs: revert to a snapshot; where it finds unpushed work, it lists it and asks first |
| `devvm test [ARGS]` | run the project's tests in the machine and exit with their status |
| `devvm destroy` | remove the machine, its disk and snapshots |
| `devvm prune` | remove downloaded images that nothing has used for 7 days, except the one `DEVVM_IMAGE` names, and devvm's container images that no container uses |
| `devvm setup-dev` | git identity, Claude Code and tools for the machine |

Further, each with its section in the reference, [docs/reference.md](docs/reference.md):

- **One machine per branch, or one for long.** In a linked worktree, `devvm create`
  makes a machine of its own for that branch. `devvm use NAME` keeps one machine for a
  checkout across branches. A machine lives until it is destroyed.
  [VM names](docs/reference.md#vm-names-one-per-branch-or-worktree-by-default),
  [Long-lived VMs](docs/reference.md#long-lived-vms)
- **Running a project's tests.** With `DEVVM_TEST_COMMAND` set in the project,
  `devvm test` resets the VM to "clean" and runs the tests there; `--no-reset` skips the
  reset, and is the only form for container machines and for machines made from a
  remote. [Test runs](docs/reference.md#test-runs)
- **More folders.** `DEVVM_MOUNTS` shares further host folders, read-only or writable,
  and adds volumes that live in the machine.
  [Shared folders](docs/reference.md#shared-folders)
- **A project's own setup.** A `.devvm/` folder in the repository carries the project's
  settings, a script that sets up a new machine once, and commands of its own, so that
  colleagues get the same machine; `devvm init` writes a starting file. These files run
  unasked, like a Makefile: use devvm in repositories that are trusted.
  [Project configuration](docs/reference.md#project-configuration)
- **Settings and limits.** Settings are variables named `DEVVM_*`, read from devvm's
  defaults, then the user's `~/.config/devvm/site.env`, then the project's
  `.devvm/config.env`, then the environment. `DEVVM_MAX_VCPUS`, `DEVVM_MAX_RAM_MB` and
  `DEVVM_MAX_DISK_GB` in `site.env` cap the size of a machine, and a project cannot
  raise them. [Configuration](docs/reference.md#configuration)
- **Parts of the development setup.** `devvm setup-dev --parts LIST` chooses among
  `git`, `screenshots`, `claude`, `kaizen`, `mattpocock` and `openspec`.
  [Development with Claude Code](docs/reference.md#development-with-claude-code)

## Which machine when

Three tools can run the machine, and devvm calls the choice the backend: libvirt, which
runs VMs with KVM, or one of the container tools Podman and Docker. The backend is
chosen when the machine is made (`devvm create --backend podman`, or `DEVVM_BACKEND` in
the settings) and stays for its life. Most other commands are the same for all three;
snapshots, `reset`, `save` and `test` with its reset are for VMs only. "Host" is the
workstation; "rootless" Podman is Podman run by an ordinary user.

| | VM (libvirt/KVM, the default) | Podman container | Docker container |
|---|---|---|---|
| Offers | a whole machine: Docker Compose, privileged containers, another kernel, kernel and system settings, full root | a machine on hosts without KVM or the `libvirt` group; the host's GPUs without binding them to one machine | a network of its own per machine; GPUs as with Podman |
| Needs | KVM, libvirt, membership in the group `libvirt` | rootless Podman, with entries for the user in `/etc/subuid` and `/etc/subgid`; no root and no special group | membership in the group `docker`, which is as good as root on the host |
| Separation from the host | a kernel of its own | the host's kernel, shared; the container runs as the user | the host's kernel, shared; Docker's daemon is root on the host |
| Docker inside | yes, with Compose | no | no |
| Snapshots, `reset`, `save` | yes | no: `destroy` and `create` again | no |
| Shared checkout | writable | writable with rootless Podman; refused where Podman runs as root | writable where Docker maps the user ids of its containers (rootless Docker, userns-remap); otherwise `create` stops, makes nothing and names the ways on: `DEVVM_SHARE_WORKSPACE=0` (`push` and `fetch`, below) or Podman |
| The host's NVIDIA GPUs (`create --gpu`) | not yet | yes | yes |

The details, including who reaches a container machine's network ports, are in
[Machines in containers](docs/reference.md#machines-in-containers).

What the machine gets of the workstation is a second choice:

- **The shared checkout** (the default): the checkout is writable in the machine, and
  work there is on the host at once.
- **No shared checkout** (`DEVVM_SHARE_WORKSPACE=0`): the machine gets commits with
  `devvm push`, and `devvm fetch` brings its branches back to the host as `<machine>/*`.
  The host's files are then out of the machine's reach, and commits travel only when
  pushed or fetched. See
  [Without a shared checkout: push and fetch](docs/reference.md#without-a-shared-checkout-push-and-fetch).
- **A machine from a Git remote** (`devvm -n NAME create --from REMOTE`): made without
  a checkout on the workstation; the machine clones the repository itself. devvm shows
  the remote's `.devvm/` definition and asks whether it is trusted before it makes
  anything. See [A VM from a remote](docs/reference.md#a-vm-from-a-remote).
- **An agent machine** (`devvm -n NAME create --agent --from REMOTE`): it shares no
  folder and gets no git identity or key of the user, no forwarded SSH agent and no
  shared Claude token. `setup-dev` runs the site's own enrolment in it instead, which the
  workstation's settings name, and the machine holds only the credentials that the
  enrolment brings. See [Agent machines](docs/reference.md#agent-machines).

The machine's Linux, the guest, is Debian 13 (the default), Ubuntu 22.04, 24.04 or 26.04,
or Rocky 9 or 10, chosen with `create --image ubuntu:24.04` or the setting
`DEVVM_IMAGE`. For VMs each is pinned to a dated build of the distribution's image and
checked by its sha256 after the download; container machines use the distribution's own
container image. A VM also takes any cloud image by its URL with its sha256 and family,
a container machine any Debian, Ubuntu or Rocky container image. Hosts are Linux on
x86_64; devvm does not run on Windows or macOS. See
[The guest's image](docs/reference.md#the-guests-image).

## What it settles

This section is for readers who weigh devvm against setting up such a machine by hand;
the first steps do not need it. Each row is a
question that comes up when an agent is to work in a machine of its own, what answering
it takes by hand, and how devvm answers it by default. The answers are for a VM made
from a checkout, as the first steps make it; what differs for containers and for other
settings follows the table.

| The question | By hand | With devvm |
|---|---|---|
| What stays out of the agent's reach? | Depends on the tool and on the user's own SSH settings; an editor that opens a container may pass the user's keys along. | Of the workstation's files, only the checkout is shared. No SSH key, login or token of the user reaches the machine. The network stays open: see [What it does not protect](#what-it-does-not-protect). |
| How does the agent get Docker without getting the workstation? | Either a container with all privileges, or access to the workstation's own Docker; whoever may use that can become root on the workstation. | The VM gets a Docker of its own, with Docker Compose. What runs there changes the VM, not the workstation. |
| Which machine is mine? | The tools list every container or VM they run, on a shared computer other people's too, and act on whichever is named. | A machine is named `<repository>-<branch>`. Commands act on the machine of the checkout they are run in. `devvm ls` lists the machines and marks this checkout's with `*`. |
| How do I get in, and how do I know it is ready? | For a VM: wait without a sign of progress, find the machine's address, log in, and confirm a key fingerprint with nothing to compare it to. | `create` waits until the machine is set up, then prints the next commands. `devvm ssh` logs in, in the checkout, and checks by a key devvm made for the machine that it reaches that machine. |
| How do the files get in and out? | Set up a shared folder so that the files keep their owner on both sides; mount it at every boot. | The checkout is shared read-write at `/workspaces/<folder>` and belongs to the same user on both sides, so a commit in the machine is a commit on the workstation. `devvm cp` copies anything else. |
| Can a file the machine writes run as root on my computer? | Depends on how the folder is shared, which is the user's to find out. | Where devvm can serve the shared folders as the user, root in the VM cannot leave a file there that belongs to root or runs as root on the workstation. Where it cannot, `create`, `start` and `reset` warn. |
| How do I go back to a clean state without losing work? | Save the machine's state and revert to it; nothing looks at what the machine still holds. | `create` saves the new machine's state as the snapshot "clean". `devvm reset` goes back to it; first it lists work that exists only in the VM and, where it finds any, asks. |
| Where does the machine's Linux come from? | Find a distribution's image, check its checksum, build a disk on it. | Six Linux releases by name, Debian 13 by default. devvm downloads a fixed, dated build and checks its checksum. |
| How do Claude Code and my git name get in? | Find the installer, set the name and email, log in to Claude in every new machine. | `devvm setup-dev` copies the git name and email and installs Claude Code. With a token file named in the settings, a new machine needs no login to Claude. |
| What do I remove afterwards? | Several commands per tool; disks and images may stay without a word. | `devvm destroy` removes the machine, its disk and its snapshots. `devvm prune` removes downloaded images that nothing uses any more. |
| What do I install, and what if something is missing? | Look up the packages and groups per distribution. | devvm names what is missing in the order to fix it: the install line for the workstation's distribution, then the group, then the next command. |

Where an answer is narrower or wider than its row:

- **Keys.** devvm's SSH connections switch off three ways in which a login can hand the
  far side something of the near side (agent, X11 and local-command forwarding), and
  devvm refuses an SSH configuration of the user that would switch them on. The
  workstation's settings file, `~/.config/devvm/site.env`, can allow `devvm ssh -A`,
  which forwards the SSH agent with a warning (`DEVVM_SSH_FORWARD_AGENT=1`). Folders
  named in the settings are shared besides the checkout, and a Claude token reaches the
  machine only where its user opts in. This holds for VMs and containers.
- **Containers.** A container machine gets no Docker inside, and `create` says so. It
  has no snapshots: in place of a reset it is destroyed and created again. Its Linux is
  the distribution's own container image. Its checkout is writable only where the
  container tool maps the container's users to the workstation user. The cases are in
  [Which machine when](#which-machine-when).
- **Root and shared folders.** The hosts where devvm cannot serve a VM's shared folders
  as the user are named in [What it does not protect](#what-it-does-not-protect) and in
  [Shared folders](docs/reference.md#shared-folders).
- **Git.** In the shared checkout, git also works in linked worktrees and with
  submodules.
- **Removing.** `prune` keeps the image of the default Linux (step 8). `destroy` keeps
  the key by which devvm recognises the machine, so that a machine made again under the
  same name is recognised too.
- **Workstations.** Debian, Ubuntu and Rocky. When a step fails for a reason of the
  workstation, devvm in most cases stops with the cause and the command that fixes it;
  for Rocky 10 with Docker on the workstation, the fix is only in
  [Prerequisites](docs/reference.md#prerequisites), which has the cases of each
  distribution.
- **Agent machines**, a kind of machine for an agent that works under an account of its
  own, differ in most rows: they share no folder, get no git name, token or forwarded
  SSH agent of the user, and `destroy` removes their key too. See
  [Which machine when](#which-machine-when).

## What it does not protect

This section is for readers who want to know how far the barrier holds; beyond the
git-hook risk that step 6 names, the first steps do not need it.

- **What is shared writable is writable.** With the shared checkout, `rm -rf` or
  `git clean` in the machine acts on the host's files. The machine can also change files
  that the host runs later: git hooks and git settings that name a command, the
  project's `.devvm/` files, a Makefile, a virtual environment. Code in the machine can
  reach the host that way. For work where this matters, make the machine without the
  shared checkout, or read what changed in those files before running anything on the
  host. The same holds for every folder that `DEVVM_MOUNTS` shares writable. See
  [Shared folders](docs/reference.md#shared-folders).
- **The network is not restricted.** A VM sits on libvirt's NAT network and reaches what
  the host reaches; a rootless Podman machine reaches what the host reaches. A Docker
  machine gets a network of its own; where the host's FORWARD policy is not DROP, hosts
  of the local network that route to the host reach the machine's ports, and `create`
  warns. Services that the workstation can reach over the network are therefore within
  the agent's reach.
- **A container shares the host's kernel.** A flaw in the kernel that is reachable from
  inside is a way out, which a VM's own kernel would stop. With Docker, the daemon is
  root on the host, and whoever is in the group `docker` can become root.
- **On hosts with an older virtiofsd** (Ubuntu 22.04 and 24.04), on libvirt's system
  connection, the default, and where devvm itself runs as root, root in a VM can leave a
  program that runs as root whoever starts it (setuid-root) or a device file in a
  writable shared folder, the checkout or one of `DEVVM_MOUNTS`. `create`, `start` and
  `reset` warn there; a machine without writable shared folders, or one made with
  rootless Podman, avoids it.
- **A Claude token given to the machine** can be used by everything that runs there. A
  token of its own for devvm can be revoked separately. See
  [Development with Claude Code](docs/reference.md#development-with-claude-code).

## Where the rest is

[docs/reference.md](docs/reference.md) holds every setting, backend, mode and host case.
Where a message of devvm names a section of the README ("Agent machines", "Machines in
containers", "Shared folders" and others), that section is in the reference.

- [Prerequisites](docs/reference.md#prerequisites) and
  [Installation](docs/reference.md#installation)
- [Configuration](docs/reference.md#configuration) and
  [The guest's image](docs/reference.md#the-guests-image)
- [Usage](docs/reference.md#usage): snapshots, `start`, `stop`, `save`, `status`
- [Shared folders](docs/reference.md#shared-folders)
- [VM names: one per branch or worktree by default](docs/reference.md#vm-names-one-per-branch-or-worktree-by-default)
- [Without a shared checkout: push and fetch](docs/reference.md#without-a-shared-checkout-push-and-fetch)
- [Copying files](docs/reference.md#copying-files)
- [A VM from a remote](docs/reference.md#a-vm-from-a-remote)
- [Machines in containers](docs/reference.md#machines-in-containers)
- [Agent machines](docs/reference.md#agent-machines)
- [Development with Claude Code](docs/reference.md#development-with-claude-code)
- [Test runs](docs/reference.md#test-runs)
- [Project configuration](docs/reference.md#project-configuration)
- [Upgrading from the version in the data management system repository](docs/reference.md#upgrading-from-the-version-in-the-data-management-system-repository)

## Updating

`devvm update` updates devvm with a fast-forward pull of its clone; a clone checked out
at a tag or commit is left as it is, and `update` says so. `devvm version` prints the
installed version, and `devvm --version` the commit devvm runs from, its date and
whether it is a release, without using the network. For a fixed version, check out a
tag in the clone.

## Developing devvm

```
tests/run.sh          # private-data check, lint and unit tests; makes no VM
tests/run.sh e2e      # real VMs and containers; needs KVM and libvirt, takes minutes
git config core.hooksPath .githooks   # run the checks before every push
```

CI runs the lint, unit and end-to-end tests on pull requests. devvm is developed in a
VM of its own: `devvm create` in this repository makes one that can run VMs itself. See
[Developing devvm](docs/reference.md#developing-devvm).

## Licence and help

devvm is under the MIT licence, see [LICENSE](LICENSE). Questions and reports go to the
[issue tracker](https://github.com/modama-rdm/devvm/issues).
