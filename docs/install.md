# devvm: prerequisites, installation, upgrading

Part of the documentation of [devvm](../README.md). This text was moved here from the README, with its links adjusted and two corrections; where it names another section in quotes ("Agent machines", "Usage"), the README lists under "Where the rest is" which file holds it.

## Prerequisites

- KVM, libvirt, `virt-install`, `qemu-img` and `setfacl` on the host, and `virtiofsd`
  for shared folders. Hosts of Debian 13, Ubuntu 22.04, 24.04 and 26.04 and Rocky 9 and
  10 are supported:
  - Debian and Ubuntu: `sudo apt install qemu-system-x86 qemu-utils libvirt-daemon-system virtinst virtiofsd acl`
    (`qemu-img` is in `qemu-utils`, which `qemu-system-x86` only recommends; Ubuntu
    22.04 has no `virtiofsd` package, its QEMU brings the old one: leave it out there).
    On Ubuntu 24.04 (22.04 not tried), QEMU cannot take a live snapshot of a VM with a
    shared folder: `snapshot` refuses and names the commands to take it while the VM is off,
    and `create` leaves the VM without "clean" and says so.
  - Rocky: `sudo dnf install qemu-kvm qemu-img libvirt virt-install virtiofsd acl`, then
    `sudo systemctl start virtqemud.socket virtnetworkd.socket virtstoraged.socket`
    (the install enables them for the next boot only). With SELinux enforcing, keep
    the pool under `/var/lib/libvirt/images`; elsewhere `devvm setup` prints the
    `semanage` and `restorecon` lines that label it.
  - A host that also runs Docker, with libvirt's nftables backend (Rocky 10): Docker
    sets the forward policy to drop, and the VMs reach nothing beyond the host
    (cloud-init then fails at its packages). Allow the traffic of libvirt's bridge
    once per boot:
    `sudo iptables -I DOCKER-USER -i virbr0 -j ACCEPT` and
    `sudo iptables -I DOCKER-USER -o virbr0 -m conntrack --ctstate RELATED,ESTABLISHED -j ACCEPT`
    (Docker's documentation, docs.docker.com/engine/network/firewall-iptables/,
    "Allow forwarding between host interfaces", read 2026-12-12).
- Membership in the `libvirt` group, so that `devvm` needs no `sudo`:
  `sudo usermod -aG libvirt $USER`, then log in again. `devvm setup` and every
  command that uses libvirt check both and print what is missing in the order to fix
  it: the install first (the group `libvirt` exists only after it), then the group,
  then `devvm setup` when it has not run yet; `setup` stops before its questions while
  the packages are missing, unless Podman or Docker is installed (it then offers the pool
  `~/.local/state/devvm`). Where libvirt is installed but not running, they name the
  command that starts it. Running `devvm` with `sudo` works as well; files and SSH then
  still belong to the invoking user.
- For machines in containers instead (optional, see
  [Machines in containers](containers.md)): rootless Podman
  (`apt install podman`, with entries for your user in `/etc/subuid` and `/etc/subgid`),
  or Docker (`apt install docker.io`, and membership in the group `docker`, which is as
  good as root on the host). On a host with only Podman or Docker, libvirt is not needed:
  `devvm ls` says that it did not ask libvirt, and only `create --backend libvirt`
  names what is missing. For `create --gpu`: the NVIDIA Container Toolkit.


## Installation

devvm runs from a git clone; `install.sh` links the `devvm` command into
`~/.local/bin`:

```
git clone https://github.com/modama-rdm/devvm ~/.local/share/devvm
~/.local/share/devvm/install.sh
devvm setup
```

On Ubuntu and Debian, `~/.profile` puts `~/.local/bin` on the PATH of login shells
only, and only if the folder existed at login: log in again after the first install.
A command over ssh (`ssh HOST devvm …`) reads no `~/.profile`; call
`~/.local/bin/devvm` there.

`devvm update` pulls the latest version into the clone (`git pull --ff-only`), and
`devvm version` shows the installed one. `devvm --version` prints the commit devvm runs
from, that commit's date, and whether it is a release (the tip of `stable` of `origin`
or an ancestor of it) or a candidate, from the clone's own refs and without the network:
the release `werkstatt-update` took last, else `origin/stable` as the clone last fetched
it (`werkstatt-update --status` asks GitHub). For a fixed version, check out a tag in the
clone. `devvm` finds its own files (`defaults.env`, `cloud-init/`, `guest/`) next to
itself, also through the symlink; it acts on the repository of the current directory,
not on its own clone.


## Upgrading from the version in the data management system repository

devvm started in the data management system ("modama") repository. Since then:

- All settings are named `DEVVM_<old name>`, e.g. `DEVVM_RAM_MB`, in the files as in
  the environment, and so are the variables available to project commands
  (`DEVVM_VM_NAME`, `DEVVM_VM_REPO`, ...). Rename them in `.devvm/config.env` and
  `.devvm/commands.sh`.
- The site settings are in `~/.config/devvm/site.env` (formerly
  `~/.config/modama-devvm/site.env`); run `devvm setup` to create it, with the same
  pool directory and key as before. Existing VMs, their pool and host keys keep working.

New VMs share the checkout by default. VMs created before that share nothing and keep
working with `push` and `fetch`; set `DEVVM_SHARE_WORKSPACE=0` to create more of that
kind.

The command is `devvm` from this repository (installed with `install.sh`) instead of
`devvm/devvm.sh` in the project.
