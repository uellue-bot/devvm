# Test runs and project configuration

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

## Project configuration

A project configures devvm in a `.devvm/` folder at its root, committed with the
project. `devvm init` creates a starting `config.env`. All files are optional:

- **`config.env`**: settings that override `defaults.env`, typically
  ```
  DEVVM_VM_PREFIX=myproject-
  DEVVM_PACKAGES="$DEVVM_PACKAGES build-essential python3-venv"
  DEVVM_RAM_MB=8192
  DEVVM_TEST_COMMAND="uv run pytest"
  ```
  `DEVVM_PACKAGES` names the guest's own packages; its default is
  `git curl ca-certificates @docker`, where `@docker` stands for the family's Docker
  (`docker.io` with Compose and buildx on Debian and Ubuntu, Docker CE from Docker's
  repository on Rocky). A project that supports several families sets its packages
  next to its `DEVVM_IMAGE`.
- **`provision.sh`**: runs once in a new VM, as the VM user (with passwordless `sudo`),
  after the packages are installed, from cloud-init. `devvm create` reports a failure,
  with the end of the cloud-init log. Install toolchains here, e.g. `uv` or `rustup`.
  It is copied into the VM when the VM is created; changes apply to new VMs.
- **`commands.sh`**: project-specific commands, for what `devvm test` (see
  [Test runs](#test-runs)) does not cover. It is sourced by `devvm`; each
  function `project_cmd_<name>` becomes `devvm <name>` (a `-` in the command is a `_`
  in the function name), and lines appended to `PROJECT_USAGE` show up in the usage
  text. Built-in commands take precedence, except over `project_cmd_test`. The functions can use devvm's helpers and
  variables:

  | Name | |
  |---|---|
  | `vm_run SCRIPT [ARGS...]` | run a local script in the VM (passed as an argument, stdin stays free) |
  | `vm_ssh [ARGS...]` | ssh to the VM |
  | `vm_workspace` | the shared checkout's path in the VM; empty for a VM with `DEVVM_SHARE_WORKSPACE=0` |
  | `vm_git ARGS...` | git in the host repository with SSH set up for the VM |
  | `cmd_push [REF]`, `cmd_fetch` | as the commands |
  | `current_branch` | the branch checked out on the host, fails on a detached HEAD |
  | `as_user CMD...` | run as the invoking user, also under `sudo` |
  | `REPO_ROOT`, `PROJECT_DIR` | the host repository and its `.devvm/` |
  | `DEVVM_VM_NAME`, `DEVVM_VM_USER`, `DEVVM_VM_REPO` | the VM, its user and the checkout in its home |

  Keep scripts that run inside the VM next to it, e.g. in `.devvm/guest/`, and run
  them with `vm_run "$PROJECT_DIR/guest/script.sh" ARGS...`.

`config.env`, `commands.sh` and `provision.sh` are code that runs on the host or in the
VM, like a Makefile: use `devvm` only in repositories you trust.

