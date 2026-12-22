# devvm

devvm is a command-line tool that gives a git checkout a Linux machine of its own on the
same workstation: by default a libvirt/KVM virtual machine, or on request a Podman or
Docker container, with the checkout shared into it and a login over SSH.

It serves work on a Linux workstation that needs root, system packages or Docker for a
project's services and tests, done by a person or a coding agent. Without such a machine,
that work runs directly on the workstation, or in a container made for the project. With
devvm, by default:

- **Root, system packages and Docker are in the machine**, a virtual machine with its own
  kernel, `sudo` without a password and Docker: tests or an agent need none of them on
  the workstation.
- **The workstation's credentials stay out.** devvm places none of its SSH keys, logins or
  tokens in the machine, and its connections forward no SSH agent. On the workstation,
  whatever runs as the user reaches them all.
- **Each branch or worktree has its machine**, named after the clone's folder and the
  branch.
- **The checkout is in the machine**, shared at `/workspaces/<folder>` with the same file
  owner: both sides edit the same files.

```
devvm create      # make and set up this checkout's machine
devvm ssh         # log in, in the checkout
devvm reset       # a virtual machine's disk back to its fresh state
devvm destroy     # remove the machine and its disk
```

First steps: [A first machine](#a-first-machine). Other kinds of machine:
[Which machine when](#which-machine-when).

## What devvm settles

Such a machine raises the questions below. The middle column says what each takes without
devvm, in one of three ways, and each cell names its way: on the workstation itself; in a
container made for the project, started with the `devcontainer` command; or in a virtual
machine (VM) made by hand with libvirt's own tools, `virt-install` and `virsh`.

| The question | Without devvm | With devvm |
|---|---|---|
| What do I install first? | VM by hand: neither libvirt's site nor its manual pages name the packages. | `devvm setup` names what is missing: the install command for Debian, Ubuntu or Rocky, then the group to join. |
| Which system runs in it, and is the download genuine? | VM by hand: a cloud image (a distribution's ready-made disk image) is picked and its checksum checked by hand. | `debian:13` unless another is named. For a VM, each of six short names is pinned to a dated build with its SHA-256; a download that differs is not used. |
| How big is it? | VM by hand: memory, CPUs and disk size are chosen with no default. | `create` proposes 8 cores, 16 GB memory and, for a VM, 80 GB disk; Enter confirms. |
| How do I log in? | VM by hand: `virsh domifaddr` for the address, then `ssh` as a user whose name has to be looked up. | `devvm ssh`. The shell starts in the checkout. |
| Is it the right machine? | VM by hand: an unknown host key, accepted on trust. | devvm makes the machine's host key on the workstation and checks it at every connection. |
| Do `sudo` and Docker work? | VM by hand: by a first-boot configuration (cloud-init) written by hand, and Docker's own instructions. In a container: an image that has `sudo`, and a Docker feature, which runs privileged. | `sudo` works without a password. In a VM, Docker is installed by default, and `create` shows its version before it returns; a container gets none. |
| Who owns my files there? | VM by hand: the folder is shared by hand, and the machine's user must have the workstation user's id. | The machine's user has the workstation user's user and group id (1000 where that is below 1000, as for root). |
| Can root in it change my files as root? | On the workstation: yes. | In a VM, devvm serves shared folders as the user where the host allows it, and warns where not. |
| Can it use my keys and logins? | On the workstation: yes. | By default devvm places none in the machine, and its connections forward no SSH agent. |
| How do I get back to a fresh state? | On the workstation: Docker's documentation offers no way. In a container: `devcontainer up --remove-existing-container`; the checkout and Docker's volumes stay as they are. | In a VM, `create` takes the snapshot "clean" (a saved state), and `reset` returns the disk to it; where the machine's home folder holds unpushed work, `reset` lists it first and asks. Not on every host: see [Day to day](#day-to-day). |
| Has it finished setting up? | VM by hand: libvirt's tools do not report it. | `create` returns when the packages and the project's set-up script are done, or fails with the end of the log. |
| How do I remove it? | VM by hand: `virsh undefine --remove-all-storage` removes the VM with its storage; files outside a libvirt storage pool go by hand. In a container: no `devcontainer` command removes it; `docker rm` does, and the image and volumes are left. | `destroy` asks, then removes a VM with its disk and snapshots, or a container with its volumes; the host key of an ordinary machine stays. `prune` deletes VM system images that no VM's disk and no current setting uses and that were not downloaded or used in the last 7 days. |
| Could I hit someone else's machine? | On the workstation or in a container: one Docker daemon lists every user's containers. VM by hand: the system's libvirt lists every user's VMs. | A command acts on the machine named after the clone's folder and the branch, which `ls` marks. Two clones in folders of the same name, on the same branch, name the same machine. |

devvm does not settle two questions: whether a program in the machine can leave something
in the shared checkout that later runs on the workstation, and what the machine reaches on
the network. Both are in
[What the machine can reach](#what-the-machine-can-reach-and-what-it-cannot), with the
limits of the rows above.

The comparison was made on paper, not by trial, against the documentation of Docker, of
the `devcontainer` command and of libvirt's own tools:
[`spares.md`](design/research/benefits-readme/spares.md).

## A first machine

devvm runs on Linux x86_64, on Debian 13, Ubuntu 24.04 and 26.04, and Rocky 9 and 10
(Ubuntu 22.04 has an install line, and is tried as a host in unit tests only). A VM needs
KVM and libvirt; a container needs neither. On Debian and Ubuntu:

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

`install.sh` says what it linked, how to put `~/.local/bin` on the `PATH` where it is not,
and ends with `Next: devvm setup`.

`setup` asks for the folder that holds system images and machines' disks (it asks for
about 100 GB of free space per VM; a VM's disk is 80 GB by default), for the SSH public
key that may log in, and whether machines are agent machines by default (after a yes, also
for the login of the account that agent machines work as; Enter for none). When it is
done, it says whether you are in the group `libvirt` and ends with
`Next: in a git checkout of your project, run: devvm create`. On the way, a first run can
stop at the first three points below, and the fourth stops the first `create`; each time
devvm says what to do:

- While the packages are missing, `setup` prints the install line and the group line for
  your system and writes nothing.
- The folder it offers, `/var/lib/libvirt/images/devvm`, lies in a folder of root's. It
  names the command that creates it for you (`sudo install -d -o USER FOLDER`); run it,
  then `devvm setup` again.
- Where it finds no public key in `~/.ssh`, it asks for the path of one; Enter stops it,
  and it names `ssh-keygen -t ed25519`.
- An agent machine is one for a coding agent, made from a Git remote, that shares nothing
  with the workstation. On a first run, Enter answers yes to "Make VMs agent machines by
  default?", and `devvm create` in a checkout then refuses and names `--no-agent`. Answer
  `n` for machines that share the checkout, also where a coding agent is to work in
  them ([Which machine when](#which-machine-when)).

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
`myproject-main is ready, with snapshot "clean" to return to.` and the next commands. On
an Ubuntu 24.04 host it ends without the snapshot, which `reset` needs, and names the
three commands that take it while the VM is off.

```
devvm ssh         # as user dev, in /workspaces/myproject; try: sudo docker run hello-world
devvm reset       # back to "clean"; lists unpushed work in the machine's home folder first, if any, and asks
devvm destroy     # asks, then removes the machine, its disk and its snapshots
```

## What the machine can reach, and what it cannot

- **Credentials.** By default, none of the workstation's SSH keys, logins or tokens is
  placed in the machine; a public key goes in. devvm's connections switch off agent and
  X11 forwarding against the user's SSH configuration (a `ForwardAgent` line there that
  names a socket makes devvm refuse the connection), and `devvm ssh -A` is refused unless
  `DEVVM_SSH_FORWARD_AGENT=1` stands in `~/.config/devvm/site.env`. What can change that:
  a folder the user shares, the shared checkout's own `.git/config`, a Claude Code token
  the user opts into, and a port or socket the user forwards (`devvm ssh -R`, or a
  `RemoteForward` line of the SSH configuration), which devvm leaves as it is. In an
  ordinary machine, `setup-dev` also copies the git name and e-mail.
- **The shared checkout is writable from the machine, `.git` included.** A program there
  can change a git hook, the project's `.devvm/` or a Makefile, which then run on the
  workstation as the user. `reset` does not revert the checkout: its files are the
  workstation's. For code that is not trusted, the machine is made without the shared
  checkout ([push and fetch](docs/push-fetch.md)).
- **Root in the machine.** In a VM under the default system libvirt, with virtiofsd (the
  program that serves shared folders) 1.13 or later, and for a user other than root,
  devvm serves each shared folder as that user: root in the VM cannot leave files owned
  by root, or programs that run as root (setuid), on the workstation. With an older
  virtiofsd (Ubuntu 22.04, 24.04), libvirt serves them as root and devvm warns. In a
  container, rootless Podman maps the machine's root to a subordinate id of the user;
  with Docker, or Podman run as root, a writable shared folder is refused unless Docker
  maps ids.
- **Network.** A VM sits on libvirt's default network. A container's network is its
  tool's: a Docker machine gets a network of its own and no published port, and a Podman
  machine's SSH port is published on 127.0.0.1 only
  ([docs/containers.md](docs/containers.md)). devvm does not restrict what a machine
  reaches.
- **The project's `.devvm/`** is code that devvm runs on the workstation, as a Makefile
  is.
- **Left behind.** The host key of an ordinary machine stays after `destroy`. Where
  AppArmor mediates unix sockets (Ubuntu 26.04), devvm asks once for a rule written with
  `sudo`, which no devvm command removes ([shared folders](docs/shared-folders.md)).

## Which machine when

| Choice | Default | Otherwise |
|---|---|---|
| Kind | a VM: its own kernel, Docker inside, snapshots, `reset`, `save` | `create --backend podman` or `docker`: a container; no libvirt needed, the host's kernel, no snapshots |
| Checkout | shared: one tree on both sides | `DEVVM_SHARE_WORKSPACE=0` at `create`: the checkout not shared, commits by `devvm push`; or `devvm -n NAME create --from REMOTE`: no checkout on the workstation |
| For whom | an ordinary machine, unless `setup` made agent machines the default | `devvm -n NAME create --agent --from REMOTE`: an agent machine; `create --no-agent`: an ordinary one where agent machines are the default |
| System | `debian:13` | `--image ubuntu:22.04`, `ubuntu:24.04`, `ubuntu:26.04`, `rocky:9`, `rocky:10` |
| Name | after the clone's folder and the branch | `-n NAME` for one command; `devvm use NAME` keeps a machine across branches |

All but the name are fixed when the machine is made.

### Shared folders

Beside the checkout, `DEVVM_MOUNTS` shares further folders, writable or read-only, and
makes volumes in the machine: on a VM's disk, or as volumes of the container tool.
`create` lists each shared folder before it makes anything. How shared folders are served
as the user, and each host's particulars: [docs/shared-folders.md](docs/shared-folders.md).

### The guest's image

The six short names are the table [`images`](images); `devvm images` lists them. A VM also
takes any cloud image by URL with its checksum:
[docs/configuration.md](docs/configuration.md#the-guests-image). A container takes the
short names too, there as the distribution's container image under a tag its publisher
keeps updated, not a dated build, or the reference of a Debian, Ubuntu or Rocky container
image ([docs/containers.md](docs/containers.md)).

### A VM from a remote

`devvm -n NAME create --from REMOTE` makes a machine that clones its repository itself,
without credentials. The remote's `.devvm/` runs on the workstation only after devvm
listed its files and the user said they trust that content, or passed
`--trust-unread-definition`; a changed content asks again.
[docs/from-remote.md](docs/from-remote.md).

### Machines in containers

A container needs no libvirt and can get the host's NVIDIA GPUs (`--gpu`; no end-to-end
test covers it). Later commands work as for a VM, with these differences: snapshots,
`reset` and `save` are refused, each with what to do instead, and Docker is left out of
the machine's packages, which `create` says. [docs/containers.md](docs/containers.md).

### Agent machines

An agent machine gets no shared folder, no forwarded agent and none of the user's git
identity; it is marked as one for its life. `setup-dev` runs the site's enrolment (the site's own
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
  `reset NAME` returns to it. On Ubuntu 24.04 hosts, a VM with a shared folder cannot be
  snapshotted while it runs: `create` leaves it without "clean", and devvm names the
  commands (`stop`, `snapshot`, `start`) that take a snapshot while the VM is off.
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
