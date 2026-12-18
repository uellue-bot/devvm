# devvm: a VM from a remote

Part of the documentation of [devvm](../README.md). This text was moved here from the README, with its links adjusted and two corrections; where it names another section in quotes ("Agent machines", "Usage"), the README lists under "Where the rest is" which file holds it.

## A VM from a remote

`create --from` makes a VM from a Git remote, without a checkout on this workstation.
The VM gets its name with `-n`, and clones its work repository itself:

```
devvm -n sandbox-1 create --from https://github.com/me/project
devvm -n sandbox-2 create --from https://github.com/me/project --commit v1.2 \
    --work https://github.com/someone/project-fork --branch topic
```

- `--from REMOTE` names where the VM's definition comes from: the `.devvm/` folder of
  the remote's default branch, or of `--commit REV` (a commit id, branch or tag).
- `--work REMOTE` and `--branch BRANCH` name what the VM clones, after its provisioning
  and before the snapshot `clean`; without `--work`, the remote of `--from`, and without
  `--branch`, its default branch. The checkout is in the VM user's home folder, named
  after the last part of the work remote without `.git`: for the second example above
  `/home/dev/project-fork` (`dev` is the default `DEVVM_VM_USER`). `status` names it.
  `--branch` chooses the work branch only; the definition comes from `--commit`.
  devvm gives them to no git command on this workstation. The clone runs without
  credentials; a private work remote fails there, and `create` then says
  that the VM is ready without a checkout and prints the clone command to run in the VM
  once it has credentials.
- A remote is `https://HOST/PATH`, `ssh://[USER@]HOST/PATH`, `USER@HOST:PATH` or an
  absolute path, in letters, digits and `. _ ~ + / -`; devvm refuses other forms. A
  path works for `--from` only: the VM cannot reach a folder of this workstation, so
  with `--from PATH` give `--work` with an address the VM can reach, or `create` stops
  before it makes anything.

**The question.** A definition is shell code: `config.env` and `commands.sh` run on
this workstation, `provision.sh` in the VM. So the first time, `create --from` shows the
remote, its owner, the commit and the files of its `.devvm/` with their sizes, with the
command that prints them, and asks:

```
Trust this definition and run it on this workstation? [y/N]
```

Anything but `y` makes nothing. The answer is remembered in
`~/.config/devvm/trusted-definitions` for that remote and that content of `.devvm/`:
a later commit with the same `.devvm/` asks nothing, a changed one shows the
difference to the one you trusted and asks again, and the same content from another
remote asks too. Without a terminal, `create --from` stops before it makes anything
and names the two ways on: the same command in a terminal, or
`--trust-unread-definition`, which trusts whatever the definition holds without
showing it and remembers it as "unread". `-y` never answers the question. A commit
without a `.devvm/` has nothing to trust: `create --from` asks nothing, needs no
terminal, prints "The commit has no .devvm/: the VM gets devvm's defaults and this site's
settings." and goes on.

The question names the remote's owner as far as its address shows. When the owner is
the agent account that `DEVVM_AGENT_ACCOUNT=<login>` in `site.env` names, it also says
that agents write that repository's branches, and that the session's rules and what
counts as "from upstream" then come from it. No remote is refused for its owner.

**What the VM keeps.** The trusted `.devvm/` is stored for the VM in
`DEVVM_POOL_DIR/<vm>.definition/`, with a file `source` that names the remote, commit,
work remote and branch (a commit without `.devvm/` gives an empty definition: the
defaults and the site's settings). Every later command that addresses the VM by `-n`,
`DEVVM_VM_NAME` in the environment or `devvm use` reads its settings and commands from
there, never from the current folder; a checkout whose settings or branch name such a
VM is told to address it with `-n`. `status` shows the remote and the commit, and
`destroy` removes the stored definition. A VM keeps the definition it was made with:
for a changed `.devvm/`, make a new VM.

Such a VM shares nothing: `push` and `fetch` refuse, since it clones and pushes by
itself, and `test` runs only with `--no-reset` (after a reset, no push from here
would bring its checkout up to date). A mount source relative to a checkout is an
error.

What the question does not protect against: a definition trusted without reading it
(`--trust-unread-definition`, or a quick `y`), and whoever can write the answers file or
the pool. The `.devvm/` of a checkout runs unasked, as before.
