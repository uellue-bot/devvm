# devvm: agent machines

Part of the documentation of [devvm](../README.md). This text was moved here from the README, with its links adjusted and two corrections; where it names another section in quotes ("Agent machines", "Usage"), the README lists under "Where the rest is" which file holds it.

## Agent machines

An agent machine is a VM in which a coding agent works with `sudo`, and which holds
nothing of yours: no folder of this workstation, no forwarded SSH agent, no git identity
and no Claude token but the one you name for it. It is made from a remote, never from a
checkout:

```
devvm -n agent-1 create --agent --from https://github.com/me/project
```

`create --agent` without `--from` stops before it makes anything; so does `create` with
both `--agent` and `--no-agent`. `DEVVM_AGENT_DEFAULT=1` in `site.env` (`devvm setup`
asks for it) makes `--agent` the default of `create --from`, and `create` without
`--from` then stops and names `--no-agent`, which makes an ordinary VM. Only `site.env`
counts for this line, not a project's `config.env` or the environment.

What an agent machine is, is decided once: `create` writes a mark into the VM's libvirt
metadata on this workstation, where nothing in the VM reaches it, before the snapshot
`clean`, so `reset` keeps it. Every later command reads the mark first, before any
project file, and goes by it whatever `site.env`, the current folder or the environment
say then; no option changes it. If the mark cannot be written, `create` removes the VM,
its disk and its host key, and says that no VM was left behind; this also happens when
`create` is interrupted before the mark is written. A VM made as an agent machine that
still runs without the mark (`create` was killed, or could not remove it) is not used as
an ordinary VM: `status` says so, `destroy` removes it, and every other command stops. If
libvirt cannot say whether a VM is marked, the command stops instead of treating it as an
ordinary VM; if libvirt does not answer at all when the command starts, its VMs are not
seen for the whole command, which then stops with "No VM".

An agent machine can be a container (`create --agent --backend podman --from ...`, or
`docker`; see [Machines in containers](containers.md)). Its mark is the label
`devvm.agent=1`, set when the container is made; a container's labels cannot be changed
afterwards. It shares no folder, as a VM does not. What a container does not give you: it
shares the host's kernel, so a flaw in the kernel reachable from inside is a way out to
the host, which a VM's own kernel would stop. With Docker, the daemon that makes and runs
the container is root on the host: whoever can talk to it (the group `docker`) can
become root. Prefer a VM for an agent whose mistakes must not reach the host; take a
container where KVM is not available or a VM is too heavy.

For an agent machine:

- `create` shares no folder, whatever `DEVVM_SHARE_WORKSPACE` says, and stops on a
  `type=bind` entry of `DEVVM_MOUNTS`, naming it (volumes are fine); it prints that the
  VM shares no folder with the host because it is an agent machine.
- `create` copies no git identity into the VM.
- `devvm ssh -A` is refused, also where `DEVVM_SSH_FORWARD_AGENT=1` allows it for other
  VMs.
- No command reads the current folder's `.devvm/`: only the definition stored for the
  VM (see "A VM from a remote"). A checkout whose settings or branch name an agent machine
  is told to address it with `-n`.
- `destroy` also removes the VM's host key, so that a machine made again under the same
  name gets a new one; `create` never takes a host key left by an earlier VM of that
  name. The file `DEVVM_POOL_DIR/<vm>.create.lock` stays in the pool after `destroy`; it
  is harmless: a running `create` of that name holds it, which is why `destroy` does not
  remove it. Likewise `DEVVM_POOL_DIR/virt-install.lock`: creates run at once, but
  their `virt-install` steps one after the other, since two at once fail in libvirt's
  pool `boot-scratch`.

What holds against a project's files: a plain assignment in the stored definition or a
checkout's `.devvm/` (`config.env`, `commands.sh`) cannot change the mark, its
namespace (`META_URI`), or a line that counts from `site.env` alone
(`DEVVM_SSH_FORWARD_AGENT`, `DEVVM_AGENT_*`, `DEVVM_ENROL_*`, the shared token's line);
devvm stops with bash's "readonly variable" error instead, or, for the mark in
`config.env`, does not use the value. `DEVVM_LIBVIRT_URI` in `config.env` does choose
the libvirt: devvm reads the mark in that libvirt, refuses a VM that is marked there
but not in the libvirt of `site.env` (or the reverse), and acts on that libvirt alone;
`commands.sh` cannot change it. What does not hold: such a file is shell code that runs in devvm on this
workstation and can do anything there, for example define its own `virsh`; the guard for
the stored definition is the question of `create --from` about its content.

**setup-dev on an agent machine** runs your site's enrolment in it instead of devvm's own
installs: devvm copies no git identity, installs nothing itself and prints no hint about
Claude; the enrolment's own last lines say what comes next. A site names its enrolment
in `~/.config/devvm/site.env` or on the command line of `setup-dev`, and only there (the
environment and a project's `config.env` do not count, and `setup-dev` says that it
ignored such a line):

```
DEVVM_ENROL_REMOTE=https://github.com/me/site-enrolment   # a Git remote
DEVVM_ENROL_COMMIT=<40 hexadecimal digits>                 # the full commit id, no branch or tag
DEVVM_ENROL_SCRIPT=bin/enrol                               # an executable file in that commit
DEVVM_ENROL_PARAMS=/home/me/.config/devvm/enrol-params     # optional: a file of name=value lines, no secret
```

or

```
devvm -n agent-1 setup-dev --enrol-remote https://github.com/me/site-enrolment \
    --enrol-commit <40 hexadecimal digits> --enrol-script bin/enrol \
    --enrol-params /home/me/.config/devvm/enrol-params
```

Each option wins over its line; `--enrol-params ''` names no parameter file. `setup-dev`
keeps the four values it used with the machine's stored definition, and a later
`setup-dev` of that machine takes, per value, the option, else the kept value, else the
line of `site.env`; so `devvm -n agent-1 setup-dev` after a reset runs the same
enrolment again. `devvm -n agent-1 status` shows them on the line `Enrolment:`.

`setup-dev` fetches exactly that commit on this workstation (into the pool's
`definitions.git`), runs nothing of it here, and unpacks its tree in the VM at
`/var/lib/devvm/enrolment/<commit>/`, owned by root and not writable by the VM's user;
the parameter file goes unread to `/var/lib/devvm/enrolment/params`. Then it runs, as
the VM's user, in that folder:

```
./bin/enrol --vm NAME --commit ID --checkout ~/REPOSITORY --upstream REMOTE [--params FILE] [--claude-token-stdin]
```

`--checkout` is where `create --from` clones the work repository in the VM (also when
that clone failed), `--upstream` the remote given with `--from`. A machine with further
repositories (`add-work`, below) gets one more `--checkout ~/NAME --upstream REMOTE` pair
per repository, after the first, in the order they were added. The enrolment's output
is shown as printable ASCII, and its exit status is `setup-dev`'s. `setup-dev` may run
again, at the same or another commit; the tree is then replaced. It stops before it
fetches or sends anything when one of the first three values is missing, when the commit
is not a full id, or when the script is not an executable file of that commit.

The passphrase of a key that is not loaded in ssh-agent is asked for once, at the start
of `setup-dev`; the run's later connections reuse that connection (ssh's ControlMaster),
which `setup-dev` closes when it ends. While it runs, other processes of your user could
use that connection too. Without a terminal (in a script), load the key with `ssh-add`
first.

The Claude token is per machine and named on the command. Make it on this workstation,
logged in to the Claude account the machine is to use, with `claude setup-token` (it
needs a Claude subscription and is valid for a long time), and keep it in a file only
you can read:

```
devvm -n agent-1 setup-dev --claude-token-file ~/tokens/agent-1     # mode 600
```

Without it, `setup-dev` completes the rest and says how to hand a token over; with
Werkstatt's enrolment, `werkstatt-claude` in the machine then starts no session and names
`devvm -n agent-1 setup-dev --claude-token-file FILE`.

It goes to the enrolment on standard input, never as an argument (`--claude-token-stdin`
tells it so); without the option the enrolment is run without it, and standard input is
empty. A token file that others can read is refused (`chmod 600`). The file stays on this
workstation, and `setup-dev` says so: removing it is yours. `DEVVM_CLAUDE_TOKEN_FILE`, the
token shared by every VM, is not used in an agent machine; name a file with
`--claude-token-file`, which may be that same file. `--claude-token-file` is for agent
machines only.

**Several repositories in one agent machine.** The repository named with `--from` defines
the machine (its `.devvm/` is the one stored and asked about). Further work repositories
are cloned into the running machine with `add-work`:

```
devvm -n agent-1 add-work https://github.com/me/lib [--branch BRANCH]
devvm -n agent-1 setup-dev
```

`add-work` takes the same forms of remote as `--from` and clones in the VM, as the VM's
user and without credentials, into `~/<name>`, the remote's last part without `.git`; a
name the machine already holds (the first repository's, or one added before; letters
compared without case) is refused before anything is cloned. Nothing of the added
repository's `.devvm/` is read or run. Each added repository is kept as a line `added=`
of the definition's file `source`; `status` lists it on a line `Added:`. A clone that
failed is kept as not cloned, and `add-work` with the same remote tries it again. Run
`setup-dev` afterwards, so that the enrolment knows the new checkout.
