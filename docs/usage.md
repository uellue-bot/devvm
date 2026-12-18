# devvm: the commands in detail

Part of the reference of [devvm](../README.md).

## Usage

```
devvm ls          # every machine on this host; * marks the one of this checkout
devvm create      # download and verify the base image, create and boot the VM, wait for
                  # cloud-init and the project's provisioning, snapshot "clean"
devvm ssh         # log in
devvm reset       # revert to "clean"; lists unpushed work in the VM first and asks, -y in scripts
devvm destroy     # remove VM, disk and snapshots; asks first, -y in scripts
```

`create` reports what it waits for and prints the next steps, for interactive work and
for test runs. `create --no-wait` returns once the VM is booting; then `devvm wait` and
`devvm snapshot` complete it. If your SSH key has a passphrase and is not loaded in
ssh-agent, `wait` asks for it once; `ssh-add` avoids the prompts of later commands.

`devvm` without arguments lists all commands, including those of the project. The VM
sits on libvirt's NAT network. Ports are reachable from the host at the VM's address
(`devvm ip`), or via SSH port forwarding (`devvm ssh -L 8080:localhost:8080`).

Snapshots: `devvm snapshot NAME` creates one (default name "clean"; an existing name is
refused), `snapshot -u NAME` brings an existing one up to the VM's current state,
`snapshot -l` lists them with their creation time, `snapshot -d NAME...` deletes
them. `devvm ls` shows the snapshot names per VM. Where QEMU cannot take a live
snapshot of a VM with a shared folder (Ubuntu 24.04, see "Prerequisites"), `snapshot`
refuses, with the commands to take it while the VM is off (`stop`, `snapshot NAME`,
`start`); `create` then leaves the VM without "clean" and says so.

`start` boots a stopped VM and waits until SSH answers; `stop` shuts it down and waits
until it is off. `save` writes the VM's state (memory and devices) to disk and stops it,
which frees its RAM and CPUs and survives a host reboot; `start` restores it, with
running processes, and sets the guest clock. The saved state takes up to the VM's RAM
size in libvirt's directory on the host (`/var/lib/libvirt/qemu/save`); `reset`
discards it. `start` also continues a paused VM (`virsh suspend`, or libvirt pausing
it, for instance on a full disk). The words are libvirt's: its `suspend` pauses in RAM.
`status` shows state, IP, size, workspace and snapshots (`-v` adds libvirt's details).
`devvm --help` prints the commands, also outside a git repository. Commands that take no arguments refuse them, and
commands on a VM that does not exist say so.

`reset` also sets the VM's clock, which otherwise resumes at the time of the snapshot.
A snapshot taken while the VM was off holds no running state: `reset` to it boots the
VM and waits until SSH answers, as `start` does.
It reverts the VM's disk, including volumes, but not shared folders: they are the host's
files.

## VM names: one per branch or worktree by default

A VM lives until you destroy it: for an afternoon, or for months across many branches.
What devvm makes easy is creating, resetting and removing them, so that a separate VM
for an experiment or a parallel branch costs little. Only the default name follows the
branch; how long a VM lives is up to you.

The VM name defaults to `<DEVVM_VM_PREFIX><branch>` of the current checkout (characters
other than letters and digits become `-`, so `feature/x` gives `myproject-feature-x`; on
a detached HEAD pass `-n`). `DEVVM_VM_PREFIX` defaults to the repository name and a `-`.
Everything is keyed on that name: the disk and snapshots, the SSH host key file, the
`<name>/*` refs that `fetch` creates on the host. So to work on two things in parallel,
give each its own worktree and run `devvm` from there; each VM shares its worktree:

```
git worktree add -b feature-a ../myproject-feature-a origin/master
cd ../myproject-feature-a
devvm create                                   # VM myproject-feature-a
```

The VMs have different addresses on the NAT network, so the published ports of their
services do not collide. `devvm -n VM ...` addresses any other VM; `devvm use VM` sets
the VM of a checkout (next section), and `DEVVM_VM_NAME=VM` in the environment that of
a shell or script. `devvm destroy` removes a VM when you are done with it; the base
image is shared and stays.

### Long-lived VMs

A VM with a shared checkout is tied to the checkout's folder, not to a branch: after a
`git switch` in that folder, the VM sees the files of the new branch, and its
installed tools, containers, volumes and Claude Code login stay. What changes is the
default name: on the new branch, `devvm` looks for a VM named after it, says that there
is none, and offers to create one or to keep the existing one with `devvm use`:

```
git switch -c feature-b             # in the checkout whose VM is myproject-feature-a
devvm use myproject-feature-a       # this checkout keeps that VM, on any branch
devvm status                        # VM: myproject-feature-a (set with devvm use)
```

For a VM meant to live long from the start, give it a name that is not a branch:
`devvm use myproject-dev`, then `devvm create`. `devvm use` without a name shows the
checkout's VM, `devvm use --clear` returns to the one named after the branch. The name
is kept in the checkout's git directory (`.git/devvm-vm`, in a linked worktree
`.git/worktrees/<name>/devvm-vm`): per worktree, never committed, and removed with the
worktree. `-n` and `DEVVM_VM_NAME` in the environment take precedence over it. Not in
`.devvm/config.env`: that file belongs to the project, and every checkout would share
the VM.

For a VM that lives long:

- `devvm snapshot -u clean` (or another name) records a state worth returning to, for
  instance after installing tools; `reset` returns to it.
- `devvm save` frees its RAM and CPUs between sessions, with its running processes
  kept for the next `start`; `stop` shuts it down.
- What `create` sets up stays as it was then: packages, `provision.sh`, mounts and
  size. Later changes to those in `.devvm/` reach the VM by hand or through a new VM;
  the project's commands and `DEVVM_TEST_COMMAND` apply on every call.

## Without a shared checkout: push and fetch

A VM created with `DEVVM_SHARE_WORKSPACE=0` shares no folders with the host (unless
`DEVVM_MOUNTS` lists some), for instance a test VM on a fixed commit. The host
repository pushes to and fetches from the checkout `~/<DEVVM_VM_REPO>` in the VM over
SSH (`DEVVM_VM_REPO` defaults to the repository name):

```
devvm push                        # the branch checked out here -> same branch in the VM
devvm push origin/master          # after git fetch: upstream master -> branch master
devvm push --force                # after an amend or rebase here: overwrite the VM's branch
devvm fetch                       # VM branches -> <vm-name>/* on the host
git push origin myproject-feature-a/my-feature:my-feature   # on the host, then open the MR
```

The first push creates the checkout on that branch and initialises the submodules from
their URLs. Later pushes of other branches only create them; check them out in the VM
as usual. Pushing to the branch that is checked out in the VM updates its working tree
if that is clean, and is refused otherwise; a push that is not a fast-forward is refused
as well, and devvm then names `devvm fetch`: fetch the VM's commits, merge or rebase,
push again. `push --force` overwrites the VM's branch instead, as `git push --force`
does; commits that were only there stay in the reflog of the VM's checkout
(`git reflog BRANCH` in the VM). `fetch` before the first push says that the VM has no checkout yet.

SSH to the VM is verified, not trust-on-first-use: `create` generates an ed25519 host
key in `DEVVM_POOL_DIR` and hands it to cloud-init, and all connections check against it
(`StrictHostKeyChecking=yes`). The key is kept when a VM is destroyed, so a VM
re-created under the same name has the same identity; delete
`DEVVM_POOL_DIR/<vm>.hostkey*` to rotate it.

Why not SSH agent forwarding (`ssh -A`), in either mode? While a forwarded session is
open, every process of the VM user can use the agent socket, including a Claude Code
session in another terminal, and with it push anywhere your key may push. Pushing
upstream from the host keeps the decision about what reaches upstream with you.

devvm enforces this. Every connection it makes (`ssh`, `wait`, `push`, `fetch` and the
rest) sets `ForwardAgent=no`, `ForwardX11=no` and `PermitLocalCommand=no` first, so a
`ForwardAgent yes` in your `~/.ssh/config` does not reach a VM. Every connection also sets
`ControlMaster=no` and `ControlPath=none`: connection sharing in your configuration is
not used for the VMs, so a `devvm ssh ... tail -f` in another terminal cannot hold up
`create`. A `ForwardAgent` with a
socket path or a variable name there (`ForwardAgent $SSH_AUTH_SOCK`) would win over
devvm's option, so devvm asks `ssh -G` before each connection and refuses it, naming the
line; change it to `no` or limit it to other hosts. `devvm ssh -X`, `-Y` and
`-A` are refused; to allow `-A` on this workstation, add the line
`DEVVM_SSH_FORWARD_AGENT=1` to `~/.config/devvm/site.env` (a project's `config.env` or
the environment do not count). `devvm ssh -A` then forwards, with a warning; a plain
`devvm ssh` still does not, and an agent machine (below) never gets one. Port forwardings (`-L`, `-R`, and such lines in your
`~/.ssh/config`) are left as they are: a `RemoteForward` there still gives a VM a way
to a port of your workstation, and forwarding a Unix socket
(`devvm ssh -R /tmp/a.sock:$SSH_AUTH_SOCK`) does what `-A` does and is not refused, so
the refusal of `-A` is no more than that. devvm guards its own connections only: your own
`ssh` to the VM's address takes whatever your configuration says, and that is accepted
(the owner, 2026-12-03). `-K` (GSSAPI delegation) is not covered either. The line in `site.env` is read from the file of your
account; a `HOME` set to a folder with another `site.env`, or an exported shell function
in your own environment that changes what `ssh` does, is your own doing and is
accepted. A plain assignment of the line in a project's `commands.sh` stops devvm, but
`commands.sh` is code that devvm runs and can do anything else, such as define its own
`ssh`.

Try it: `devvm ssh -A true` is refused, and with `ForwardAgent yes` for all hosts in
your `~/.ssh/config` and an agent running, `devvm ssh 'echo ${SSH_AUTH_SOCK:-none}'`
prints `none`.

## Copying files

`devvm cp` copies one file or folder out of a VM or into it, as `docker cp` does, over
the same verified SSH connection as every other command:

```
devvm cp :report.md ./report.md        # out of this checkout's VM, from ~/report.md there
devvm cp ./paper.pdf :docs             # into the VM: ~/docs/paper.pdf, if docs is a folder
devvm cp :results/. ./results          # the folder's contents, merged into ./results
devvm cp myproject-main:/tmp/log .     # another VM, by name (the same as -n NAME)
```

The rules are docker's: a file to a path that does not exist is written under that
name, onto a file replaces it, into a folder lands in it under its own name; a folder
to a path that does not exist is created there, into a folder lands in it under its own
name, and `FOLDER/.` copies its contents. A destination ending in `/` must be a folder,
unless a folder is copied. Parent folders are not created. Folders go with everything in
them, modes are kept (except setuid and setgid bits, and under the umask of the side
that receives the copy; out of a VM, a folder that exists already keeps its own mode),
and a link is copied as a link. A local path that contains a colon
is written with `./` or as an absolute path.

`cp` takes no options: there is no `-r` or `-a`, because folders are always copied with
everything in them, as they are; a local path that starts with `-` is written `./-x`.
Copying from one VM to another is not offered: copy out to the workstation, then in. On
the VM's side no shell expands the path: `~` and wildcards are taken as they are, so
type `:docs` for `~/docs`, and copy a folder, or `FOLDER/.`, instead of `*.md`.

What differs from `docker cp`:

| docker cp | devvm cp |
|---|---|
| `CONTAINER:PATH` | `VM:PATH`, or `:PATH` for the VM devvm acts on (this checkout's, or `-n`'s) |
| a path in the container is relative to `/` | a relative path in the VM is relative to the VM user's home folder (not to the workspace, where `devvm ssh` starts) |
| the container may be stopped | the VM must be running; one that is off, saved or paused is refused |
| copies out of the container belong to you, into it to root | out of the VM to you, into it to the VM user |
| `-a`, `-L`, `-q`, `-` (a tar stream) | not offered; for a stream: `devvm ssh 'tar -C DIR -cf - .' > x.tar` |
| a link in the destination: follows it if it is the destination itself, refuses to put a folder in its place, replaces it by a file | into a VM, as docker: the VM's links are followed or replaced; out of a VM: stops at each of them, see below |

A relative path in the VM starts at the VM user's home folder, not at the workspace:
after `devvm ssh 'cd out && ls'`, the same folder is `:out`, and a file in the workspace
is `:/workspaces/<folder name>/file`.

Into a VM, a link already at the destination is the VM's own and is treated as docker
treats it: a destination that is a link to a folder is followed (`devvm cp ./a.txt :d`
writes into the folder `d` leads to), a file takes the place of a link of the same name
(the link is replaced, not written through), and a folder that would take the place of a
link stops `cp` with cp's message. A file in the destination that is read-only or a hard
link is replaced as well, not written into.

Links whose target lies outside are treated as docker treats them, in both directions: a
relative link that leads out of the folder the copy goes into (`../../elsewhere`, also
as the copied entry itself) stops `cp`, which names it and writes nothing; an absolute
link (`/etc/passwd`), and a relative one that leads out of the copied folder but stays in
the folder it goes into, is copied as a link, never followed, and `cp` names it in its
output. Such a link can replace a file of yours of the same name.

Out of a VM, what arrives is written by the VM, so `cp` is careful with it. It unpacks
the copy into a new empty folder (`.devvm-cp.XXXXXX`, next to what it writes, removed
afterwards) as you, never as root, and checks it before anything is written to the
destination. It stops, names the entry and writes nothing if the VM sent something other
than what was asked for, if something in it is not a file, a folder or a link (a FIFO,
a device), if something in it cannot be read (its mode lacks `r`, or `x` for a folder),
if a file meets a folder of the same name in the destination or the other way round, or
if a place it would write to is a link that already lies in the destination: an earlier copy out of the VM can have left a link such as
`./x/d -> ../elsewhere`, and the next `devvm cp :out/. ./x` would otherwise write
through it. A link from the VM replaces a link of the same name and is not followed. A
destination that is itself a link stops `cp` too, however it is typed (`x/d`, `x/d/`,
`x/d/.`); type the folder it leads to if you mean that one. The parts of the destination
before its last are yours and are followed, links included: with `x/d` a link,
`devvm cp :out/. x/d/sub` writes where `x/d` leads, also when an earlier copy out of the
VM left that link. So look at a folder an earlier copy filled before you type a path
through it. Names from the VM are printed with printable ASCII only.

Try it: `devvm ssh 'mkdir ~/out && ln -s ../elsewhere ~/out/d'`, then
`devvm cp :out ./x` copies the link. Then
`devvm ssh 'rm ~/out/d && mkdir ~/out/d && touch ~/out/d/f'`, and `devvm cp :out/. ./x`
stops and names `./x/d`.

What `cp` does not check: what the copied files are. A copy out of a VM is data the VM
wrote; mind where you put it and what opens or runs it there (a script, a git hook in
`.git/`, a `.devvm/` folder). Do not copy out of a VM into a folder that VM shares
(`DEVVM_MOUNTS`, the shared checkout): the VM can change it between the check and the
copy. `cp` sets no limit on size or time: only the free space of the disk bounds a copy,
and a VM can send as much as that disk takes, twice for a while (the new folder and the
destination). A file from a VM can also claim any size: a stream of 10 KB can leave a
sparse file of 1 TB apparent size, which takes little space until something reads or
copies it in full.

## Test runs

`devvm test` runs the project's tests in its VM, from the clean snapshot. Configure the
command once, in `.devvm/config.env`:

```
DEVVM_TEST_COMMAND="uv run pytest"
```

```
devvm test                        # reset to "clean" (asks first if the VM holds unpushed
                                  # work, see "reset"), run the tests in the checkout
devvm test -y ...                 # without the question; -y after -- goes to the tests
devvm test -k slow tests/unit     # arguments are passed on, quoted as given
devvm test --no-reset ...         # without the reset, for quick iterations
devvm test --snapshot dev ...     # from another snapshot
devvm test --no-reset -- --x      # after --, devvm's own options go to the tests
```

For a VM without a shared checkout, `test` always pushes the branch first, also with
`--no-reset`, so that the tests run the code as it is on the host; a rejected push stops
the run.

`DEVVM_TEST_COMMAND` is a shell command; it runs in the checkout in the VM, in a login
shell, so the `PATH` is that of an interactive `devvm ssh` (e.g. with `~/.local/bin`
from provisioning), unlike `devvm ssh CMD` before `setup-dev`. `devvm test` exits with the command's status, for use in scripts and CI.

With a shared checkout, the tests see the working tree of the host, uncommitted changes
included. In a VM created with `DEVVM_SHARE_WORKSPACE=0`, `devvm test` first pushes the
branch checked out on the host (as `devvm push`) and runs the tests in
`~/<DEVVM_VM_REPO>`.

A project that defines its own `project_cmd_test` in `.devvm/commands.sh` keeps it:
`devvm test` then calls that function with all arguments instead.

