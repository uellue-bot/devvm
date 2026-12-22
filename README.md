# devvm

devvm is a command-line tool that gives each git checkout its own Linux machine: by
default a libvirt/KVM virtual machine, or a Podman or Docker container. The machine is
set up with the checkout, Docker (in a virtual machine) and, on request, Claude Code, so
that the work and a coding agent can act freely inside it while the workstation's other
files and the user's keys stay out of its reach.

It is for people who work with a coding agent on a Linux workstation, are uneasy about
what it can reach there, and do not want to become experts in virtualisation or
containers first.

Without devvm, the agent usually runs on the workstation as its user: every file, key
and login of that user is within its reach, and what holds it back are the agent tool's
own safeguards, such as its permission prompts, and its instructions. The other way is
to build an isolated environment by hand: choose a tool, write its configuration, and
work out how to log in, move files in and out, and tell one's own machine from the
others on the host.

devvm takes both off its user:

- **The barrier is the machine, not a rule.** Files not shared with the machine are out
  of the agent's reach. By default devvm shares only the checkout and
  switches off the forwarding that would lend the machine the user's SSH keys. Inside,
  the agent may use `sudo` and install what it needs, unwatched.
- **One set of commands for the machine's life.** `devvm create` makes the
  machine, named after the repository and branch; `devvm ssh` logs in; `devvm destroy`
  removes it.
- **No configuration to write.** `devvm setup` asks a few questions once; `create` shows
  the machine's size and what it shares before it makes anything.

First steps: [A first machine](#a-first-machine). Limits:
[What it does not protect](#what-it-does-not-protect).

## What it settles

Each row is a question that comes up when an agent is to work in a machine of its own,
what answering it takes by hand, and how devvm answers it. "VM" stands for the default
backend, a virtual machine run with libvirt and KVM, the virtualisation that Linux
brings; a container machine is one made with Podman or Docker.

| The question | By hand | With devvm |
|---|---|---|
| What stays out of the agent's reach? | Depends on the tool and on the user's own SSH settings; an editor that opens a container may pass the user's keys along. | By default no SSH key, login or token of the host user reaches the machine: devvm's connections switch off agent, X11 and local-command forwarding, and devvm refuses an SSH configuration that would switch them on. A workstation's settings can allow `devvm ssh -A`, which forwards the SSH agent with a warning (`DEVVM_SSH_FORWARD_AGENT=1` in `site.env`), but not into an agent machine (below). Of the host's files, only the checkout and folders named in the settings are shared; an agent machine shares none. A Claude token reaches the machine only where its user opts in. All backends. The network is not restricted: see [What it does not protect](#what-it-does-not-protect). |
| How does the agent get Docker and Docker Compose without getting the workstation? | Either a container with all privileges, or access to the host's Docker, which is root on the host. | A VM gets its own Docker with Compose. What runs there changes the VM, not the workstation. VMs only: a container machine gets no Docker inside, and `create` says so. |
| Which machine is mine? | The tools list the containers or VMs they run, on a shared host other people's too, and act on whichever is named. | A machine is named `<repository>-<branch>`. Commands act on the machine of the current checkout unless `-n NAME` names another. `devvm ls` lists the machines devvm sees on the host and marks this checkout's with `*`. All backends. |
| How do I get in, and how do I know it is ready? | For a VM: wait without a sign of progress, find the machine's address, log in, and answer a question about a host key that there is nothing to check against. | `create` waits until the machine and the project's provisioning are done, then prints the next commands. `devvm ssh` logs in, in the checkout, and checks the machine against a host key that devvm made for it. All backends. |
| How do the files get in and out? | Set up a shared folder so that the files keep their owner on both sides; mount it at every boot. | By default the checkout is shared read-write at `/workspaces/<folder>`, with the user's own user id, so a commit in the machine is a commit on the host. git works there in linked worktrees and with submodules too. `devvm cp` copies anything else. This holds for VMs and rootless Podman; Docker without user-id mapping and Podman run as root refuse a writable checkout, and an agent machine shares nothing. |
| Can a file the machine writes run as root on my computer? | Depends on how the folder is shared, which is the user's to find out. | Where devvm can serve a VM's shared folders as the user (see [Shared folders](docs/reference.md#shared-folders)), root in the VM cannot leave a root-owned or setuid-root program or a device node there; where it cannot, `create`, `start` and `reset` warn. Docker without user-id mapping and Podman run as root get no writable shared folder. |
| How do I go back to a clean state without losing work? | Take a snapshot and revert to it; nothing looks at what the machine still holds. | `create` takes the snapshot "clean". `devvm reset` first lists changed files, commits on no remote and stashes in the VM's repositories and, where it finds any, asks. VMs only: a container machine is destroyed and created again. |
| Where does the machine's Linux come from? | Find a distribution's image, check its checksum, build a disk on it. | Six guests by name, Debian 13 by default. For VMs each is pinned to a dated build of the distribution's image and checked by its sha256 after the download; container machines use the distribution's own container image. |
| How do Claude Code and my git name get in? | Find the installer, set the identity, log in to Claude in every new machine. | `devvm setup-dev` copies the git identity and installs Claude Code; with a token file named in the settings, a new machine needs no login. Not for agent machines (below). |
| What do I remove afterwards? | Several commands per tool; disks and images may stay without a word. | `devvm destroy` removes the machine, its disk and its snapshots; `devvm prune` removes downloaded images that nothing uses any more, except the one that `DEVVM_IMAGE` names (Debian 13 by default), which it keeps. The machine's host key stays, so that a machine made again under the name keeps its identity; an agent machine's host key is removed too. |
| What do I install, and what if something is missing? | Look up the packages and groups per distribution. | devvm names what is missing in the order to fix it: the install line for the host's distribution, then the group, then the next command. When a step fails for a reason of the host, in most cases it stops with the cause and the command that fixes it; for Rocky 10 with Docker on the host, the fix is in the reference only. Debian, Ubuntu and Rocky hosts; see [Prerequisites](docs/reference.md#prerequisites) for the cases of each. |

## A first machine

These steps lead from nothing to a shell in a virtual machine with your checkout and
Claude Code. They need a Linux workstation with an x86_64 processor and KVM, `sudo` to
install packages, and an SSH key (`ssh-keygen -t ed25519` makes one).

**1. Install the prerequisites.** On Debian 13 and Ubuntu:

```
sudo apt install qemu-system-x86 qemu-utils libvirt-daemon-system virtinst virtiofsd acl
sudo usermod -aG libvirt $USER
```

Then log out and in again, so that the group takes effect. Rocky, and what to know on
each Ubuntu release, is in [Prerequisites](docs/reference.md#prerequisites). Ubuntu
22.04 has no `virtiofsd` package, so the line goes without it there; devvm's tests have
not run VMs on a 22.04 host. Where KVM or the group
`libvirt` is not to be had, a container machine with rootless Podman is the alternative
(see [Which machine when](#which-machine-when)).

**2. Install devvm.** It runs from a git clone; `install.sh` links the `devvm` command
into `~/.local/bin` and needs no root:

```
git clone https://github.com/modama-rdm/devvm ~/.local/share/devvm
~/.local/share/devvm/install.sh
```

`install.sh` says when `~/.local/bin` is not on your `PATH`. On Debian and Ubuntu,
logging in again puts it there.

**3. Answer the setup's questions, once.**

```
devvm setup
```

It asks for:

- the folder for images and disks (about 100 GB per VM). Enter takes the offered one.
  If devvm cannot create it, setup stops, writes nothing and prints the one `sudo` line
  that creates the folder; run that line, then `devvm setup` again.
- the public key that may log in to the machines. Enter takes the one it found.
- whether machines are agent machines by default. Answer `n` for these steps: on a first
  run, Enter means yes. An agent machine is a different kind, made from a Git remote and
  not from a checkout (see [Which machine when](#which-machine-when)). After a yes,
  setup also asks for the login of the agent's account, and the next step is
  `devvm create --no-agent`.

Setup ends with the line `Next: in a git checkout of your project, run: devvm create`,
or names what is still missing first.

**4. Create the machine,** in the checkout of your project:

```
cd ~/src/myproject
devvm create
```

`create` shows the machine's size (8 cores, 16 GB of memory and an 80 GB disk by
default; Enter keeps a value, a number changes it) and the folders it will share, and
asks before it makes anything. Then it downloads Debian 13, boots the VM, waits until it
is set up and takes the snapshot "clean". Later machines reuse the downloaded image.
Where the host cannot take a snapshot of a running VM with a shared folder (Ubuntu
24.04), `create` says so and names the commands that take it. Its output includes these lines
(a sketch from devvm's messages, for a checkout `myproject` on branch `main`; a block on
test runs follows them):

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

**5. Put your git identity and Claude Code in.**

```
devvm setup-dev
devvm snapshot dev
```

By default `setup-dev` also installs the kaizen plugin, Matt Pocock's skills, OpenSpec
and tools for terminal screenshots; `devvm setup-dev --parts git,claude` installs only
the two named, and it prints what it installs before it starts. The snapshot "dev" keeps
this state, so that a reset does not remove Claude Code.

**6. Log in and work.**

```
devvm ssh
claude
```

`devvm ssh` starts in the checkout, at `/workspaces/myproject`. Claude Code asks for a
login on its first start; that login is stored in the VM only. The VM user has `sudo`
without a password and may use Docker. Commits made in the VM are in your checkout on
the host at once; push them upstream from the host, since the VM holds no credentials
for that.

**7. Go back to a known state.**

```
devvm reset dev
```

`reset` looks for changed files, commits on no remote and stashes in the VM's own
repositories; where it finds any, it lists them and asks before it reverts the VM to the
snapshot (`devvm reset` alone goes back to "clean", without Claude Code). The shared
checkout is not reverted: its files are the host's.

**8. Remove the machine** when it is no longer needed:

```
devvm destroy
```

It asks first, then removes the VM, its disk and its snapshots. The downloaded Debian
image stays for the next machine. `devvm prune` keeps the image that `DEVVM_IMAGE` names
(Debian 13 by default) and removes other downloaded images once nothing has used them
for 7 days.

## Which machine when

The backend is chosen when the machine is made (`devvm create --backend podman`, or
`DEVVM_BACKEND` in the settings) and stays for its life. Most other commands are the
same for all three; snapshots, `reset`, `save` and `test` with its reset are for VMs
only.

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
  shared Claude token. `setup-dev` runs the site's own enrolment in it instead, and the
  machine holds only the credentials that the enrolment brings. See
  [Agent machines](docs/reference.md#agent-machines).

Guests are Debian 13 (the default), Ubuntu 22.04, 24.04 and 26.04, and Rocky 9 and 10,
chosen with `create --image ubuntu:24.04` or `DEVVM_IMAGE`; a VM also takes any cloud
image by its URL with its sha256 and family, a container machine any Debian, Ubuntu or Rocky container
image. Hosts are Linux on x86_64; devvm does not run on Windows or macOS. See
[The guest's image](docs/reference.md#the-guests-image).

## What it does not protect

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
- **On hosts with an older virtiofsd** (Ubuntu 22.04 and 24.04) on libvirt's system
  connection, the default, and where devvm itself runs as root, root in a VM can leave a
  setuid-root program or a device node in a writable shared folder, the checkout or one
  of `DEVVM_MOUNTS`. `create`, `start` and `reset` warn there; a machine without
  writable shared folders, or one made with rootless Podman, avoids it.
- **A Claude token given to the machine** can be used by everything that runs there. A
  token of its own for devvm can be revoked separately. See
  [Development with Claude Code](docs/reference.md#development-with-claude-code).

## Everyday commands

devvm acts on the git repository of the current directory, the project, and on the
machine of its checkout. `devvm help` prints every command with its options, also
outside a repository.

| Command | What it does |
|---|---|
| `devvm ls` | list the machines devvm sees on the host, with backend, state, address, disk use and snapshots; `*` marks this checkout's |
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

Further, each with its section in the reference:

- **One machine per branch, or one for long.** In a linked worktree, `devvm create`
  makes a machine of its own for that branch. `devvm use NAME` keeps one machine for a
  checkout across branches. A machine lives until it is destroyed.
  [VM names](docs/reference.md#vm-names-one-per-branch-or-worktree-by-default),
  [Long-lived VMs](docs/reference.md#long-lived-vms)
- **Test runs.** With `DEVVM_TEST_COMMAND` set in the project, `devvm test` resets the
  VM to "clean" and runs the tests there; `--no-reset` skips the reset, and is the only
  form for container machines and for machines made from a remote. [Test runs](docs/reference.md#test-runs)
- **More folders.** `DEVVM_MOUNTS` shares further host folders, read-only or writable,
  and adds volumes that live in the machine.
  [Shared folders](docs/reference.md#shared-folders)
- **A project's own setup.** A `.devvm/` folder in the repository carries the project's
  settings, a provisioning script that runs once in a new machine, and commands of its
  own, so that colleagues get the same machine; `devvm init` writes a starting file.
  These files run unasked, like a Makefile: use devvm in repositories that are trusted.
  [Project configuration](docs/reference.md#project-configuration)
- **Settings and limits.** Settings are variables named `DEVVM_*`, read from devvm's
  defaults, then the user's `~/.config/devvm/site.env`, then the project's
  `.devvm/config.env`, then the environment. `DEVVM_MAX_VCPUS`, `DEVVM_MAX_RAM_MB` and
  `DEVVM_MAX_DISK_GB` in `site.env` cap the size of a machine, and a project cannot
  raise them. [Configuration](docs/reference.md#configuration)
- **Parts of the development setup.** `devvm setup-dev --parts LIST` chooses among
  `git`, `screenshots`, `claude`, `kaizen`, `mattpocock` and `openspec`.
  [Development with Claude Code](docs/reference.md#development-with-claude-code)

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
