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

