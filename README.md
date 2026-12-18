# devvm

devvm is a command-line tool for Linux workstations that sets up a working machine for
a git checkout with one command and manages it by name from then on. The machine is a
virtual machine by default, or a container run by Podman or Docker (two programs that
run containers). By default it has the project's dependencies installed and the
checkout shared into it, and holds none of the workstation's credentials; a second
command adds Claude Code. Other kinds of machine, such as one that shares nothing or
one with another Linux distribution: [Which machine when](#which-machine-when).

It is for people who let a coding agent work on their code, have become uneasy about
what it can reach, and do not want to become experts in virtual machines or containers
first.

Without devvm, the agent runs on the workstation itself, where a command it may run can
use whatever its user can: SSH keys, logins, other projects. Or it runs in a
devcontainer (a container that an editor sets up from a configuration file) or a
hand-made virtual machine, set up and looked after with tools of their own. With devvm:

- **The agent has root rights in the machine, not on the workstation.** It has `sudo`
  there. By default no login lends the machine the workstation's SSH keys, and of the
  workstation's files the machine sees only the folders that `devvm create` names.
  Where this has limits:
  [What devvm does not protect](#what-devvm-does-not-protect-and-does-not-do).
- **One command makes a machine that works.** `devvm create` installs the project's
  packages and returns when the machine is ready.
- **Machines have names, not ids.** The machine of a checkout is named after the
  project and the branch, and a command acts on it.

To try it: [Getting started](#getting-started).

## Without devvm, and with it

devvm's author wanted "some VM that works" with the repository, its dependencies,
Claude and commands for the machine's life, without first learning the tools underneath.
It became a tool for others from the view that an agent can only be left to work when
what could do real damage is out of its reach, and that most people will run agents
directly on their workstation unless isolating them is a very short path.

The table follows one task: get Claude Code to work on a project somewhere it has root
rights and Docker, but not the workstation's credentials.

| Question | Without devvm | With devvm |
|---|---|---|
| How does the checkout get in, and who owns its files? | A VM made by hand: a shared folder set up with `virt-install` options, then mounted in the machine. A container made by hand with Docker: root in it, which the task asks for, writes root's files into the checkout. | The checkout is shared at `/workspaces/<folder>`. In a virtual machine on a recent host (see [Shared folders](#shared-folders)), files that root writes there belong to the user. |
| How do I get back to a clean state? | A VM made by hand: choose a kind of snapshot; `virsh snapshot-revert` discards changes without showing them. A container made by hand: remove it and run it again with the same command line. | In a virtual machine, `create` saves the state "clean" (on Ubuntu 24.04 by three commands it prints). `devvm reset` returns to it; if it finds unpushed work in the machine, it lists it and asks first. |
| Which system image, and is it the real one? | A VM made by hand: choose among three variants of Debian's image and check the download by hand. | Debian 13 by default. For a virtual machine, a download with another checksum is not used. |
| How does the machine get a user and a key? | A VM made by hand: write the first-boot configuration, including the user id that decides who owns shared files. | Its user has the workstation user's ids, `sudo` without a password, and the SSH key chosen at `devvm setup`. |
| When is it ready, and where is it? | A VM made by hand: `virt-install`, run without its console, returns before the first boot has finished; `virsh domifaddr` gives the address. | `create` waits and says what for. `devvm ssh` needs no address. |
| How does Docker get in? | A devcontainer: Docker inside the container, or the host's Docker socket. A container made by hand: `--privileged`, or the host's socket, which gives root-level rights on the host. | A virtual machine has Docker among its default packages. A container made by devvm has none. |
| Which credentials are in reach? | A devcontainer opened in VS Code: the extension forwards the SSH agent and copies `.gitconfig` by itself. The agent on the workstation: everything its user can reach. | No connection forwards an SSH agent, unless `site.env` allows `devvm ssh -A`. A Claude token goes in only when set up for it. |
| What do I remove afterwards? | A devcontainer: its command-line tool has no remove command; `docker rm -f` on the container, found by its label. A VM made by hand: `virsh undefine` with its storage options, the base image. | `devvm destroy` removes the machine, its disk and saved states; `devvm prune` unused base images. |

The steps of the other ways were taken from their own documentation and help, devvm's
from its code; none of this was run for the comparison.

## Getting started

The path here leads to a virtual machine for one checkout, on Debian or Ubuntu, with
`sudo` rights for the set-up. Without those rights, see
[Machines in containers](#machines-in-containers).

**1. Prerequisites.** A Linux workstation (x86_64), git, and an SSH key
(`ssh-keygen -t ed25519` makes one). The programs that run virtual machines (libvirt
and QEMU):

- Debian 13, Ubuntu 24.04 and 26.04:
  `sudo apt install qemu-system-x86 qemu-utils libvirt-daemon-system virtinst virtiofsd acl`
- Ubuntu 22.04: the same line without `virtiofsd`. It is covered by devvm's unit tests
  only, not tried with virtual machines.
- Then `sudo usermod -aG libvirt $USER`, and log in again. With this group, devvm's
  own commands need no `sudo`.

Two of these hosts ask for one more step, which `devvm create` prints when it gets
there. On Ubuntu 26.04 the first `create` stops and prints two `sudo` commands that
let the virtual machine reach the shared folders; run them, then `create` again. On
Ubuntu 24.04 (22.04 was not tried), `create` cannot save the state "clean" while the
machine runs: it says so and prints the three commands that save it with the machine
off.

Rocky 9 and 10: [reference, "Prerequisites"](docs/reference.md#prerequisites). The
same section has two firewall lines for Rocky 10 with Docker installed, where the
machines otherwise reach no network.

**2. Install.** devvm runs from a git clone. `install.sh` links the command into
`~/.local/bin`; it calls neither `sudo` nor a package manager, and says so if that
folder is not on your `PATH`.

```
git clone https://github.com/modama-rdm/devvm ~/.local/share/devvm
~/.local/share/devvm/install.sh
devvm setup
```

`devvm setup` writes your settings to `~/.config/devvm/site.env`. If a program from
step 1 is missing, it prints the line to paste and stops with nothing written. (Where
Podman or Docker is installed, it goes on instead and sets up for containers, and says
so; for the path here, stop it with Ctrl-C, install the programs and run it again.) It
asks three things:

- The folder for images and disks, about 100 GB per machine. If the offered
  `/var/lib/libvirt/images/devvm` cannot be made as your user, setup stops and prints
  the command that makes it (`sudo install -d -o USER /var/lib/libvirt/images/devvm`).
  Run that, then `devvm setup` again.
- The public key that may log in to the machines.
- "Make VMs agent machines by default? [Y/n]". **Answer `n`** for the path described
  here. An agent machine, in devvm's words, is a machine for an agent that works
  entirely by itself and shares nothing with the workstation; the machine made here,
  in which you and Claude Code work on your checkout, is an ordinary one. Enter means
  yes on a first run, and `devvm create` in a checkout then refuses and names
  `devvm create --no-agent`. More: [Agent machines](#agent-machines).

**3. Name the project's packages.** In the checkout, `devvm init` writes
`.devvm/config.env`. Add the system packages the project needs, by their names in the
machine's distribution (Debian 13 unless you choose another):

```
DEVVM_PACKAGES="$DEVVM_PACKAGES build-essential python3-venv"
```

The packages are installed when the machine is made. A later change to this line
reaches a new machine, not an existing one. What a package manager of the project's
language installs goes in a script instead, and the folder is meant to be committed
with the project: [Project configuration](#project-configuration).

**4. Make the machine.**

```
cd ~/src/myproject
devvm create
```

`create` shows the size it will use (by default 8 cores, 16384 MB memory, 80 GB disk)
and where each value comes from; Enter keeps a value, and a last Enter confirms. It
says which folders it shares, downloads the image, says what it waits for, saves the
state "clean" (a saved state of a machine is what devvm and its help call a snapshot)
and prints the next commands.

**5. Add Claude Code and log in.**

```
devvm setup-dev        # Claude Code and, by default, five further parts
devvm ssh              # a shell in the checkout, in the machine; then: claude
```

The five further parts are your git name and e-mail (which `create` has already put
into the machine), tools for terminal screenshots, and three add-ons for Claude Code
from other authors: the kaizen plugin, Matt Pocock's skills, and OpenSpec with Node.js.
`devvm setup-dev --parts git,claude` installs only the two named. Log in to Claude on
its first start in the machine.

**6. Go back, or throw it away.**

```
devvm snapshot dev     # optional: save a state that includes Claude Code
devvm reset dev        # return to it; devvm reset returns to "clean", without Claude Code
devvm destroy          # remove the machine; devvm create makes a new one
```

`reset` returns the machine's disk to the saved state; if it finds unpushed work in
the machine, it lists it and asks first. It does not reset the shared checkout: those
are your workstation's files, and git is the way to restore them.

## Which machine when

The default is a virtual machine with Debian 13 and the checkout shared into it. Each
row but the last is a choice made at `create`, for the machine's life.

| Choice | What it is for | What it gives up | How |
|---|---|---|---|
| A container instead of a virtual machine | A workstation without libvirt or without the rights for it; the host's NVIDIA GPUs in the machine | Saved states, `reset` and `save`; Docker inside; a kernel of its own | `create --backend podman` or `docker`, `--gpu` |
| An agent machine | An agent that works and pushes by itself: nothing of its owner's goes in | The shared checkout; it is made from a Git remote only | `-n NAME create --agent --from REMOTE` |
| From a Git remote instead of a checkout | No checkout on the workstation; the machine clones the repository itself | The shared checkout | `-n NAME create --from REMOTE` |
| Without the shared checkout | A machine that sees none of the workstation's files, such as one that tests a fixed commit | Editing on the workstation and running in the machine; commits travel with `push` and `fetch` | `DEVVM_SHARE_WORKSPACE=0` |
| Another distribution | A machine with Ubuntu 22.04, 24.04 or 26.04, or Rocky 9 or 10, instead of Debian 13 | | `create --image ubuntu:24.04` |
| Parts of `setup-dev` | The git identity alone, or Claude Code without the plugins | | `setup-dev --parts LIST` |

## What devvm does not protect, and does not do

- **The shared checkout is in the machine's reach.** The machine can change and delete
  its files, the `.git` folder included: `git clean -fdx` in the machine acts on the
  workstation's checkout, and files the workstation runs later (git hooks, a Makefile,
  `.devvm/`) can be changed there. A machine without the shared checkout sees none of
  them.
- **The network is not limited.** devvm sets no rule for what a machine reaches on the
  network. With Docker, other hosts of the local network that route to the workstation
  can reach a machine's ports unless the workstation's firewall drops forwarded
  traffic; `create` warns. What a Podman container reached in a trial is in the
  [reference](docs/reference.md#machines-in-containers).
- **A container is not a virtual machine.** It shares the host's kernel. With Docker,
  the daemon runs as root, and membership in the group `docker` is as good as root on
  the host.
- **A project's `.devvm/` is code.** Its settings and commands run on the workstation
  unasked, as a Makefile does. Only `create --from` asks first, showing the files.
- **What is set up to go in, goes in.** With a Claude token passed by `setup-dev`,
  everything in the machine can use that Claude account. Where `site.env` allows
  `devvm ssh -A`, that login forwards the SSH agent. An agent machine gets no
  forwarded agent, and a Claude token only when one is named for it
  (`setup-dev --claude-token-file`).
- **Older hosts serve shared folders as root.** Where the host's `virtiofsd` is older
  than 1.13 (Ubuntu 22.04 and 24.04), or devvm itself is run as root, root in a virtual
  machine can leave a program in a writable shared folder that runs as root on the
  workstation. `create`, `start` and `reset` warn there.
- **Not built:** GPUs for virtual machines (`create --gpu` is refused there and names
  the container way); hosts other than Linux x86_64; changing shared folders after
  `create`. devvm reads no `devcontainer.json`.

## Usage

Every command acts on the machine of the current checkout. `devvm` without arguments
lists all commands.

```
devvm ls               # every machine on this workstation; * marks this checkout's
devvm status           # state, address, size, shared folders, saved states
devvm start            # boot, and wait until a login works
devvm stop             # shut down, and wait until it is off
devvm save             # write the running state to disk and free memory and cores
devvm snapshot NAME    # save a state under a name; -l lists, -u updates, -d deletes
devvm reset [NAME]     # return to a saved state (default "clean")
devvm destroy          # remove the machine, its disk and saved states; asks first
devvm prune            # delete base images that no machine uses, after 7 days unused
devvm ip               # the machine's address (for a container: that of its SSH port)
```

`reset` first looks for unpushed work in the repositories of the machine's home
folder; if it finds any, or cannot look, it lists it and asks. It leaves the shared
checkout as it is. `save`, `snapshot` and `reset` exist for virtual
machines only. [Reference](docs/reference.md#usage).

## Machine names

A machine is named `<repository>-<branch>`, so each git worktree gets a machine of its
own. A machine lives until it is destroyed, also across branches: after `git switch`,
`devvm use NAME` keeps the checkout on its machine. `devvm -n NAME COMMAND` addresses
any machine. [Reference](docs/reference.md#vm-names-one-per-branch-or-worktree-by-default).

## Shared folders

`create` shares the checkout into the machine at `/workspaces/<folder>`, writable, so a
commit made in the machine is a commit in the workstation's repository. For a linked
git worktree it also shares the main repository's git directory, so that git works in
the machine. Further folders, read-only if wanted, and volumes on the machine's own disk
go in `DEVVM_MOUNTS`; all are fixed at `create`.

For a virtual machine, devvm serves each folder as the workstation's user where the
host's `virtiofsd` (the program that serves the folders) is 1.13 or later: what root
writes there belongs to that user. On older hosts it warns instead. Where a message
of devvm names "Shared folders are served as you" (the rule for AppArmor on Ubuntu
26.04 among it), that is a paragraph of the
[reference](docs/reference.md#shared-folders).

## Without a shared checkout: push and fetch

With `DEVVM_SHARE_WORKSPACE=0` in the settings at `create`, the machine shares no
folder but those that `DEVVM_MOUNTS` lists. Commits travel through the workstation, and
the machine holds no credentials for the upstream repository.

```
devvm push             # the branch checked out here, into the machine's checkout
devvm push --force     # after a rebase here
devvm fetch            # the machine's branches, as NAME/* in the workstation's repository
```

[Reference](docs/reference.md#without-a-shared-checkout-push-and-fetch).

## Copying files

`devvm cp` copies one file or folder into or out of a running machine, by the rules of
`docker cp`. A copy out is checked before anything is written; its size is not limited.

```
devvm cp :report.md ./report.md     # out of this checkout's machine, from its home folder
devvm cp ./paper.pdf :docs          # into it
```

[Reference](docs/reference.md#copying-files).

## A VM from a remote

```
devvm -n sandbox-1 create --from https://github.com/me/project
```

This makes a machine from a Git remote without a checkout on the workstation; the
machine clones the repository itself, without credentials. Because the remote's
`.devvm/` runs on the workstation, `create` shows its files and asks once whether they
are trusted, and again when they change. `--trust-unread-definition` skips the question.
Where agent machines are the default (the question of `devvm setup`), this command
makes an agent machine; `--no-agent` makes an ordinary one.
`--commit`, `--work` and `--branch` choose the definition and the repository to work on
separately. [Reference](docs/reference.md#a-vm-from-a-remote).

## Machines in containers

```
devvm create --backend podman       # or docker; with --gpu, the host's NVIDIA GPUs
```

The machine is then a container, and the same commands work on it: `ssh`, `cp`, `stop`,
`start`, `setup-dev`, `destroy`. It needs no libvirt and no membership in its group.
`reset`, `snapshot` and `save` are refused, naming the way with a virtual machine, and
`create` leaves Docker out of the machine's packages and says so. A fresh machine is
`destroy`, then `create`.

Podman without root rights needs two things from an administrator: the `podman` package,
and entries for the user in `/etc/subuid` and `/etc/subgid`. devvm does not check the
entries; where they are missing, only Podman's own message appears. Docker's daemon
answers members of the group `docker`. With Docker, and with Podman run as root, devvm
refuses a writable shared folder unless Docker is rootless or runs with `userns-remap`,
since files that root writes in the container would be root's on the workstation.
`--gpu` needs the NVIDIA Container Toolkit; devvm's tests cover it with stand-ins only.
What reaches a Docker machine from the network, and the other details:
[reference](docs/reference.md#machines-in-containers).

## Agent machines

```
devvm -n agent-1 create --agent --from https://github.com/me/project
```

An agent machine is for an agent that works by itself. It shares no folder and gets no
forwarded SSH agent, no git identity and no shared Claude token, whatever the settings
allow for other machines. The mark that says so is kept outside the machine and read
before any project file; a mark that cannot be read stops the command. `setup-dev` runs
the site's own enrolment script in it (`DEVVM_ENROL_*` in `site.env`) instead of
devvm's installs, and `add-work REMOTE` clones a further repository.
[Reference](docs/reference.md#agent-machines).

## Development with Claude Code

`devvm setup-dev` installs Claude Code (the part `claude`) and by default five further
parts: `git` (the git name and e-mail of the workstation), `screenshots`, `kaizen`,
`mattpocock` and `openspec` (which brings Node.js). It prints what it will install
before it starts.

```
devvm setup-dev --parts git            # only the git identity
devvm setup-dev --parts -openspec      # everything but OpenSpec
```

The login to Claude happens in the machine and is stored there only. To skip it in
every new machine, name a file with a token from `claude setup-token` as
`DEVVM_CLAUDE_TOKEN_FILE` in `site.env`; everything that runs in the machine can then
use that Claude account. [Reference](docs/reference.md#development-with-claude-code).

## Test runs

With `DEVVM_TEST_COMMAND="uv run pytest"` in `.devvm/config.env`, `devvm test` returns
the virtual machine to "clean", runs the command in the checkout and exits with its
status, so each run starts from the same machine. The shared checkout is not reverted.
`devvm test --no-reset ARGS` runs in the machine as it is, and is the only form for a
container and for a machine made from a remote. A machine without a shared checkout gets the branch pushed first.
[Reference](docs/reference.md#test-runs).

## Configuration

Settings are shell variables named `DEVVM_*`, read from four places, later ones
winning: `defaults.env` beside devvm; `~/.config/devvm/site.env`, written by
`devvm setup`; the project's `.devvm/config.env`; the environment of one command
(`DEVVM_RAM_MB=32768 devvm create`). `DEVVM_MAX_VCPUS`, `DEVVM_MAX_RAM_MB` and
`DEVVM_MAX_DISK_GB` in `site.env` cap a machine's size: `create` refuses a larger one
and names the limit, and a project cannot raise it. No limit is set by default. What
widens a machine's reach (`devvm ssh -A`, agent machines as the default, the
enrolment) is read from `site.env` alone: a project's file cannot switch it on.
[Reference](docs/reference.md#configuration).

### The guest's image

The guest is the system inside the machine. `devvm create --image NAME`, or
`DEVVM_IMAGE=NAME` in the settings, chooses among `debian:13` (the default),
`ubuntu:22.04`, `ubuntu:24.04`, `ubuntu:26.04`, `rocky:9` and `rocky:10`; `devvm images`
lists them. For a virtual machine each name is a dated build with its checksum, and any
other image can be given by URL with its checksum. For a container the name is the
distribution's own image as its publisher updates it, and another image is given by
its registry reference.
[Reference](docs/reference.md#the-guests-image).

## Project configuration

A project carries its machine's definition in a folder `.devvm/`, committed with it;
`devvm init` writes a starting `config.env`.

- `config.env`: settings, such as `DEVVM_PACKAGES` and `DEVVM_TEST_COMMAND`.
- `provision.sh`: runs once in a new machine, after the packages; for toolchains.
- `commands.sh`: a function `project_cmd_NAME` becomes `devvm NAME`.

Packages and `provision.sh` take effect at `create`.
[Reference](docs/reference.md#project-configuration).

## Installing a fixed version, updating

`devvm update` pulls the clone forward; `devvm version` shows the installed version. For
a fixed version, check out a tag in the clone: `update` then says that there is nothing
to pull. `devvm --version` prints the commit, its date, and whether it is a release,
without the network; its output may name `werkstatt-update`, a command of another
tool, which devvm does not need. [Reference](docs/reference.md#installation).

## Developing devvm

```
tests/run.sh           # private-data check, lint (needs shellcheck), unit tests; makes no machine
tests/run.sh e2e       # real machines; needs KVM and libvirt, and for the containers Podman and Docker
tests/run.sh all       # before a hand-over
```

The unit tests run devvm's functions against stand-ins for libvirt, Podman and Docker.
`git config core.hooksPath .githooks` switches on the pre-push hook, which runs the
private-data check and the tests. CI runs on pull requests. Requirements and
specification are in `design/`. [Reference](docs/reference.md#developing-devvm).

## Licence

MIT, see [LICENSE](LICENSE).
