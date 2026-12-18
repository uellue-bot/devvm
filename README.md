# devvm

devvm is a command-line tool that gives a git checkout a Linux machine of its own on the
same workstation: by default a libvirt/KVM virtual machine, or on request a Podman or
Docker container, with the checkout shared into it and a login over SSH.

It is for developers and research software engineers on a Linux workstation whose project
needs root, system packages or Docker for its services and tests, or who let a coding
agent work on it. Today that work runs directly on the workstation, or in a container made
for the project. With devvm, by default:

- **Root, system packages and Docker are in the machine**, a virtual machine with its own
  kernel, `sudo` without a password and Docker: tests or an agent need none of them on
  the workstation.
- **The workstation's credentials stay out.** None of its SSH keys, logins or tokens is
  placed in the machine, and devvm's connections pass none on. On the workstation,
  whatever runs as the user reaches them all.
- **Each branch or worktree has its machine**, named after repository and branch.
- **The checkout is in the machine**, shared at `/workspaces/<folder>` with the same file
  owner: both sides edit the same files.

```
devvm create      # make and set up this checkout's machine
devvm ssh         # log in, in the checkout
devvm reset       # a virtual machine's disk back to its fresh state
devvm destroy     # remove the machine and its disk
```

First steps: [A first machine](#a-first-machine).

## What devvm settles

Such a machine raises the questions below; the middle column says what each takes without
devvm. "VM" stands for a virtual machine.

| The question | Without devvm | With devvm |
|---|---|---|
| What do I install first? | Find out which packages a first VM needs on this system. | `devvm setup` names what is missing: the install command for Debian, Ubuntu or Rocky, then the group to join. |
| Which system runs in it, and is the download genuine? | Choose a system image, find it, check its checksum. | `debian:13` unless another is named. For a VM, each of six short names is pinned to a dated build with its SHA-256; a download that differs is not used. |
| How big is it? | Decide CPUs, memory and disk with no proposal. | `create` proposes 8 cores, 16 GB memory and, for a VM, 80 GB disk; Enter confirms. |
| How do I log in? | Look up the machine's address and user name. | `devvm ssh`. The shell starts in the checkout. |
| Is it the right machine? | Accept an unknown host key on trust. | devvm makes the machine's host key on the workstation and checks it at every connection. |
| Do `sudo` and Docker work? | Write the machine's first-boot configuration. | `sudo` works. In a VM, Docker is installed and checked before `create` returns; a container gets none. |
| Who owns my files there? | Share a folder and match the user id on both sides. | The machine's user has the workstation user's uid and gid (from 1000 up). |
| Can root in it change my files as root? | On the workstation: yes. | In a VM, devvm serves shared folders as the user where the host allows it, and warns where not. |
| Can it use my keys and logins? | On the workstation: yes. | By default none is placed in the machine and none is forwarded. |
| How do I get back to a fresh state? | On the workstation there is none. | In a VM, `create` takes the snapshot "clean" (a saved state); `reset` returns the disk to it, after listing work in the machine that would be lost. |
| Has it finished setting up? | Nothing reports it. | `create` returns when packages and the project's provisioning are done, or fails with the end of the log. |
| How do I remove it? | Remove machine, disk, snapshots and leftover files one by one. | `destroy` asks, then removes all three. `prune` deletes system images unused for 7 days. |
| Could I hit someone else's machine? | Every user's machines are in one list. | A command acts on the machine named after this checkout's repository and branch, which `ls` marks. Two clones of a repository on the same branch name the same machine. |

devvm does not settle two questions: whether a program in the machine can leave something
in the shared checkout that later runs on the workstation, and what the machine reaches on
the network. Both are in
[What the machine can reach](#what-the-machine-can-reach-and-what-it-cannot), with the
limits of the rows above.

The comparison was made on paper, not by trial, against the documentation of Docker, of
the devcontainer command and of libvirt's own tools:
[`spares.md`](design/research/benefits-readme/spares.md).

## A first machine

devvm runs on Linux x86_64 with KVM, on Debian 13, Ubuntu 24.04 and 26.04, and Rocky 9 and
10 (Ubuntu 22.04 has an install line, and is tried as a host in unit tests only). On
Debian and Ubuntu:

```
sudo apt install qemu-system-x86 qemu-utils libvirt-daemon-system virtinst virtiofsd acl
sudo usermod -aG libvirt $USER      # then log in again
```

Rocky, Ubuntu 22.04 and hosts with only Podman or Docker:
[docs/installation.md](docs/installation.md). Then, as yourself:

```
git clone https://github.com/modama-rdm/devvm ~/.local/share/devvm
~/.local/share/devvm/install.sh     # links devvm into ~/.local/bin; again to update
devvm setup
```

`setup` asks for the folder that holds system images and machines' disks (about 100 GB
per VM), for the SSH public key that may log in, and whether machines are agent machines
by default. A first run can stop in three places; each time it says what to do:

- While the packages are missing, it prints the install line and the group line for your
  system and writes nothing.
- The folder it offers, `/var/lib/libvirt/images/devvm`, lies in a folder of root's. It
  names the command that creates it for you (`sudo install -d -o USER FOLDER`); run it,
  then `devvm setup` again.
- An agent machine is one for a coding agent, made from a Git remote, that shares nothing
  with the workstation. On a first run, Enter answers yes to "Make VMs agent machines by
  default?", and `devvm create` in a checkout then refuses and names `--no-agent`. Answer
  `n` for machines that share the checkout.

With Podman or Docker installed and libvirt missing, `setup` does not stop: its last line
names `devvm create --backend podman` or `docker`, which makes a container.

In your project's checkout:

```
cd ~/src/myproject
devvm create
```

`create` shows the size and asks, says what it shares
(`shares /home/you/src/myproject at /workspaces/myproject, writable`), downloads and
checks the system image, starts the machine and waits. On the branch `main` it ends with
`myproject-main is ready, with snapshot "clean" to return to.` and the next commands.

```
devvm ssh         # as user dev, in /workspaces/myproject; try: sudo docker run hello-world
devvm reset       # lists unpushed work in the machine's home folder and asks, then reverts
devvm destroy     # asks, then removes the machine, its disk and its snapshots
```

## What the machine can reach, and what it cannot

- **Credentials.** By default, none of the workstation's SSH keys, logins or tokens is
  placed in the machine; a public key goes in. devvm's connections switch off agent and
  X11 forwarding whatever the user's SSH configuration says, and `devvm ssh -A` is refused
  unless the site settings allow it. What can change that: a folder you share, the shared
  checkout's own `.git/config`, and a Claude Code token you opt into. `setup-dev` also
  copies the git name and e-mail.
- **The shared checkout is writable from the machine, `.git` included.** A program there
  can change a git hook, the project's `.devvm/` or a Makefile, which then run on the
  workstation as you. `reset` does not revert the checkout: its files are the
  workstation's. For code you do not trust, make the machine without the shared checkout
  ([push and fetch](docs/push-fetch.md)).
- **Root in the machine.** In a VM under the default system libvirt, with virtiofsd (the
  program that serves shared folders) 1.13 or later and devvm not run as root, devvm
  serves each shared folder as you: root in the VM cannot leave root-owned or setuid-root
  files on the workstation. With an older virtiofsd (Ubuntu 22.04, 24.04), libvirt serves
  them as root and devvm warns. In a container, rootless Podman maps root to an id of
  yours; with Docker or rootful Podman, a writable shared folder is refused unless Docker
  maps ids.
- **Network.** A VM sits on libvirt's default network; devvm does not restrict what a
  machine reaches.
- **The project's `.devvm/`** is code that devvm runs on the workstation, as a Makefile
  is.
- **Left behind.** The host key of an ordinary machine stays after `destroy`. Where
  AppArmor mediates unix sockets (Ubuntu 26.04), devvm asks once for a rule written with
  `sudo`, which no devvm command removes ([shared folders](docs/shared-folders.md)).

## Which machine when

| Choice | Default | Otherwise |
|---|---|---|
| Kind | a VM: its own kernel, Docker inside, snapshots, `reset`, `save` | `create --backend podman` or `docker`: a container; no libvirt needed, the host's kernel, no snapshots |
| Checkout | shared: one tree on both sides | `DEVVM_SHARE_WORKSPACE=0` at `create`: nothing shared, commits by `devvm push`; or `create --from REMOTE`: no checkout on the workstation |
| For whom | an ordinary machine | `create --agent --from REMOTE`: an agent machine |
| System | `debian:13` | `--image ubuntu:22.04`, `ubuntu:24.04`, `ubuntu:26.04`, `rocky:9`, `rocky:10` |
| Name | after project and branch | `-n NAME` for one command; `devvm use NAME` keeps a machine across branches |

All but the name are fixed when the machine is made.

### Shared folders

Beside the checkout, `DEVVM_MOUNTS` shares further folders, writable or read-only, and
makes volumes on the machine's own disk. `create` lists each shared folder before it makes
anything. How shared folders are served as you, and each host's particulars:
[docs/shared-folders.md](docs/shared-folders.md).

### The guest's image

The six short names are the table [`images`](images); `devvm images` lists them. A VM also
takes any cloud image (a distribution's ready-made disk image) by URL with its checksum:
[docs/configuration.md](docs/configuration.md#the-guests-image).

### A VM from a remote

`devvm -n NAME create --from REMOTE` makes a machine that clones its repository itself,
without credentials. The remote's `.devvm/` runs on the workstation only after devvm
listed its files and you said you trust that content; a changed content asks again.
[docs/from-remote.md](docs/from-remote.md).

### Machines in containers

A container needs no libvirt and can get the host's NVIDIA GPUs (`--gpu`; no end-to-end
test covers it). Later commands work as for a VM; snapshots, `reset`, `save` and Docker
inside are not offered, and each refusal says what to do instead.
[docs/containers.md](docs/containers.md).

### Agent machines

An agent machine gets no shared folder, no forwarded agent and none of your git identity;
it is marked as one for its life. `setup-dev` runs the site's enrolment (the site's own
set-up script) in it, and `add-work` clones further repositories.
[docs/agent-machines.md](docs/agent-machines.md).

### Development with Claude Code

`devvm setup-dev` copies the git name and e-mail into an ordinary machine and installs
Claude Code with a set of tools; `--parts git` picks parts. With
`DEVVM_CLAUDE_TOKEN_FILE` set, it places the token from that file in the machine, so that
a new machine needs no new login to Claude Code. [docs/claude-code.md](docs/claude-code.md).

## Day to day

- `devvm stop` and `start`; for a VM, `devvm save` writes its state to disk, which frees
  memory and survives a reboot of the workstation. A machine lives until `destroy`.
- `devvm snapshot NAME` saves a VM's state, `snapshot -u` brings one up to date, and
  `reset NAME` returns to it. On Ubuntu 24.04 hosts, a VM with a shared folder is
  snapshotted while it is off; devvm names the commands.
- `devvm test` resets a VM to "clean", runs the project's `DEVVM_TEST_COMMAND` and exits
  with its status. A project's `.devvm/` carries it, with further settings, a provisioning
  script and commands of its own ([docs/project.md](docs/project.md)).
- `devvm cp` copies a file or folder in or out, by the rules of `docker cp`.
- `DEVVM_MAX_VCPUS`, `DEVVM_MAX_RAM_MB` and `DEVVM_MAX_DISK_GB` in
  `~/.config/devvm/site.env` cap each machine; a project's settings cannot raise them.
- An SSH key with a passphrase needs no ssh-agent at a terminal: ssh asks.
- `devvm ls` lists every machine on the workstation; `devvm --help` lists every command.

## Where the rest is

| Document | Holds |
|---|---|
| [installation.md](docs/installation.md) | prerequisites per host, installing, updating |
| [configuration.md](docs/configuration.md) | the settings files, limits, the guest's image |
| [commands.md](docs/commands.md) | the everyday commands, snapshots, `save` |
| [shared-folders.md](docs/shared-folders.md) | the shared checkout, further mounts, who serves them |
| [names.md](docs/names.md) | machine names, `use`, long-lived machines |
| [push-fetch.md](docs/push-fetch.md) | a machine without a shared checkout; the SSH guard |
| [copying.md](docs/copying.md) | `devvm cp` and its rules |
| [from-remote.md](docs/from-remote.md) | `create --from` and the trust question |
| [containers.md](docs/containers.md) | Podman and Docker machines, `--gpu`, their network |
| [agent-machines.md](docs/agent-machines.md) | agent machines, the enrolment, `add-work` |
| [claude-code.md](docs/claude-code.md) | `setup-dev`, its parts, the Claude Code token |
| [project.md](docs/project.md) | `devvm test` and the project's `.devvm/` |
| [upgrading.md](docs/upgrading.md) | coming from the version in the data management system repository |
| [developing.md](docs/developing.md) | tests, hooks, CI |

## Help, development, licence

Questions and defects go to the [issues](https://github.com/modama-rdm/devvm/issues).

### Developing devvm

`tests/run.sh` runs the private-data check, lint and the unit tests without a machine;
`tests/run.sh e2e` uses real ones. `git config core.hooksPath .githooks` switches on the
pre-push hook. devvm can be developed in its own VM, which is then a devvm host with
nested VMs. Requirements and specification are in [`design/`](design/); the rest is in
[docs/developing.md](docs/developing.md).

Coming from the version in the data management system repository:
[docs/upgrading.md](docs/upgrading.md). The licence is MIT: [`LICENSE`](LICENSE).
