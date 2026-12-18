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
`devvm --help` prints the commands; outside a git repository it fails with "Not in a
git repository, no default VM: pass -n VM" (a known defect), and `devvm -n VM --help`
works anywhere. Commands that take no arguments refuse them, and
commands on a VM that does not exist say so.

`reset` also sets the VM's clock, which otherwise resumes at the time of the snapshot.
A snapshot taken while the VM was off holds no running state: `reset` to it boots the
VM and waits until SSH answers, as `start` does.
It reverts the VM's disk, including volumes, but not shared folders: they are the host's
files.

