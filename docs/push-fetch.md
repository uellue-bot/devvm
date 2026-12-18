# Without a shared checkout: push and fetch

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
`devvm ssh` still does not, and an agent machine (see
[Agent machines](agent-machines.md)) never gets one. Port forwardings (`-L`, `-R`, and such lines in your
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

