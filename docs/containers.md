# devvm: machines in containers

Part of the documentation of [devvm](../README.md). This text was moved here from the README, with its links adjusted and two corrections; where it names another section in quotes ("Agent machines", "Usage"), the README lists under "Where the rest is" which file holds it.

## Machines in containers

`devvm create --backend podman` or `--backend docker` (or `DEVVM_BACKEND` in `site.env`,
the project's `config.env` or the environment) makes the machine a container instead of
a VM. The backend is fixed when the machine is made: every later command finds it from
the machine itself. Afterwards the machine is used as a VM is: `ssh`, `cp`, `push`,
`fetch`, `wait`, `setup-dev`, `add-work`, `use`, `start`, `stop`, `destroy`, and
`test --no-reset`. `devvm ls` lists the VMs and containers in one table, with the
column `BACKEND`:

```
  VM                           BACKEND  STATE      IP                 USED  SNAPSHOTS
* myproject-main               podman   running    127.0.0.1:40613       -  -
  myproject-other              libvirt  shut off   -                 4.1G  clean
```

A name is unique across libvirt, Podman and Docker: `create` refuses a name that one of
them holds, and devvm stops where two of them hold one (`ls` marks such a name).
devvm acts only on containers it made (the label `devvm.machine=1`).

When libvirt, Podman or Docker is installed but does not answer (Docker's daemon stopped,
or you are not in the group `docker`), devvm leaves it out for that command: its machines
are not listed or found, and `ls` and "No VM" say why (for libvirt installed but not
running, with the command that starts it; `ls` then fails after listing the others).
`create` then refuses, as it cannot check that the name is free there, and says how to
make the tool answer. While libvirt does not answer, a machine it does not show may be an
agent machine: `devvm -n NAME` then reads no `.devvm/` of the current folder, and no
project command runs. On a host
where you do not use one of the tools, leave it out on purpose in `site.env`, e.g.
`DEVVM_CONTAINER_TOOLS=podman` (the default is `podman docker`; also from the
environment, not from a project's `config.env`): devvm then neither asks it nor lists its
machines.

How it is built:

- **The image** is chosen with `--image` or `DEVVM_IMAGE`, as for a VM: a short name of
  the table `images` (`debian:13`, `ubuntu:22.04`, `ubuntu:24.04`, `ubuntu:26.04`,
  `rocky:9`, `rocky:10`) names the distribution's own container image (key `oci`, e.g.
  `docker.io/rockylinux/rockylinux:9`), or an OCI image reference of a Debian, Ubuntu or
  Rocky image (`--image docker.io/library/debian:13`) is used as it is; a cloud image's
  URL is for VMs only. devvm builds the machine's image on it with
  `container/Containerfile` (openssh-server, sudo, cloud-init, tini, iproute2, curl, xz;
  cloud-init set to leave the network and the package sources to the image),
  once per version of that file and base, as `localhost/devvm-<name>:<hash>` (e.g.
  `localhost/devvm-rocky-9:<hash>`, or `localhost/devvm-oci:<hash>` for a reference), with
  the backend's own tool. On Rocky 9, tini comes from EPEL, which the image then has
  enabled; Rocky 10 has no tini, and catatonit from its AppStream takes its place. `prune`
  removes devvm's images that no container uses, but for the image of the current
  `DEVVM_IMAGE`, which it keeps as it keeps the current base image of VMs. The base is
  taken by its tag, not a checksum, and the image stays as built: like a VM's base image,
  it does not get the distribution's later updates by itself. To take them, remove
  devvm's image and the base once no machine uses it; the next `create` pulls and builds
  anew. With Podman: `podman rmi localhost/devvm-debian-13:<hash>
  docker.io/library/debian:13`. With Docker, the build keeps no base image (only its
  build cache) and looks the tag up in the registry at every build, so
  `docker rmi localhost/devvm-debian-13:<hash>` is enough.
- **No systemd.** `tini` (catatonit on Rocky 10) is the first process and runs `container/devvm-start`: on the
  first start it runs cloud-init's stages, then `sshd` in the foreground; on later
  starts only `sshd`. The machine needs no added capability or privilege, with Podman and
  Docker alike. Services that need systemd do not run in it; neither does Docker:
  `create` leaves `@docker` and Docker's package names out of `DEVVM_PACKAGES` and says
  so.
- **Provisioning** is cloud-init's, from the same user-data as for a VM: the user with
  your uid and gid, the packages, the host key, the project's `provision.sh`. It is
  copied into the container before its first start and removed from it once the host
  key is installed. `devvm wait` waits for it as for a VM.
- **ssh stays the way in.** With Podman, the container's sshd is published on
  `127.0.0.1` with a port Podman picks (`devvm ip` prints `127.0.0.1:PORT`). With Docker,
  nothing is published: Docker would open a published port to every network that routes
  to its bridge (the LAN, if a host there routes to it, and libvirt's VMs), whatever
  address the port is bound to. Instead each Docker machine gets a network of its own,
  `devvm-<machine>`, without traffic between containers, and devvm connects to the
  container's address there (`devvm ip` prints `ADDRESS:22`, an address of that network).
  Who else reaches every port of a Docker machine there (tried with Docker 26.1.5, as
  Debian 13 ships it, and 29.10.2 from Docker's repository, with libvirt 11.3):
  - the host itself, and therefore rootless Podman's containers, whose connections leave
    as the host's;
  - with Docker 26, libvirt's VMs on a NAT network (libvirt accepts what they send before
    the forwarding policy applies); Docker 29 blocks them;
  - hosts of the LAN that route to this host, unless the host's FORWARD policy is DROP.
    Docker sets that policy when it enables forwarding, unless its option
    `ip-forward-no-drop` is set (Docker's page "Packet filtering and firewalls"), and
    another tool on the host may change it; check it with `sudo iptables -S FORWARD`
    (first line `-P FORWARD DROP`). `create --backend docker` warns when the policy is not
    DROP, and says how to check when it cannot read it without root;
  - not other Docker containers, on their networks or on its own.
  In the other direction, a Docker machine reaches the ports of libvirt's VMs (tried with
  Docker 26.1.5: Docker accepts what leaves its bridges before libvirt's rules apply).
  Each Docker network takes a range of Docker's default address pools
  (`docker network inspect devvm-<machine>` shows it): with many machines, check that
  none overlaps a network you need (a VPN, a libvirt network), or set
  `default-address-pools` in Docker's `daemon.json`.
  Host key checks and the refusal of agent forwarding are those of a VM.
- **Shared folders** are bind mounts and volumes (`type=volume` in `DEVVM_MOUNTS`) are
  the tool's named volumes, `<machine>-<volume>`, removed by `destroy`. With rootless
  Podman, your uid is the same number inside (`--userns=keep-id`); Docker has no user
  namespace, so the user devvm makes inside has your uid. Either way the files you and
  the machine's user write belong to you on both sides. A file written as root in the
  machine (with sudo) belongs to a uid of your subordinate range under rootless Podman.
  No virtiofsd is needed.
- **Docker, and Podman run as root, share folders read-only.** Docker runs root of a
  container as root of the host and cannot map the ids of one container, so root in
  the machine could create files owned by root in a writable shared folder, setuid
  ones too, which run as root on the host. Podman run as root (devvm run as root) is
  rootful and does the same. `create` therefore refuses a writable shared folder there,
  before anything is made: make the machine without the shared checkout
  (`DEVVM_SHARE_WORKSPACE=0`; then `devvm push`, `fetch` and `cp`), mark entries of
  `DEVVM_MOUNTS` `readonly`, or use rootless Podman (devvm as your user). A Docker that
  maps the ids of all its containers (rootless Docker, or `userns-remap` in its
  `daemon.json`) gets writable folders. Where `docker info` or `podman info` fails,
  devvm cannot tell and refuses too, saying so. For a machine made with a writable
  folder by an earlier devvm, `start` warns and `status` flags it (`Unsafe:`): copy
  out what you need, then `destroy` and re-create it. Docker makes folders mounted
  inside a read-only folder read-only only as a best effort, and only on Linux 5.12 or
  later (Docker's docs, "Bind mounts"): do not rely on it for such folders.
- **Size:** `DEVVM_VCPUS` and `DEVVM_RAM_MB` become `--cpus` and `--memory`; there is no
  disk size, a container's files live in the tool's storage.

What is not offered for containers, and what devvm says instead: snapshots, `reset` and
`save` are refused with the advice to make a VM (`--backend libvirt`); `test` without
`--no-reset` is refused and names `test --no-reset`; `stop` frees the memory and CPUs
and keeps the files.

**GPU:** `create --backend docker --gpu` or `--backend podman --gpu` gives the container
all of the host's NVIDIA GPUs (Docker: `--gpus all`; Podman: the CDI device
`nvidia.com/gpu=all`). The host needs the NVIDIA Container Toolkit, and once, as root,
`nvidia-ctk runtime configure --runtime=docker` and a restart of Docker (which stops
running containers), or for Podman `nvidia-ctk cdi generate
--output=/var/run/cdi/nvidia.yaml`; `create` checks this first and names the command
that is missing. The machine gets no CUDA: the toolkit brings the host driver's
libraries and `nvidia-smi`; a project takes CUDA from its own packages (pip wheels, for
example). `status` shows `GPU: all`. `--gpu` is not offered for VMs yet.

An agent machine gets the GPU the same way: `devvm -n NAME create --from REMOTE --backend
podman --gpu` (or `docker`). The machine keeps it in its stored definition. An agent with
the GPU reaches the NVIDIA driver's device files and the host driver's libraries, so a
flaw in the driver is within its reach, and the GPU and its memory are shared with
everything else on the host that uses them.

**What a container widens:** it shares the host's kernel; with Docker, the daemon runs as
root, and membership in the group `docker` is as good as root on the host. Whoever can
route to Docker's bridges reaches a container's ports there: devvm publishes none and puts
each Docker machine on a network of its own (above), but a port you publish yourself with
Docker is open that way whatever address you bind it to.

What a rootless Podman machine reaches: its connections leave as the host's (Podman's
network helper pasta), so it reaches what the host reaches, and the host itself at
`169.254.1.2` (`host.containers.internal` in its `/etc/hosts`): every service of the host
that listens on all interfaces or on the address of one of its networks (libvirt's
bridge, for example), but not one that listens on `127.0.0.1` only. It also reaches
the ports of Docker machines (above) and of libvirt's VMs, as the host does. Inside, the host's LAN
address is the machine's own. (Tried with Podman 5.4.2 on Debian 13, 2026-12-12.) See
[Agent machines](agent-machines.md) for what this means for an agent's machine.
