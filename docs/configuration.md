# Configuration

Settings are shell variables named `DEVVM_*`, the same in the files and in the
environment. They are read in this order, later ones win:

1. `defaults.env` next to `devvm`: generic defaults (image, sizing, network,
   packages)
2. `~/.config/devvm/site.env` of the invoking user, for all projects:
   `DEVVM_POOL_DIR` for images and disks, `DEVVM_SSH_PUBKEY_FILE`, the key that may
   log in (devvm uses the private key beside it, the same path without `.pub`; if that
   is missing, the key must be in `~/.ssh` or in ssh-agent), and the site's limits
   (below). Create it once: `devvm setup`, which also asks whether VMs are agent
   machines by default (`DEVVM_AGENT_DEFAULT`) and, if so, the login of the account they
   work as (`DEVVM_AGENT_ACCOUNT`; see [Agent machines](agent-machines.md)). Run it
   again to change these
   answers: it offers the values in the file, keeps every other line as it is, writes
   once at the end and says which lines changed, or that nothing did. With the answers
   on standard input (no terminal), an empty line or none takes the offered value. A
   path you type must be absolute, without `'`, whitespace or control characters; setup
   writes the values in single quotes, and refuses a link at `site.env` (it writes only
   a file of its own). Setup needs a public key: without one in `~/.ssh`, it says so
   before it asks for the key; make one with `ssh-keygen -t ed25519` and run
   `devvm setup` again. When setup stops early (no key, an answer it cannot take, a pool
   folder it cannot create or write to), it says that the setup did not complete, why, that nothing
   was written, and what to do.
3. `.devvm/config.env` of the project, if present
4. the environment, per command: `DEVVM_RAM_MB=32768 devvm create`. Under `sudo`, pass
   them after `sudo`: `sudo DEVVM_RAM_MB=32768 devvm create`.

A project can thus override the site's settings, and a command the project's. The
exception are the site's limits: `DEVVM_MAX_VCPUS`, `DEVVM_MAX_RAM_MB` and
`DEVVM_MAX_DISK_GB` in `site.env` (or the environment) cap the size of a VM, to keep
the host from running out of resources. `create` refuses a larger VM and says which
limit it exceeds; a project's `config.env` cannot raise them. By default there is no
limit. `create` shows the size of the VM it will make: cores, memory and disk, each
with where its value comes from (site settings, the project's definition, the
environment, or the default). At a terminal it asks for each value (Enter keeps it, a
value above a limit is asked again) and then whether to make the VM with that size;
anything but `y` makes nothing. Without a terminal it takes the values as shown and
says so. `werkstatt create` runs `devvm create` with its own terminal, so the question
comes once, from devvm.

`DEVVM_POOL_DIR` needs about 100 GB of free space per VM, must be writable by you and
traversable by the `libvirt-qemu` user (on Rocky `qemu`), which includes every folder
above it: under a
home folder of mode 0700, run `chmod o+x` on that folder or put the pool outside the home
folder (`setup` names the first folder that others cannot search, and `create` stops
there before it downloads anything). `setup` creates the
pool or tells you how.

## The guest's image

The VMs run Debian 13 unless you name another guest: `devvm create --image ubuntu:24.04`
for one VM, or `DEVVM_IMAGE=rocky:9` in the project's `config.env` or in `site.env`.
`--image` wins over `DEVVM_IMAGE`. A SPEC is one of:

- a short name of the table [`images`](../images): `debian:13`, `ubuntu:22.04`,
  `ubuntu:24.04`, `ubuntu:26.04`, `rocky:9`, `rocky:10`. Each is pinned to a dated build
  of the distribution's cloud image and its sha256, so that test runs are reproducible;
- any cloud image (qcow2) by URL, with its checksum and family after `#`:
  `https://…qcow2#sha256=HEX&family=debian|ubuntu|el[&osinfo=ID]`. The family decides the
  package names and the package tool in the VM; `osinfo` is virt-install's id
  (default `linux2024`). A server that needs a login gets it from `~/.netrc`; a URL
  with a user or password in it is refused, since it would show in messages and settings.

`devvm images` lists the short names; `devvm images SPEC` checks a SPEC as create would
and says what it names, without making or downloading anything.

A download whose sha256 differs is not used. Base images are stored in
`DEVVM_POOL_DIR/base/` by their checksum, so two names of the same file share it. Where
the host's virt-install does not know the image's osinfo id, create uses `linux2024` and
says so. `devvm prune` deletes downloaded images that no VM uses any more, that the
current setting does not name and that were not downloaded or used in the last 7 days
(another checkout's devvm, of another version, may share the pool). The variables `DEVVM_IMAGE_RELEASE`,
`DEVVM_IMAGE_BASE_URL`, `DEVVM_IMAGE_VARIANT` and `DEVVM_OS_VARIANT` of earlier versions
are no longer read; create stops while one is set. A new entry of the table, or a newer
build: `tools/image-entry` prints its line.

To address a VM other than the one of this checkout, give its name with `-n`:
`devvm -n myproject-test status`.

