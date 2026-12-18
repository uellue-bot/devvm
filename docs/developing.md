# devvm: developing devvm

Part of the documentation of [devvm](../README.md). This text was moved here from the README, with its links adjusted and two corrections; where it names another section in quotes ("Agent machines", "Usage"), the README lists under "Where the rest is" which file holds it.

## Developing devvm

devvm's own tests are in `tests/`, plain bash; `python3` (standard library only) runs the
private-data check; linting needs `shellcheck` (without it the lint suite fails), and
`python3-yaml` for some unit tests is optional (tests that need it are skipped):

```
tests/run.sh                  # private data, lint and unit tests; no VM; about 20 s
tests/run.sh e2e              # real VMs: create, ssh, test, reset, destroy; minutes
tests/run.sh all              # everything: after a larger change, before a hand-over
tests/run.sh tests/unit/mounts.sh
```

The unit tests run in parallel: all files at once, four tests of each at a time
(`TESTS_JOBS=1 tests/run.sh unit` runs them one after another). The private-data check
(`tools/check_private_data.py`, a copy of Werkstatt's) refuses tokens, private keys,
private IPv4 addresses and the lines of your own denylist `.git/info/denylist` (one Python
regular expression per line, never committed) in the tracked files; it names the place
and the kind, never the value. `git config core.hooksPath .githooks` switches on the
pre-push hook: before every push it runs the same check on the commits the push would
publish, then `tests/run.sh`. A person who decided that a finding may go public pushes
with `git push --no-verify`.

The unit tests source `devvm`, which then defines its functions and settings without
running a command, in a throw-away HOME and repository, and replace libvirt and SSH by
stubs. The end-to-end tests need KVM and libvirt; they create a small VM of a throw-away
project, with a fresh key, in your `DEVVM_POOL_DIR` (or `DEVVM_E2E_POOL_DIR`), and
remove it afterwards. The key needs a passphrase, as a person's does: one step runs
`ssh`, `wait` and `setup-dev` without ssh-agent at a pseudo terminal
(`tests/pty_drive.py`), which types it when ssh asks. When you try devvm by hand, use
such a key too, not loaded in ssh-agent. `tests/e2e/containers.sh` makes a Podman and a Docker machine and
an agent machine with Podman, and needs rootless Podman and Docker (the group `docker`);
the first run builds the image, which needs the network. The unit tests treat Podman and
Docker as not installed unless a test stubs them, so they never reach the host's.

CI (`.github/workflows/tests.yml`) runs lint and unit tests, and the e2e test on a
runner with KVM, on pull requests, not on pushes, to spare GitHub's runners. To try the
workflow before pushing, use [act](https://github.com/nektos/act) (needs Docker;
install a release binary and check its checksum):

```
act -j lint-unit -P ubuntu-24.04=catthehacker/ubuntu:act-24.04
```

Two limits. `act` runs as root, and devvm skips its libvirt-group check for root, but the
GitHub runner is an ordinary user outside that group: to see what it sees, run the unit
tests as such a user, e.g. `sudo -u nobody -H bash -c 'unset SUDO_USER SUDO_UID SUDO_GID;
cd REPO && tests/run.sh unit'`. And the `e2e` job needs KVM and libvirt, so run it with
`tests/run.sh e2e` in a devvm host (below), not in `act`.

devvm is developed in its own VM: `.devvm/` makes the VM a devvm host with nested KVM.
`devvm create` in this repository, then `devvm test [all|e2e|...]` runs the tests there.
