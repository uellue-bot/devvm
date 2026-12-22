# devvm

devvm is a command-line tool that gets an isolated machine up for working on a git
repository with a coding agent, with little to set up: one command makes the machine, a
second puts Claude Code and its tools into it, and a few more start, stop, list and
remove machines by names one can read. By default the machine is a virtual machine, a
Debian 13 system of its own run by libvirt/KVM (Linux's own virtualisation), one per
branch, with the repository's folder shared into it; with one option it is a Podman or
Docker container instead, which with a further option can use the computer's NVIDIA
GPUs. Other kinds (another system inside, nothing shared, an agent machine):
[Which kind of machine](#which-kind-of-machine).

It is for people who work with coding agents on a Linux computer and are not
virtualisation or container experts.

An agent run directly on the workstation can reach every file its user can edit. In a
devvm machine it reaches that machine's disk, the network and, by default, the
repository's folder, and none of the workstation's private keys or logins. Making such a
machine by hand means choosing a system to download, composing its options and finding
out how to log in; devvm has made those choices, does those steps, and names a machine
made in a repository's folder after repository and branch.

```
cd myproject
devvm create       # make this branch's machine
devvm setup-dev    # put Claude Code into it
devvm ssh          # log in; then: claude
```

Installing and the one-time setup come first: [Getting started](#getting-started).

## What it takes without devvm

The table follows one task: a coding agent works on a repository in a machine apart from
the workstation, so that what it does there cannot damage the workstation or other
people's things on it. Each row is a question the task poses and what answering it takes
in four ways: the agent directly on the workstation; a devcontainer (a container that an
editor builds from a configuration file in the repository); a virtual machine set up by
hand with Linux's own tools; and devvm with its default, a virtual machine with the
checkout (the repository's folder on the workstation) shared into it.

| The question | Agent on the workstation | A devcontainer | A virtual machine by hand | devvm |
|---|---|---|---|---|
| Where does the separate machine come from? | There is none. | Install Docker and an editor extension, then write a configuration file. | Compose one command with about ten options from the manual. | One command, `devvm create`. |
| Which system runs inside, and is the download the right one? | Does not arise. | Name a base system in the configuration file. | Choose a release, a variant and a file among several, and compare its checksum by hand. | Debian 13 unless another is named. For a virtual machine it is a dated build whose checksum devvm compares; a download that differs is not used. |
| How do I get in? | Already there. | Through the editor's terminal. | Find the machine's address and the account's name, accept a key that cannot be checked against anything, and wait without a sign that the machine is ready. | `devvm ssh`. `create` returns when the machine is ready, and the key that identifies the machine is made on the workstation and checked at every connection. |
| How does my repository get in, and are the files still mine? | It is there. | The tool puts it in; changes appear directly on the workstation. | Decide between a clone and a shared folder; for the folder, change the machine's definition and attach it inside by hand. Whose files they then are is not said. | Shared at `/workspaces/<folder>` by default. The account inside has the person's user id, so files have the same owner on both sides. |
| How does the agent get in there? | It is there. | A line in the configuration file; the sign-in is lost at every rebuild unless two further settings are made. | Install it inside with its own installer. | `devvm setup-dev`. |
| What can the agent reach? | Every file its user can edit and every server its user can reach. | The container, the repository and the network. On the way, the documented steps add the person to a group that Docker's documentation says grants root-level rights on the workstation. | Nothing on the way says. With the system's libvirt (the one all users of the computer share), a shared folder is served with root's rights, which a program in the machine can use to leave a file that runs as root on the workstation. | The machine's disk, the shared folders and the network; no private key or login of the workstation unless the person opts in. Shared folders are served as the person, not as root, or devvm warns. The limits are under [What devvm does not protect](#what-devvm-does-not-protect). |
| What is running, and which one is mine? | Does not arise. | The editor's list; from a shell, a list of ids of every container on the computer. | A list of every user's machines, without a mark. | `devvm ls`: one table, names made of repository and branch, `*` on the machine of this checkout. |
| How do I go back to a clean state? | Not possible. | Rebuild the container. | Take a snapshot at the start by hand, and return to it by hand. | Virtual machines: `create` takes a snapshot named "clean", and `devvm reset` returns to it after listing work that is not pushed. Containers have no snapshots. |
| How do I get rid of it, and what stays? | Does not arise. | Remove the container in the editor's list; images and volumes stay. | Remove it by a typed name together with its storage; the download and the key's entry stay. | `devvm destroy` asks, removes the machine with its disk, snapshots and volumes and prints what it removed. The downloaded system and the machine's key stay, as `devvm --help` says. |
| What do I have to install and be allowed to do first? | Nothing. | Docker, by its own instructions, and membership in Docker's group. | Packages and access rights; the pages of the tools' documentation read for this comparison do not name them. | The packages, the group `libvirt` and the folder for the machines' disks, each set up once with administrator rights; devvm prints the line for each when it is missing. A container made with rootless Podman needs no group. |

This comparison was counted on paper, from the tools' own documentation and devvm's code;
no machine was made for it. Two cells of the devcontainer column, the list of ids and
what stays after removal, rest on the author's own account, not on documentation. Set up
by hand, the task needed five ideas that this reader lacks, seven lookups outside the
tools' documentation and five values to carry from one step to the next; with devvm it
needed none, one lookup in devvm's own documentation, and none. devvm itself cost two
decisions without a default and three recoveries (a stop, then a second try), each with
the fix named in the message. The kinds of difference carry more than any single number.
The count, with its sources and weak spots, is in
[design/research/benefits-readme/spares.md](design/research/benefits-readme/spares.md).

devvm began as a script that brought up a virtual machine for one project. Its author
had run agents directly on the workstation, then in a devcontainer, and then looked at
setting up virtual machines by hand. The author's finding was that these tools are more
general and more capable than this task needs: one has to know what one wants from them,
and how to use them, before working on code with them is reasonably safe. devvm is that
knowledge fixed in a
tool for one purpose, meant as a path easy enough that colleagues take it instead of
running agents directly on the workstation.

## Getting started

The basic case: a virtual machine for one repository, on a workstation with Debian or
Ubuntu and hardware virtualisation (KVM). For Rocky, and for each system's particulars,
see [Prerequisites](docs/install.md#prerequisites).

**1. What the computer needs.** The virtualisation packages:

```
sudo apt install qemu-system-x86 qemu-utils libvirt-daemon-system virtinst virtiofsd acl
```

(On Ubuntu 22.04 leave out `virtiofsd`: it has no such package.) Then membership in the
group `libvirt`, so that devvm needs no `sudo` afterwards:

```
sudo usermod -aG libvirt $USER
```

Log in again for the group to count; `id -nG` then lists `libvirt`. devvm logs in to its machines with an SSH key; if
`~/.ssh` holds no file `id_*.pub`, make one with `ssh-keygen -t ed25519`. If the
packages are missing, `devvm setup` stops and prints the install line and the group
line, unless Podman or Docker is installed (see the end of this section). If only the
group or the key is missing, it says so with the line to run.

**2. Install devvm.** It runs from a git clone; `install.sh` links the command into
`~/.local/bin` and needs no administrator rights:

```
git clone https://github.com/modama-rdm/devvm ~/.local/share/devvm
~/.local/share/devvm/install.sh
```

If `~/.local/bin` is not on your `PATH`, `install.sh` prints the line to add. When
`devvm --version` prints a commit and its date, the command is installed.

**3. Run `devvm setup`, once.** It asks three questions and writes the answers to
`~/.config/devvm/site.env`:

- *The folder for the machines' disks.* It offers `/var/lib/libvirt/images/devvm`, which
  your account cannot create. Press Enter and answer the two questions below; setup then
  stops, has written nothing, and prints a line starting with `sudo install -d` that
  creates the folder for you. Run that line, then `devvm setup` again, and give the same
  three answers. The question's own text asks for about 100 GB of free space per machine.
- *The public key that may log in.* It offers the first one it finds in `~/.ssh`. Press
  Enter.
- *"Make VMs agent machines by default? [Y/n]"* **Answer `n`.** An agent machine is a
  stricter kind that is not made from the folder you stand in: it clones its work from a
  Git server itself ([Which kind of machine](#which-kind-of-machine)). Enter means yes
  as long as setup has written nothing, so also on the second run, and `devvm create`
  then refuses in your repository and names `devvm create --no-agent`. To change the
  answer later, run `devvm setup` again.

A setup that is complete ends with the line "in a git checkout of your project, run:
devvm create".

**4. Make the machine.** In your repository's folder:

```
devvm create
```

It shows the size of the machine (8 processor cores, 16384 MB of memory and an 80 GB disk
unless your settings say otherwise) and asks for each value: Enter keeps it, a number
changes it. The offered sizes do not look at what the computer has; on a small one, type
smaller numbers. Then it asks once whether to make the machine; Enter says yes. It says
which folders it shares and whether they are writable: by default your repository's
folder, writable for every program in the machine, the agent included
([What devvm does not protect](#what-devvm-does-not-protect) says what follows from
that). It downloads Debian 13, starts the machine and waits until the system inside has installed
its packages, which devvm's own message calls "usually a few minutes". It ends with
`<name> is ready, with snapshot "clean" to return to` and the next commands. (A snapshot
is the machine's saved state. On a workstation with Ubuntu 24.04, `create` cannot take
one while a folder is shared; it says so, with the three commands that take it.)

If Docker is installed and your account is not in Docker's group, `create` refuses also
for a virtual machine: it cannot check that Docker holds no machine of the same name.
Its message names two ways on: joining Docker's group, which it calls as good as root on
the computer, or a `DEVVM_CONTAINER_TOOLS` line for `site.env` that leaves Docker out of
devvm.

**5. Put Claude Code in.**

```
devvm setup-dev
```

By default it installs more than Claude Code: it copies your git name and e-mail address,
and installs Claude Code, the kaizen plugin, Matt Pocock's skills, OpenSpec with Node.js,
and tools for terminal screenshots, and says the list before it starts. It ends with the
next commands, among them `devvm snapshot dev`. For the git
identity and Claude Code alone:

```
devvm setup-dev --parts git,claude
```

**6. Log in and start the agent.**

```
devvm ssh
claude
```

The shell starts in your repository, at `/workspaces/<folder>`. Claude Code asks you to
log in on its first start in a new machine. A token file named once in `site.env` spares
that for every later machine; anything running in the machine can then use the token
([Development with Claude Code](docs/claude-code.md)).

**7. Go back, or remove it.**

```
devvm reset        # return the machine to "clean"; lists unpushed work and asks, if it finds any
devvm destroy      # remove the machine, its disk and snapshots; asks first
```

`reset` returns the machine's own disk, not the shared folder: your repository's files
are the workstation's and stay as they are. "clean" was taken before `setup-dev`, so a
reset to it removes Claude Code too; `devvm snapshot dev` after `setup-dev`, and later
`devvm reset dev`, keeps it.

Without the virtualisation packages, on a computer that has Podman or Docker, `devvm
setup` offers a folder in your home folder instead and ends with the `devvm create`
line for a container: see [Machines in containers](docs/containers.md).

## Everyday use

`devvm ls` lists every machine devvm can see on the computer, virtual machines and
containers in one table, and marks the one of the current checkout with `*`. A sketch of
its form, not recorded output:

```
  VM                           BACKEND  STATE      IP                 USED  SNAPSHOTS
* myproject-main               libvirt  running    192.0.2.10         3.1G  clean, dev
  myproject-fix-login          libvirt  shut off   -                  2.4G  clean
```

A machine made in a checkout is named after the repository and the branch, and every
command acts on the machine of the current checkout unless `-n NAME` names another:
`devvm -n myproject-fix-login start`. So nobody has to pick their machine out of a list
of ids.

| Command | What it does | Which machines |
|---|---|---|
| `devvm stop`, `devvm start` | shut the machine down; boot it and wait until it can be logged in to | all |
| `devvm save` | write the running machine to disk and stop it, which frees its memory and processors; `start` brings it back with its running programs | virtual machines |
| `devvm snapshot NAME` | save the machine's state under a name; `snapshot -l` lists them | virtual machines |
| `devvm snapshot -u NAME` | bring a snapshot that was taken too early up to the machine's current state | virtual machines |
| `devvm reset [NAME]` | return to a snapshot ("clean" unless named), after listing changed files and commits in the machine that are on no server; it asks if it found any, or could not look | virtual machines |
| `devvm cp SRC :DEST`, `devvm cp :SRC DEST` | copy a file or folder into or out of the machine; `:` marks the path in the machine | all |
| `devvm status` | show the machine's state, size, shared folders and snapshots | all |
| `devvm destroy` | remove the machine | all |

A container refuses `save`, `snapshot` and `reset` in one line that names what to do
instead.

**One machine per branch.** Each branch or git worktree (a second folder of the same
repository, on another branch) gets a machine of its own (a virtual machine with its own
disk and snapshots), so an agent can work on one branch while the tests of another run. A machine
also lives as long as wanted: `devvm use NAME` keeps one machine for a checkout across
branches, and `devvm use --clear` returns to the branch's. See
[VM names: one per branch or worktree by default](docs/usage.md#vm-names-one-per-branch-or-worktree-by-default)
and [Long-lived VMs](docs/usage.md#long-lived-vms).

**Reaching a service in the machine.** `devvm ip` prints the machine's address; `devvm
ssh -L 8080:localhost:8080` forwards a port of the machine to the workstation, as `ssh`
does.

`devvm --help` lists every command.

## Which kind of machine

Four choices are made when a machine is created. Each has a default that fits the basic
case; a machine keeps its kind for its life.

**A virtual machine or a container.**

| | Virtual machine (the default) | Container: `devvm create --backend podman` or `--backend docker` |
|---|---|---|
| Separation | a kernel (the operating system's core) of its own | shares the workstation's kernel |
| Snapshots, `reset`, `save` | yes | no |
| Docker inside the machine | yes | no |
| The computer's NVIDIA GPUs | not offered | `--gpu` gives them to the container; it needs the NVIDIA Container Toolkit on the computer |
| A writable shared checkout | yes | with rootless Podman (Podman run by an ordinary user, the usual way); refused with an ordinary Docker installation |
| Needs on the workstation | the virtualisation packages and the group `libvirt` | Podman, without any group; or Docker and its group |

The author's reasons for each: a virtual machine when the work needs another kernel,
full root rights, or a test environment that behaves like a computer of its own; a
container to go easy on memory, to use the GPU without taking it from the computer's
other users, or where the person has no special group or root rights. On the last, the
author is not sure how far the rootless way reaches; Podman itself has to be installed
with administrator rights, with entries for the account in `/etc/subuid` and
`/etc/subgid` ([Prerequisites](docs/install.md#prerequisites)). The author counts the
list for containers as not yet complete. The repository's tests exercise `--gpu` with stand-ins, not with real
hardware. Details: [Machines in containers](docs/containers.md).

**The system inside.** Debian 13 by default; `devvm create --image ubuntu:24.04` chooses
another by a short name: `debian:13`, `ubuntu:22.04`, `ubuntu:24.04`, `ubuntu:26.04`,
`rocky:9`, `rocky:10`. For a virtual machine each name is a dated build of the
distribution's image, and devvm compares its checksum; a container starts from the
distribution's container image, which its publisher keeps updating. Packages are
installed from the distribution's current repositories at `create`, so two machines made
on different days are not identical. `devvm images` lists the names. Details:
[The guest's image](docs/configuration.md#the-guests-image).

**How the work gets in.**

| | What it does | How to choose it |
|---|---|---|
| Shared checkout (the default) | The checkout is in the machine at `/workspaces/<folder>`, writable. Edits on either side are the same files, commits made in the machine are commits in the workstation's repository, and git worktrees work inside as outside. | nothing to do |
| Not shared | The machine gets a repository of its own with the first `devvm push`, which sends a branch in; `devvm fetch` brings the machine's branches back as `<machine>/*`, to be looked at before they are merged. Other folders named in the setting `DEVVM_MOUNTS` are still shared. | `DEVVM_SHARE_WORKSPACE=0 devvm create` |
| From a remote | No checkout on the workstation is involved: the machine clones the repository from a Git server itself. Before the repository's `.devvm/` set-up folder runs on the workstation, devvm shows where it comes from and what it holds, and asks. | `devvm -n NAME create --from REMOTE` |

Details: [Shared folders](docs/shared-folders.md),
[Without a shared checkout: push and fetch](docs/shared-folders.md#without-a-shared-checkout-push-and-fetch),
[A VM from a remote](docs/remote.md).

**An ordinary machine or an agent machine.** An ordinary machine is what the steps above
make. An agent machine, `devvm -n NAME create --agent --from REMOTE`, is for an agent
that works and pushes by itself: it gets no shared folder, no forwarded SSH agent, none
of the person's git identity and no shared Claude token, and it clones its work from a
Git server. The person's public SSH key still goes in, so that they can log in. In an
agent machine `setup-dev` installs nothing of its own: it runs the set-up that the
person's settings name, and passes a Claude token in only if one is named with
`--claude-token-file`. Details:
[Agent machines](docs/agent-machines.md).

## What devvm does not protect

- **The shared checkout.** With the default, a program in the machine can change or
  delete the checkout's files, also ones the workstation runs later: git hooks, the
  project's `.devvm/` folder, a Makefile. In a git worktree the main repository's git
  directory is shared writable as well. What helps: a commit before the agent starts,
  reading what changed in such files before they run on the workstation, or a machine
  without a shared checkout.
- **The network.** devvm does not limit it: a machine reaches what the workstation's
  network lets it reach.
- **Machines of other people.** A name carries no user. On a computer where colleagues
  use the same libvirt or the same Docker, `devvm ls` lists their machines too, `-n NAME` acts on any of
  them, and two people with the same repository and branch get the same name. Look at
  `devvm ls` before using `-n`.
- **A container shares the workstation's kernel**, and with an ordinary Docker
  installation Docker's service runs as root. A virtual machine has a kernel of its own.
- **Shared folders served as root on some systems.** devvm serves each shared folder as
  the person, so that what a program running as root in the machine writes there belongs
  to the person, and a file it marks to run with root's rights does not get them on the
  workstation. This needs virtiofsd (the program that serves the folder) in version 1.13
  or later and devvm run from the person's account, also with `sudo`, not from root's
  own. Elsewhere, on Ubuntu 22.04 and 24.04 for example,
  devvm warns at `create` and `start` and names the ways around it
  ([Shared folders](docs/shared-folders.md)).
- **SSH agent forwarding** stays off: `devvm ssh -A` is refused unless `site.env` allows
  it, and into an agent machine in any case. While a connection with a forwarded agent is
  open, every program in the machine could use the person's keys through it.
- **A project's `.devvm/` folder** runs on the workstation and in the machine without a
  question when devvm is used in a checkout, as a Makefile would: whoever runs devvm in
  a checkout runs what that folder holds. devvm asks only for a machine made from a
  remote.
- **What `reset` does not list:** files outside git repositories, files that git
  ignores, and repositories anywhere but directly in the machine's home folder. `reset`
  names none of them: when it lists other work, one general line says that everything
  else changed since the snapshot is lost as well, and when it finds nothing, it does
  not ask.

devvm is not an implementation of the devcontainer specification: it reads no
`devcontainer.json` and takes over only some of its conventions. It runs on Linux only,
and makes machines on the computer it runs on, not on other computers or in a cloud.

## For a project and its tests

A project can carry the definition of its machines in a folder `.devvm/` of the
repository: settings such as size, system and packages (`config.env`), a script that
runs once in each new machine (`provision.sh`), and commands of its own (`commands.sh`).
Colleagues' machines then start from the same definition: a project's `config.env` wins
over a person's `site.env`, except for the limits below and the lines only `site.env`
sets, and the environment of one command wins over both. `devvm init` writes a first `config.env`. See
[Project configuration](docs/configuration.md#project-configuration).

`devvm test` runs the project's tests from a known state: it resets the virtual machine
to "clean", runs the command named in `DEVVM_TEST_COMMAND` in the checkout and exits with
its status. In a container, and in a machine made from a remote, it runs only with
`--no-reset`. See
[Test runs](docs/usage.md#test-runs).

`DEVVM_MAX_VCPUS`, `DEVVM_MAX_RAM_MB` and `DEVVM_MAX_DISK_GB` in a person's `site.env`
keep a project's file from making a larger machine than that person allows. They hold
for that person's commands, not for everyone on a shared computer. See
[Configuration](docs/configuration.md#configuration).

## Where the rest is

devvm's messages name sections "in the README", such as `README, "Machines in
containers"`. Those sections are now the documents below, under the same titles.

| Section | Document |
|---|---|
| Prerequisites | [docs/install.md](docs/install.md#prerequisites) |
| Installation | [docs/install.md](docs/install.md#installation) |
| Upgrading from the version in the data management system repository | [docs/install.md](docs/install.md#upgrading-from-the-version-in-the-data-management-system-repository) |
| Configuration | [docs/configuration.md](docs/configuration.md#configuration) |
| The guest's image | [docs/configuration.md](docs/configuration.md#the-guests-image) |
| Project configuration | [docs/configuration.md](docs/configuration.md#project-configuration) |
| Usage | [docs/usage.md](docs/usage.md#usage) |
| VM names: one per branch or worktree by default | [docs/usage.md](docs/usage.md#vm-names-one-per-branch-or-worktree-by-default) |
| Long-lived VMs | [docs/usage.md](docs/usage.md#long-lived-vms) |
| Copying files | [docs/usage.md](docs/usage.md#copying-files) |
| Test runs | [docs/usage.md](docs/usage.md#test-runs) |
| Shared folders, with "Shared folders are served as you" | [docs/shared-folders.md](docs/shared-folders.md#shared-folders) |
| Without a shared checkout: push and fetch | [docs/shared-folders.md](docs/shared-folders.md#without-a-shared-checkout-push-and-fetch) |
| A VM from a remote | [docs/remote.md](docs/remote.md) |
| Machines in containers | [docs/containers.md](docs/containers.md) |
| Agent machines | [docs/agent-machines.md](docs/agent-machines.md) |
| Development with Claude Code | [docs/claude-code.md](docs/claude-code.md) |
| Developing devvm | [docs/developing.md](docs/developing.md) |

`devvm --help` prints every command with its options.

## Help, development, licence

Problems and questions go to the repository's
[issues on GitHub](https://github.com/modama-rdm/devvm/issues).

devvm is one Bash script with unit tests and end-to-end tests that make real machines;
how to run them is in [Developing devvm](docs/developing.md).

The licence is MIT: see [LICENSE](LICENSE).
