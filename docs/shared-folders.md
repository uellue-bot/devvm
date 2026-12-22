# devvm: shared folders, and machines without one

Part of the documentation of [devvm](../README.md). This text was moved here from the README, with its links adjusted and two corrections; where it names another section in quotes ("Agent machines", "Usage"), the README lists under "Where the rest is" which file holds it.

## Shared folders

By default (`DEVVM_SHARE_WORKSPACE=1`), `create` shares the checkout of the current
directory with the VM, read-write, at `DEVVM_WORKSPACE_ROOT/<folder name>`
(`/workspaces/...`). `devvm ssh` starts there, and so does `devvm ssh CMD`, unless the
arguments begin with an ssh option (`devvm ssh -L ...`). `devvm ssh CMD` is no login
shell, so it has `~/.local/bin` on the `PATH` only after `setup-dev` (in an ordinary VM;
for an agent machine see "Agent machines"). The VM user has the uid and gid of the
host user, so files keep their owner on both sides; files that containers create as
root or other users keep those owners on the host, as with Docker on the host. Commits
made in the VM are commits in the host repository, and `push`/`fetch` are not needed.

In a linked worktree (`git worktree add`), the `.git` file names a folder in the main
repository's git directory by its absolute path on the host, for example
`gitdir: /home/me/src/project/.git/worktrees/wt`. So that git in the VM finds it,
`create` also shares the main repository's git directory with the VM, under the same
absolute path: `/home/me/src/project/.git` in the VM too.

The worktree's submodules name that directory by a relative path instead: for a
worktree `wt` next to `project` with a submodule `lib`, `lib/.git` says
`gitdir: ../../project/.git/worktrees/wt/modules/lib`, which in the VM starts from
`/workspaces/wt/lib`. So `create` also puts a symlink where that relative path leads in
the VM (`/workspaces/project/.git` for a worktree next to the main checkout), pointing
to the shared directory; it creates nothing where something exists already. git in the VM is
set up not to prune the other worktrees of the repository, whose folders it does not
see (`gc.worktreePruneExpire=never`); avoid `git worktree prune` in the VM.

Further mounts are given in `DEVVM_MOUNTS`, in the syntax of devcontainer's `mounts`,
separated by whitespace or newlines:

```
DEVVM_MOUNTS='
source=${localEnv:HOME}/datasets,target=/data,readonly
source=build,target=build,type=volume
'
```

- `type=bind` (default): a host folder, shared with virtiofs; `readonly` is enforced
  by the host. A relative source is relative to the checkout.
- `type=volume`: a folder on the VM's disk, named by `source`, mounted at the target.
  Over subfolders of the workspace, volumes keep build output, caches and container
  data in the VM: faster, not mixed with the host's builds, and with full file system
  semantics.
- A volume over a subfolder of the workspace needs its mount point in the workspace:
  with a shared checkout, `create` leaves an empty folder of that name in the checkout
  on the host.
- A relative target is relative to the workspace in the VM. `${localWorkspaceFolder}`,
  `${localWorkspaceFolderBasename}`, `${containerWorkspaceFolder}` and
  `${localEnv:VAR}` are substituted; use single quotes in `config.env`.

Before it makes anything, right after the VM's size, `create` prints each shared folder
with its path in the VM and whether the VM may write to it ("writable" or "read-only"),
or that the VM shares no folder with the host.

Mounts are set up when the VM is created; to change them, re-create it. `create` refuses
a mount whose source folder does not exist and says where `DEVVM_MOUNTS` is set. A shared
folder removed on the host later (a mount source, or the checkout itself) stays mounted
in a running VM, but empty and not writable; `status` flags it, and `start`, `reset` and
`test` refuse until the folder is back or the VM is re-created without it. libvirt
could not start the VM's virtiofsd without the folder, and a failed `reset` could leave
the VM off with an orphaned virtiofsd that blocks every later start. The share does
not support POSIX ACLs (`setfacl`) or `chattr`: virtiofsd runs without `--posix-acl`,
which its id mapping (`--translate-uid`) rules out. Put what needs them on a volume. The guest memory is shared with virtiofsd, which libvirt sets up
(`memoryBacking` memfd); live snapshots and `reset` work as without shares, given a
recent virtiofsd and QEMU: with older ones (Ubuntu 24.04's) QEMU refuses a live snapshot
of a VM with a share ("vhost-user backend lacks VHOST_USER_PROTOCOL_F_LOG_SHMFD"), and
devvm refuses it, with the commands to take it while the VM is off (see "Usage"). Debian 13, Ubuntu 26.04 and
Rocky 9 take them live.

With shared folders, the VM protects the host system, not the shared files: a
`git clean -fdx` or `rm -rf` in the VM acts on the host checkout. Commit before letting
an agent loose, or give it a worktree of its own.

The shared checkout is writable, so the VM can also change files that the host runs
later, as the user who runs them:

- `.devvm/config.env` and `.devvm/commands.sh`, which `devvm` loads on the host at every
  call;
- git hooks and git settings that name a command (`core.hooksPath`, `core.fsmonitor`,
  `core.sshCommand`), in the shared git directory, which run at the next git command on
  the host;
- whatever the project runs from its own tree on the host: a Makefile, a virtual
  environment, an editable install, a test configuration.

Code that runs in the VM, an agent that was misled or a bad dependency, can thus reach
the host through the checkout. For such work use a VM without a shared checkout
(`DEVVM_SHARE_WORKSPACE=0`, see "Without a shared checkout: push and fetch"), or read
what changed in these files before you run anything on the host.

**Shared folders are served as you.** devvm starts one `virtiofsd` per shared folder
itself, as your user, before the VM starts, and stops it after the VM stops; libvirt
connects the VM to its socket. So whatever root in the VM writes into a shared folder
belongs to you on the host: a setuid bit makes a program run as you, device nodes are
refused, and root's own files there cannot be changed. `create` says "serves them as
you", and `status` has a line per folder:

```
Share:      /home/you/src/p (writable), served as you, running (pid 4711)
Share:      /home/you/data (read-only), served as you, running (pid 4712)
```

There is nothing to run by hand: `create`, `start`, `reset` and `save` start or stop the
processes. They are not services of systemd: they keep running when you log out (as
long as logind does not kill your processes, the default). Their sockets are in the
pool beside the VM's disk, in `<pool>/<VM>.sockets/`, a folder only you can open; QEMU's
user (`libvirt-qemu`, on Rocky `qemu`) gets access to it and to the sockets with an
ACL, which is why devvm needs `setfacl` (Debian's and Ubuntu's package `acl`). So the
pool must be yours, on a local disk (not NFS or CIFS), and no other user may be able to
write to it, neither through its mode, its ACL, nor a group you share with others;
devvm says which and how to take it away. If a process ends while the VM
runs, the VM loses that folder; `status` says so, and `stop` and `start` bring it back.
A VM that libvirt starts without devvm (`virsh start`, autostart) does not come up:
start it with `devvm start`.

On hosts whose AppArmor mediates unix sockets (Ubuntu 26.04), QEMU may connect only to
sockets its profile names, and libvirt names none for the virtiofsd that devvm starts.
There `create`, `start` and `reset` stop once and print the two commands that add one
line for devvm's sockets to the profile every QEMU includes, in a file of its own for
your pool, for example:

```
sudo install -d -m 0755 /etc/apparmor.d/abstractions/libvirt-qemu.d
echo '/var/lib/libvirt/images/devvm/*.sockets/*.sock rw,' | sudo tee /etc/apparmor.d/abstractions/libvirt-qemu.d/devvm-var-lib-libvirt-images-devvm
```

What the line allows: every QEMU on the host, of any VM, may connect to every socket
of devvm's shared folders that such a line names, in this pool and in every other pool
with one, as long as the socket's own permissions let it (devvm gives them to QEMU's
user, as which every QEMU runs). It allows nothing else. Neither a rule per VM nor a
pool of its own would narrow it: every QEMU's profile includes the same abstraction, so
each gets every line, and all QEMUs run as the same user. So AppArmor does not keep VMs
apart here. What limits the reach is that virtiofsd serves one connection: once a VM's
QEMU has connected, its virtiofsd refuses every other. A VM whose QEMU is taken over
can still connect to the socket of another VM that devvm is starting (`create`,
`start`, `reset`), from the start of that VM's virtiofsd until its own QEMU connects,
and then reach that VM's shared folders; that VM's start then fails. Keep VMs that
must not reach each other on different hosts. (Under `qemu:///session` devvm serves no
folders itself: libvirt runs virtiofsd as you, and this rule does not apply.) devvm
runs no sudo itself. Where an administrator wrote a rule of their own that devvm does not recognise,
`DEVVM_APPARMOR_CHECK=0` skips the check; it is a setting like any other, usually in
`site.env`, and switched off elsewhere (a project's `config.env`, the environment) it
changes nothing but the check: QEMU is still refused without a rule. A pool whose path
holds any character other than `A-Z`, `a-z`, `0-9`, `/`, `.`, `_`, `+` and `-` (spaces,
quotes, `*`, `~`, `@`, `:`, and others) gets no printed rule.

A VM made with an earlier devvm still has libvirt's virtiofsd, as root, and `start` and
`reset` warn about its writable folders. Its next `devvm start` while it is off (or a
`reset`) switches it, and its snapshots, with one line saying so; a VM saved to disk is
switched at a later start, once it has been shut off.

**Known limitation where virtiofsd is older than 1.13 (Ubuntu 22.04 and 24.04), and for
devvm run as root itself (not through `sudo`):** libvirt runs virtiofsd as root there and cannot map the VM's ids to
yours. So root in the VM (any process with `sudo`) can create a file owned by root in a
writable shared folder, a setuid one or a device node too: whoever runs it on the host,
or a git hook that runs it, gets root. `create`, `start` and `reset` warn when such a VM
has a writable shared folder, the shared checkout included. To avoid it, make the VM
without the shared checkout (`DEVVM_SHARE_WORKSPACE=0`) and share other folders
`readonly` (root in the VM cannot write them, not even after remounting them), or use
`--backend podman` as your user (rootless), which maps root of the machine to one of
your subordinate ids. Under `qemu:///session`, libvirt runs virtiofsd as you, and devvm
does not warn.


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
