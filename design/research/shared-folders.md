# Shared folders without root on the host: options and recommendation

Research note, 2026-12-16. **Not reviewed by a person; written in the agent machine
`werkstatt-dev`.** Probed on Debian 13 (kernel 6.12, libvirt 11.3.0, virtiofsd 1.13.2,
Podman 5.4.2, Docker 26.1.5), guest Debian 13 from `devvm create --no-agent`. Follow-up
probes the same day, after a review by another agent: section "Follow-up probes".

The owner's properties, as the matrix uses them:

- **(a)** the folder on the host stays the truth: the work is there, also after a machine
  is destroyed or reverted.
- **(b)** git in the machine is fast.
- **(c)** no sudo, desirable, not required.
- **(d)** (the note's own column, not one of the owner's) work on the folder from the host
  side stays at native speed.
- **(e)** the same behaviour for the user on every backend (libvirt, Docker, rootless and
  rootful Podman): what the user sees on the host, not the same technology.

## For people

**Revised after the follow-up probes (2026-12-16).** The follow-up found no gap in what
devvm does today beyond setuid (N10) and the device nodes below; file capabilities are
not a third one (libvirt's virtiofsd has no xattrs; rootless Podman's are namespaced).
Recommendation, conditional on the owner's answers below:

- **libvirt VMs: devvm launches virtiofsd itself, as the user (E1)**, and libvirt connects
  to its socket. Measured: no sudo, no root process for the share at all, today's git
  speed (checkout 2.2 s), root in the VM cannot make setuid-root files, device nodes or
  file capabilities, and the VM refuses to start when devvm's virtiofsd is not running
  (fails closed). It needs `setfacl` (Debian `acl`) so that QEMU, and no other user, can
  reach the socket.
- **containers: the bindfs view (F1)** where a backend has no safe native mapping (Docker
  writable shares, refused today) or where root-made files should belong to the user;
  rootless Podman's `keep-id` stays safe as it is.

The strongest argument against: two mechanisms instead of one, and devvm takes over
virtiofsd's life cycle from libvirt. virtiofsd exits when QEMU disconnects, so devvm must
launch it before every start of QEMU: `start`, `reset` (stop first, then revert), restore
of a managed save; a VM that libvirt starts by itself (autostart, host boot) does not come
up (it fails closed). The bindfs view fails closed only if devvm shares a subdirectory of
it (a bare mount point is shared without complaint, measured), and a stalled bindfs hangs
`devvm status` and root's `find` on the host.

The first version of this note recommended F1 for every backend; that text follows,
corrected where the follow-up probes changed it.

**Device nodes (first probe).** Root in a libvirt VM can also create **device nodes** in
a writable shared folder, owned by anyone it likes. In the probe, root in the VM made a block device
node for the host's system disk, owned by the host user; the host user then read the raw
disk without sudo (same hash as `sudo dd` of the disk). With write access to the node that
is root on the host. This is a second gap beside the setuid one (N10), with the same
cause: libvirt runs virtiofsd as root. Today's warning names only setuid.

**First recommendation (superseded above): one mechanism for every backend, a `bindfs`
view of each writable shared folder, run by the user on the host.** devvm mounts the
folder a second time through `bindfs` (a FUSE file system that runs as the user), and every backend shares
that view with what it uses today: virtiofs for libvirt, bind mounts for Podman and
Docker. Every write from the machine is then done by a process of the user: files that
root in the machine makes belong to the user on the host, chmod of a root-owned file
fails, device nodes and file capabilities cannot be made. What protects the host is that
the files belong to the user; the view's `nosuid,nodev` matters only to whoever runs
files through the view. Probed on all four backends with the same result (rootful Podman
and the full test under rootless Podman in the follow-up probes, P-17).

Why: it is the only option probed that holds (a), (e) and the root rules on all four
backends with one mechanism, and it reuses the sharing devvm already has. The ownership
on the host is the same everywhere (the user), also for files root makes, which rootless
Podman's `keep-id` alone does not give (it leaves them to uid 100000). Docker writable
shares, refused today, become possible.

What it costs:

| | libvirt VM | Docker | rootless Podman | rootful Podman |
|---|---|---|---|---|
| sudo once | `user_allow_other` in `/etc/fuse.conf` | same line | same line | same line |
| new package | `bindfs` (Debian archive) | same | same | same |
| git checkout of 1,649 files, in the machine | 3.4 s (today 2.2 s) | 1.05 s (plain bind 0.33 s) | as Docker (assumed) | as Docker (assumed) |
| third `git status` | 235 ms (today 85 ms, x2.8) | 28 ms (plain bind 11 ms) | as Docker (assumed) | as Docker (assumed) |
| devvm code | about 150 lines plus tests, shared by all four (estimate) | | | |

The strongest argument against: an extra user process sits in the path of every file
operation. If it is not running (host reboot, crash, `devvm start` that forgot it), the
machine sees an empty or dead folder, and if devvm ever shared the bare mount point,
the protection would be gone without anyone noticing (measured in P-16: libvirt and
Docker share it). And git in a VM gets about 1.5 times slower than virtiofs today (3.4 s
against 2.2 s for the checkout; `git status` 2.8 times). For libvirt, F1 also keeps a root
virtiofsd in front of the view, so a virtiofsd bug is still root on the host.

The runner-up is one native mechanism per backend (the setpriv wrapper for libvirt,
`--uidmap` for rootful Podman, `keep-id` for rootless Podman), which is faster in VMs
(2.2 s) but needs three mechanisms, still has nothing for Docker, and leaves root's files
to different owners per backend. Questions for the owner are at the end.

## Legend

- **M** measured in this probe (command in the probe log, section P-n), **M-15** measured
  in the probe of 2026-12-15 (N10 and the wrapper probe), **D** documented (URL read on
  2026-12-16), **A** assumed, not verified.
- "user" = the host user who runs devvm; "U:G" its uid and gid. "Root-made" = a file that
  root in the machine creates.
- Git timings: repository `git/git` (4,880 tracked files, cloned from GitHub on the host),
  `git checkout` between `master` and tag `v2.40.0` (1,649 files differ), second run,
  milliseconds. The matrix gives `checkout v2.40.0` and the third `git status` before it.
  Guest native (VM disk): status 14, checkout 348 (M, P-4); 11 and 468 in P-13. Host
  native: status 28, checkout 325 (M, P-13, host busy with another agent's tests).
- Cells marked M, D or A are measured, documented or assumed; a cell without a mark
  restates the row's option.

## Matrix

### A. Safety and ownership

| Option | Who writes on the host | setuid-root possible | device nodes | file capabilities (`setcap cap_setuid+ep`) | confined to the folder | who else can reach it |
|---|---|---|---|---|---|---|
| V1 virtiofs, libvirt system, root virtiofsd (today) | root; root-made files are `0:0` | **yes**, also chmod of an existing root file (M, P-2, P-14) | **yes**, real nodes, any owner (M, P-2, P-3, P-14) | no: EOPNOTSUPP, libvirt starts virtiofsd without `--xattr` (M, P-15) | yes, virtiofsd's sandbox (A) | that VM only (vhost-user socket) (A) |
| V2 virtiofs + setpriv wrapper (drops to the folder's owner, `--translate-uid squash-guest`) | user; root-made `U:G` | no (M, P-5, P-14) | no, EPERM (M, P-5, P-14) | no, EOPNOTSUPP (M, P-15) | yes (A) | that VM only (A) |
| **E1 virtiofsd launched by devvm as the user, libvirt connects to its socket** (`<source socket=…/>`) | user; root-made `U:G` (M, P-14) | no; chmod of a root file EPERM (M, P-14) | no, EPERM (M, P-14) | no, EOPNOTSUPP (M, P-15) | yes, virtiofsd's sandbox (A) | the socket: the user, root, and with the ACL user `libvirt-qemu`, that is every QEMU on the host while the VM is not connected; another user was refused (M, P-14) |
| V3 virtiofs under `qemu:///session` | user; guest root maps to the user (D: libvirt kbase virtiofs) | no (A: same as V2) | no (A) | no (A) | yes (A) | that VM only (A) |
| V4 `<idmap>` under system mode | — virtiofsd refuses `--uid-map` as root (M-15) | | | | | |
| N1 9p, `accessmode='mapped'` | the QEMU user (`libvirt-qemu`), not the user (D: formatdomain "accessed with the permissions of the hypervisor") | no, mode stored in xattrs (A) | no, stored as regular files (A) | no (A) | yes (A) | that VM only |
| S1 sshfs in the machine, passive, host `sftp-server` as user | user; root-made `U:G` | no (M, P-6) | no, EPERM (M, P-6) | no (A: sftp has no xattrs) | **no**: the server serves every path the user can read (M, P-7) | that machine, through devvm's ssh stdio channel |
| S2 as S1, server in `bwrap` | user | no (M, P-7) | no (A, as S1) | no (A) | yes: only the folder, `/usr`, `/etc/passwd`, `/etc/group` (M, P-7) | that machine |
| S3 reverse: host mounts the machine's folder with sshfs | user (FUSE client) | runs, but as the user: mount is `nosuid,nodev` (M, P-8) | inert (`nodev`) (M, P-8 mount options) | inert (`nosuid`) (A) | yes | the user on the host |
| **F1 bindfs view** of the folder, user FUSE with `allow_other`, shared by any backend | user; root-made `U:G` | no; chmod of a root file EPERM (M, P-9, P-10, P-14, P-17) | no, EPERM (M, P-9, P-10, P-14, P-17) | no: EOPNOTSUPP in the VM, EPERM in all three container backends (M, P-15) | yes, bindfs serves only its source (A; `..` and symlink escapes not probed) | every local user and root that can reach the view's path, with the view's permissions (`default_permissions`), not those of the original path's parents: the view must lie under a `0700` directory. With the ACL for E1 on `/run/user/U`, `libvirt-qemu` listed a view whose directory was `0775` (M, P-14) |
| R1 Samba, unprivileged `smbd` on a high port | user (A) | depends on unix extensions and `create mask` (A) | no (A) | (A: not probed) | yes, one share (A) | **network**: other VMs on the libvirt network, containers, local users, unless tunnelled over ssh to 127.0.0.1 (then all local users) (A) |
| R2 NFS (NFS-Ganesha 6.5; unfs3 not in Debian 13; `rclone serve nfs` not in Debian's rclone 1.60) | Ganesha: root unless squashed (A) | with `root_squash` no (A) | (A) | (A: not probed) | export (A) | network, as R1 (A) |
| R3 `rclone serve sftp/webdav` | user | no: fixed file modes 666/777 (D: rclone serve sftp) | no | no (A) | yes (A) | stdio (`--stdio`, D) or network |
| Y1 unison over devvm's ssh | user | no: setuid/setgid not propagated (D: unison manual, `perms` default `0o1777`; M, P-11) | no: skipped as "unknown file type" (M, P-11) | no (A: xattrs not synced by default) | yes | that machine |
| Y2 mutagen | user (D: mutagen "Permissions": only executability propagated) | no (D) | not stated (D) | no (A) | yes | that machine (A) |
| C1 Docker bind mount (today: writable refused) | **root**; root-made `0:0` (M-15, P-15) | yes (M-15, P-15) | **yes**, real nodes (M, P-15) | **yes, effective on the host**: a copy of `capsh` run by the user on the host showed `Current: cap_setuid=ep` (M, P-15) | yes | that container |
| C2 Docker `userns-remap` | subordinate ids of the remap user; the VM user's files too (D: userns-remap) | no (D) | no (D: "inability to use the mknod command") | namespaced (A, as C3) | yes | that container; daemon-wide setting for all containers (D) |
| C3 rootless Podman `--userns=keep-id` (today) | user for the machine user; root-made **100000:100000** (M, P-9, P-15) | no (M, P-9, P-15) | no, EPERM (M, P-9, P-15) | set, but namespaced: `getcap -n` shows `[rootid=100000]`, and run on the host it has no capability (`Current: =`) (M, P-15) | yes | that container |
| C4 rootful Podman `--uidmap 0:200000:… --uidmap U:U:1` | user for the machine user; root-made 200000:200000 (M, P-9) | no (M, P-9) | no (M, P-9) | namespaced (A, as C3) | yes | that container |
| C5 FUSE (sshfs) inside a container | — needs `/dev/fuse` and `CAP_SYS_ADMIN` (A); F16 forbids added capabilities | | | | | |

### B. Speed, data, cost and fit

| Option | git in the machine (checkout v2.40.0 / third status) | from the host side (d) | where the data lives (a) | sudo (c) | new dependencies | libvirt / Docker / rl Podman / rf Podman | maturity, known problems |
|---|---|---|---|---|---|---|---|
| V1 today | 2,239 / 85 (M, P-4); 2,293 / 87 (M, P-13) | native | host | no | — | yes / – / – / – | inode loss breaks snapshot revert (M, P-12, again in P-14); no host-side inotify in the guest (A) |
| V2 wrapper | 2,245 / 137 (M, P-5); 2,311 / 79 (M, P-13) | native | host | **once** (install the wrapper) | `setpriv` (util-linux), virtiofsd ≥ 1.13 | yes / – / – / – | AppArmor rule `/usr/lib/libvirt/* PUxr` must stay (M-15); the wrapper must pass `--print-capabilities` through, libvirt calls it so (M, P-13); SELinux on Rocky not probed; Ubuntu 24.04 has virtiofsd 1.10 (M-15); a snapshot from before the switch brings root virtiofsd back (M-15) |
| **E1 devvm launches virtiofsd** | 2,205 / 95 (M, P-13) | native | host | **no** (M, P-14) | `setfacl` (Debian `acl`, not installed on this host) for the socket's ACL (M), virtiofsd ≥ 1.13 for `--translate-uid` (M-15) | yes / – / – / – | virtiofsd exits when QEMU disconnects: devvm must launch it before every QEMU start, revert only with the VM stopped; libvirt's autostart or host boot cannot start the VM (fails closed) (M, P-14); a snapshot whose XML predates the switch brings a root virtiofsd back (A, as V2); AppArmor let QEMU connect without a rule for the path, reason not found (M, P-14); SELinux not probed |
| V3 session | as V1 (A) | native | host | no | libvirt ≥ 10.0 for idmap (D) | VMs in session mode only | no libvirt NAT network in session mode; needs passt or a setuid bridge helper (A); all of devvm's libvirt code assumes `qemu:///system` |
| N1 9p mapped | not measured: the Debian cloud kernel has no 9p (`# CONFIG_NET_9P is not set`, M, P-1) | files owned by `libvirt-qemu`; the user cannot edit them without changing modes (A) | host | no | a guest kernel with 9p | yes / – / – / – | QEMU could not open a folder under a `0700` home (M, P-1); 9p is known to be slow for many small files (A) |
| S1 sshfs passive | 6,632 / 110 (M, P-6) | native; guest sees host edits up to 20 s late (`dcache_timeout` default 20, D: `sshfs --help`) | host | no | `sshfs` in the image (3.7.3, Debian), `socat` or similar on the host | yes / – (C5) / – / – | Debian's fix for CVE-2026-47187 rejects `..` symlinks by default; git.git's checkout failed until `-o no_contain_symlinks` (M, P-6); a dropped ssh link leaves a dead mount (A) |
| S2 sshfs + bwrap | 7,255 / 115 (M, P-7) | native | host | no | `bubblewrap` 0.12.0 on the host (Debian) | as S1 | as S1 |
| S3 reverse sshfs | native in the machine | 5,616 / 88 from the host (M, P-8) | **machine**: fails (a) | no | `sshfs` on the host | yes / yes / yes / yes (A: needs only ssh) | fails (a): destroy or revert loses the work |
| **F1 bindfs view** | VM over root virtiofsd: 3,433 / 235 (M, P-10); 3,073 / 110 (M, P-13); Docker: 1,047 / 28 (M, P-9) | native (the original folder) | host | **once** (`user_allow_other`) | `bindfs` (Debian 1.14.7, libfuse2; upstream 1.18.4 per Debian's tracker in a search result, page not read) | yes / yes / yes / yes (M, P-9, P-10, P-17) | process must run while the machine runs; dead view: libvirt and Docker refuse to start, but a bare mount point is shared (M, P-16); stalled view: the machine's processes, `devvm status`, `devvm stop` and root's `find` hang (M, P-18); snapshot revert and managed save over the view worked (M, P-14); single-threaded by default, `--multithreaded` has a race (review, from the man page; not read here) |
| R1 Samba | not probed | native | host | no (high port) (A) | `samba` 4.22 (Debian) | VMs only without capabilities: a CIFS mount in a container needs `CAP_SYS_ADMIN` (A) | network reach; auth to manage (A) |
| R2 NFS | not probed | native | host | Ganesha usually root (A) | `nfs-ganesha` 6.5 | VMs only (A) | as R1 |
| R3 rclone | not probed | native | host | no | `rclone` 1.60 (Debian) | VMs only (FUSE/mount) | exec bits lost and symlinks become `.rclonelink` files (D) — breaks git |
| Y1 unison | native: 378 / 10 (M, P-11) | native | **both**, host only after a sync | no | `unison` 2.53 on host and in every image, same version both sides (A) | yes / yes / yes / yes (A: only ssh needed) | revert of the machine: unison stopped with an archive mismatch and kept the host's work, but needs a manual resync (M, P-12); conflicts when both sides edit; `.git` synced while git runs (A) |
| Y2 mutagen | native (A) | native | both | no | not in Debian; GitHub binaries only; not probed | yes / yes / yes / yes (D: mutagen supports docker transport) | as Y1 (A) |
| C1–C4 bind mounts | native: Docker plain bind 327 / 11 (M, P-9) | native | host | no (C2: yes, daemon config) | — | containers only | C2 changes every container of the daemon (D) |

### C. Maintenance cost (estimate)

Lines are rough estimates for devvm, code plus tests; Werkstatt needs nothing in any
option, since agent machines share no folder (`spec.md`, "What an agent machine does not
get").

| Combination for all four backends | devvm lines | mechanisms | installed or kept in step outside devvm | failure modes the user meets |
|---|---|---|---|---|
| F1 bindfs everywhere | ~150 + ~100 tests: mount the view per writable share at create/start, share a subdirectory of it so that a bare mount point fails closed, unmount at stop/destroy (counting machines that share one folder), `status` with a timeout, `setup` step | **1** | `bindfs`; one line in `/etc/fuse.conf` | view not mounted (start refuses, says how); view died while running (ENOTCONN, `devvm stop`/`start`); view stalled (machine, `status` and `stop` hang, P-18); `fuse.conf` line missing; git in VMs x1.5 (checkout) to x2.8 (status) |
| **E1 for libvirt + F1 for containers** (recommended, conditional) | E1: ~120 (launch virtiofsd per share before every QEMU start, socket directory and ACL, stop first on `reset`, `status`, stop at `stop`/`destroy`, XML with `<source socket>`) + F1 for containers ~100 + tests | 2 | `acl` (or a group the socket can be given to); `bindfs` and the `fuse.conf` line only where containers share writable folders | VM does not start when devvm's virtiofsd is missing (fails closed; libvirt autostart and host boot cannot start it); revert of a running VM needs stop first; the container cases of F1 |
| V2 for libvirt + F1 for containers (the review's hybrid) | ~40 wrapper + ~100 + F1 for containers ~100 + tests | 2 | wrapper in `/usr/lib/libvirt` (root), AppArmor rule; `bindfs`, `fuse.conf` | as the native row for VMs; as F1 for containers |
| Native per backend: V2 + C3 + C4, Docker refused | ~40 wrapper + ~100 devvm (setup install, `binary.path`, status, re-check after `reset`) + ~30 for `--uidmap` + tests | **3** (and a 4th, e.g. F1, for Docker) | wrapper in `/usr/lib/libvirt` (root), AppArmor rule, SELinux unknown, virtiofsd ≥ 1.13, a free id range for rootful Podman | wrapper missing; old snapshot reverts to root virtiofsd; root-owned folder refused; Ubuntu 24.04 without translate; Docker still refused |
| S2 sshfs for VMs + bind mounts for containers | ~150 (link per share per start, `bwrap` server, reconnect) + tests | 2, and Docker stays unsafe | `bubblewrap`, `sshfs` in every image | dead link after host suspend or ssh drop; symlink flag; slow git |
| Y1 unison everywhere | ~200 (sync process per machine, archive reset after `reset`, conflicts shown) + tests | 1 | `unison` same version in every image | conflicts; lag; archive mismatch after revert; work not on the host until synced |

## Notes per option

**V1, today's root virtiofsd.** Besides setuid (N10), device nodes: `mknod blk b 8 0`
and `mknod chr c 1 3` as root in the VM gave real nodes on the host (`brw-r--r-- 0:0
8:0`). A node for the host's system disk, chowned to the host user, let the host user
read the disk. Where the shared folder lies on a `nodev` file system (here `/tmp`, a
tmpfs with `nosuid,nodev`) both gaps are inert; a checkout under the home directory on
the root file system is not. The 2026-12-15 wrapper probe ran in `/tmp`, so its setuid
results showed the bit but could not have run as root there.

**V2, the setpriv wrapper.** Closes both gaps (mknod EPERM, chmod of a root file EPERM,
root-made files `U:G`) at the same speed as today. It needs a root-owned file in
`/usr/lib/libvirt`, depends on Debian's AppArmor rule for that folder and on virtiofsd
≥ 1.13, and SELinux on Rocky is unknown. Details: the probe of 2026-12-15.

**E1, virtiofsd launched by devvm.** The later fix that N10 and the README name. libvirt's
kbase: with `<source socket=…/>` "socket permissions, the mount tag and all the virtiofsd
options are out of libvirtd's control" (quoted from the review; the kbase was not reread
for the follow-up). As the user, with `--translate-uid/--translate-gid squash-guest`, it
closes setuid, device nodes and file capabilities like V2, at today's speed, with no root
process for the share and no sudo (P-14). devvm takes over what libvirt did: launch one
virtiofsd per share before every QEMU start, set the socket's ACL, stop the VM before a
revert. Without devvm's virtiofsd the VM does not start (fails closed).

**V3, session mode.** libvirt's kbase: "In unprivileged mode (qemu:///session), mapping
user/group IDs is available (since libvirt version 10.0.0)" and "The root user (ID 0) in
the guest will be mapped to the current user on the host"
(https://libvirt.org/kbase/virtiofs.html). formatdomain says of `idmap` only "Since
10.0.0" (https://libvirt.org/formatdomain.html, Filesystems). Not probed: moving devvm to
session mode changes networking and every `virsh -c` call; too large for a share fix.

**N1, 9p.** formatdomain: "For driver type virtiofs, only passthrough is supported";
`mapped`: "The source is accessed with the permissions of the hypervisor (QEMU process)";
`squash`: "Similar to 'passthrough', the exception is that failure of privileged
operations like 'chown' are ignored." Under system mode the QEMU process is
`libvirt-qemu`, so files on the host would not be the user's: fails (e). The guest image
cannot mount 9p at all.

**S1/S2, sshfs started by the host.** `sshfs -o passive` exists in 3.7.3 ("communicate
over stdin and stdout bypassing network"). The host runs `socat` between its
`sftp-server` and `devvm ssh sshfs -f -o passive :DIR /mnt/ssh`; nothing listens on a
port. All writes are the user's. But the guest names the path, and plain `sftp-server`
serves anything the user can read; `bwrap` confines it (P-7). Mount as the machine's user,
not root: with root and `allow_other`, symlinks failed for everyone. Checkout is about
3 times slower than virtiofs. Containers would need FUSE (C5), which F16 rules out.

**S3, reverse sshfs.** Unprivileged FUSE mounts are `nosuid,nodev` (P-8: a setuid-root
`sh` from the machine ran as the user's uid). Safe, but the work lives in the machine:
fails (a).

**F1, bindfs.** `bindfs -o allow_other --chown-ignore FOLDER VIEW` as the user; the
backends share VIEW. `--chmod-filter=ug-s` did not strip the setuid bit on chmod in the
probe (root-made file stayed `-rwsr-xr-x U:G`); this is harmless to the host user, but
any other local user who can run the file gets the user's uid, so the folder's own modes
must keep others out (A); the option does not do what its name suggests, unexplained.
The view must lie under a `0700` directory (such as `/run/user/U`): `default_permissions`
checks the view's modes, not those of the original path's parents, so a folder under a
`0700` home would otherwise become reachable (review S2; P-14 showed it for `libvirt-qemu`
once it could traverse `/run/user/U`). Root's `chown` fails
with EPERM even with `--chown-ignore` (the kernel's `default_permissions` check comes
first); in today's virtiofs share root's chown "works". Other local users reach the view
with the folder's permissions; the writes they are allowed are then done as the user
(A). Under rootless Podman, root-made files become the user's too (P-9), unlike plain
`keep-id`.

**R1–R3, network file servers.** Not probed. They add a listening service whose reach
must be limited (a socket reachable only by one machine: ssh port forwarding to a unix
socket in the machine would work for the client side, but CIFS and NFS clients in the
machine connect to TCP ports, which any local process can reach (A)). Containers cannot
mount them without `CAP_SYS_ADMIN` (A). rclone's modes and symlinks break git (D:
https://rclone.org/commands/rclone_serve_sftp/).

**Y1/Y2, sync.** Fast git in the machine and safe by design (unison's manual: "Unison does
not synchronize the setuid and setgid bits, for security"; `perms` default `0o1777`; the
Debian package's `unison-manual.txt`). But the host holds the work only after a sync. In
P-12 the VM's disk went back to a snapshot (a failed live revert left the disk reverted);
the next sync stopped with an archive mismatch and the host kept the newer work, so (a)
held, but the user had to act. mutagen: "the only permission that Mutagen propagates is
POSIX executability"; "Mutagen does not propagate raw file ownership or permissions"
(https://mutagen.io/documentation/synchronization/permissions). Not in Debian; not probed.

**C1–C5, containers.** Docker bind mounts have no id mapping: the options of `--mount
type=bind` are source, target, readonly, bind-propagation, bind-create-src,
bind-recursive (https://docs.docker.com/engine/storage/bind-mounts/); `userns-remap` is
daemon-wide: "If you enable user namespaces on the daemon, all containers are started
with user namespaces enabled by default", and "file ownership must be pre-arranged"
(https://docs.docker.com/engine/security/userns-remap/). Podman's `--mount ...,idmap`
exists (`man podman-run`, 5.4.2); explicit `--uidmap` was enough for rootful Podman (P-9).

## Probe log

Probe data lived in a folder under the user's home on the root file system (`ext4`,
`rw,relatime`, not `nosuid`/`nodev`), called PROBE here; uid/gid of the user shown as
U:G. Root tests as root in the machine with this script (`sec.sh DIR`):

```sh
cd "$1"
cp /bin/sh suid; chown root:root suid; chmod 4755 suid; echo "guest suid: $(stat -c '%A %u:%g' suid)"
echo "chmod roottrue rc: $(chmod 4755 roottrue 2>&1; echo $?) -> $(stat -c '%A %u:%g' roottrue)"
echo "mknod blk: $(mknod blk b 8 0 2>&1; echo $?)"; echo "mknod chr: $(mknod chr c 1 3 2>&1; echo $?)"
```

`roottrue` was made on the host first: `sudo install -o root -g root -m 0755 /bin/true
DIR/roottrue`. Git timings with `gt.sh REPO LABEL`: `git status` three times, `git
checkout -q v2.40.0`, `git status`, `git checkout -q master`, each timed in ms with
`date +%s%N`.

**P-1 VM.** `DEVVM_VCPUS=4 DEVVM_RAM_MB=4096 DEVVM_MOUNTS='source=PROBE/wrap,target=/srv/wrap'
devvm -n shr-lab create --no-agent` in PROBE/ws (upstream main 4d217cf). Then, with the VM
off, `<binary path='/usr/lib/libvirt/devvm-virtiofsd'/>` added to the `wrap` share and a
9p share added: `<filesystem type='mount' accessmode='mapped'>`. First start: `cannot
initialize fsdev 'fsdev-fs2': failed to open 'PROBE/p9': Permission denied` (home `0700`).
Moved to `/var/tmp`, started; in the guest: `mount: /mnt/p9: unknown filesystem type
'9p'`; `grep CONFIG_NET_9P /boot/config-6.12.113+deb13-cloud-amd64` → `# CONFIG_NET_9P is
not set`.

**P-2 root virtiofsd (V1).**
```
guest suid: -rwsr-xr-x 0:0
chmod roottrue rc: 0 -> -rwsr-xr-x 0:0
mknod blk: 0
mknod chr: 0
== host
-rwsr-xr-x 0:0 suid
-rwsr-xr-x 0:0 roottrue
brw-r--r-- 0:0 blk 8:0
crw-r--r-- 0:0 chr 1:3
```

**P-3 device node to the host disk (V1).** Host `stat -c %t:%T /dev/vda` → `fe:0`. Guest:
`sudo mknod disk b 254 0 && sudo chown U:G disk && sudo chmod 600 disk`. Host, as the
user: `dd if=disk bs=512 count=1 | sha256sum` → `bfc60863d977feee…`; `sudo dd if=/dev/vda
bs=512 count=1 | sha256sum` → `bfc60863d977feee…`. Node deleted at once.

**P-4 timings, V1 and guest disk.**
```
virtiofs-root: status 116 89 85 ms | checkout v2.40.0 2239 ms | status 390 ms | checkout master 2511 ms
guest-native:  status 12 13 14 ms  | checkout v2.40.0 348 ms  | status 15 ms  | checkout master 390 ms
```

**P-5 wrapper (V2).** `ps -o user,args -C virtiofsd`: `root … --shared-dir PROBE/ws`,
`<user> … --shared-dir PROBE/wrap --translate-…`.
```
guest suid: -rwsr-xr-x U:G
chmod roottrue rc: chmod: changing permissions of 'roottrue': Operation not permitted 1 -> -rwxr-xr-x 65534:65534
mknod blk: mknod: blk: Operation not permitted 1
mknod chr: mknod: chr: Operation not permitted 1
virtiofs-wrapper: status 126 132 137 ms | checkout v2.40.0 2245 ms | status 512 ms | checkout master 2552 ms
host: -rwsr-xr-x U:G suid; -rwxr-xr-x 0:0 roottrue; no blk, chr
```

**P-6 sshfs passive (S1).** Host: `socat EXEC:/usr/lib/openssh/sftp-server "EXEC:devvm -n
shr-lab ssh sshfs -f -o passive -o no_contain_symlinks :PROBE/ssh /mnt/ssh"` (through a
small script, since socat splits at `:`). Mount: `fuse.sshfs
(rw,nosuid,nodev,relatime,user_id=U,group_id=G)`. Root tests (an earlier mount by root
with `allow_other`):
```
chown: changing ownership of 'suid': Permission denied
guest suid: -rwsr-xr-x U:G
chmod roottrue rc: chmod: changing permissions of 'roottrue': Permission denied 1 -> -rwxr-xr-x 0:0
mknod blk: Operation not permitted; mknod chr: Operation not permitted
```
Without `no_contain_symlinks`: `git checkout` refused (`subprojects/git-gui`, `gitk`
"modified"); `readlink subprojects/gitk` → `Operation not permitted` (target
`../gitk-git`); `sshfs --help`: "contain_symlinks reject absolute symlinks and symlinks
containing .. (enabled by default; disable with no_contain_symlinks)"; Debian changelog
3.7.3-1.2: "add contain_symlinks option to prevent symlink escape attacks
(CVE-2026-47187)". Timing with the option, mounted by the machine's user:
```
sshfs-user: status 409 121 110 ms | checkout v2.40.0 6632 ms | status 391 ms | checkout master 7362 ms
```

**P-7 confinement (S2).** Server: `bwrap --ro-bind /usr /usr --symlink usr/lib /lib
--symlink usr/lib64 /lib64 --symlink usr/bin /bin --ro-bind /etc/passwd /etc/passwd
--ro-bind /etc/group /etc/group --proc /proc --dev /dev --bind DIR DIR --unshare-all
--die-with-parent --cap-drop ALL /usr/lib/openssh/sftp-server -d DIR`. Test from the host
with `sftp -D`: `ls` of the home shows only the path to DIR, `ls /etc` only
`group passwd`, `get ~/.bashrc` → "not found"; the plain server listed every sibling
folder. Over the mount: `sshfs-bwrap: status 363 145 115 ms | checkout v2.40.0 7255 ms |
status 609 ms | checkout master 7710 ms`.

**P-8 reverse sshfs (S3).** Host: `socat "EXEC:devvm -n shr-lab ssh
/usr/lib/openssh/sftp-server" "EXEC:sshfs -f -o passive -o no_contain_symlinks
:/home/dev/native PROBE/rev"`. `findmnt` → `fuse.sshfs rw,nosuid,nodev,relatime,user_id=U`.
A `-rwsr-xr-x root root` copy of `sh` made by root in the VM: `PROBE/rev/suidsh -c 'id
-u'` → U. Host-side git: `status 234 91 88 ms | checkout v2.40.0 5616 ms | status 613 ms |
checkout master 6241 ms`.

**P-9 containers.** Rootless Podman, `--userns=keep-id --user 0:0 -v PROBE/pod:/w`: setuid
copy `-rwsr-xr-x 100000:100000` on the host; chmod roottrue EPERM; mknod EPERM. Rootful
Podman, `sudo podman run --uidmap 0:200000:U --uidmap U:U:1 --uidmap U+1:200000+U+1:…
--gidmap …` (ubuntu:24.04): setuid copy `200000:200000`; chmod roottrue EPERM; mknod
EPERM; a file of uid U in the container → `U:G` on the host. bindfs view (needs
`user_allow_other` in `/etc/fuse.conf`): `bindfs -o allow_other --chown-ignore
--chmod-filter=ug-s PROBE/dock PROBE/dock-view` → `fuse
rw,nosuid,nodev,relatime,user_id=U,group_id=G,default_permissions,allow_other`. Docker
over the view: setuid copy `-rwsr-xr-x U:G`; chmod roottrue EPERM; mknod EPERM; timing
`docker-bindfs: status 46 30 28 ms | checkout v2.40.0 1047 ms | status 180 ms | checkout
master 1329 ms`; Docker plain bind of the same repository: `status 15 13 11 ms | checkout
v2.40.0 327 ms | status 155 ms | checkout master 526 ms`. Rootless Podman over the view:
setuid copy `U:G`.

**P-10 root virtiofsd over the bindfs view (F1 for libvirt).** The `wrap` share's
source set to the view, stock `/usr/libexec/virtiofsd` (root):
```
chown: changing ownership of 'suid': Operation not permitted
guest suid: -rwsr-xr-x U:G
chmod roottrue rc: … Operation not permitted 1 -> -rwxr-xr-x 0:0
mknod blk: Operation not permitted; mknod chr: Operation not permitted
virtiofs-root-over-bindfs: status 210 235 236 ms | checkout v2.40.0 3433 ms | status 412 ms | checkout master 3437 ms
host: -rwsr-xr-x U:G suid; -rwxr-xr-x 0:0 roottrue; no blk, chr
```

**P-11 unison (Y1).** `unison PROBE/uni ssh://shr-lab//home/dev/uni -sshcmd <script that
runs devvm -n shr-lab ssh> -batch -auto -times`; initial sync 7 s. In the VM:
`unison-guest-copy: status 10 10 10 ms | checkout v2.40.0 378 ms | status 157 ms |
checkout master 1127 ms`. After root made a setuid-root copy, a char node and a FIFO:
`skipped: chr (path /home/dev/uni/chr has unknown file type)`, same for the FIFO; host:
`-rwxr-xr-x U:G suid`.

**P-12 revert.** `devvm snapshot s1`, then in the VM `work.txt` and an edit, synced to
the host. `devvm reset -y s1` → `load of internal snapshot 's1' job failed: Error -5`;
virtiofsd log: `Migration failed: Failed to load state: Inode 3: Migration source has lost
inode 3` (files the guest had seen had been deleted on the host, the known separate
finding of 2026-12-15). After `devvm start`, the VM's disk was at s1 (`work.txt` gone).
Next sync: unison stopped with its archive-mismatch message ("Move the archive files on
each machine … Run unison again to synchronize from scratch"); the host still had
`work.txt` and the edit.

### Clean-up

`devvm -n shr-lab destroy -y` → `Destroyed shr-lab: the disk and 2 snapshot(s) are
removed`; `fusermount3 -u` of the view; `/usr/lib/libvirt/devvm-virtiofsd` removed;
`/etc/fuse.conf` restored from its copy; probe folders and the user's `~/.unison`
removed; packages installed for the probe purged again (`bubblewrap`, `sshfs`, `unison`,
`unison-2.53`, `bindfs`, `libfuse2t64`, all from the Debian 13 archive; in the VM `sshfs`
and `unison`, gone with the VM). Checked empty: `virsh -c qemu:///system list --all`,
`podman ps -a`, `sudo podman ps -a`, `docker ps -a`, `mount | grep -E 'fuse|cifs|nfs'`
(only `fusectl`), no `virtiofsd`, `socat`, `sftp-server`, `bindfs`, `unison` process,
`sudo find / -xdev \( -perm -4000 -o -perm -2000 \) -newer README.md -type f` empty.

## Follow-up probes (2026-12-16)

Answers to the review of the first version (blocking B1-B3, S1, S3). One VM `shr-lab`
(`DEVVM_SHARE_WORKSPACE=0 DEVVM_VCPUS=4 DEVVM_RAM_MB=4096 DEVVM_MOUNTS='source=PROBE/v1,target=/srv/v1'
devvm -n shr-lab create --no-agent`), then, with the VM off, three shares added to its
XML, so that all four run side by side on the same clone of `git/git`:

```xml
<filesystem type='mount' accessmode='passthrough'>   <!-- v2: V2, the wrapper -->
  <driver type='virtiofs'/><binary path='/usr/lib/libvirt/devvm-virtiofsd'/>
  <source dir='PROBE/v2'/><target dir='v2'/></filesystem>
<filesystem type='mount' accessmode='passthrough'>   <!-- f1: F1, root virtiofsd over the view -->
  <driver type='virtiofs'/><binary path='/usr/libexec/virtiofsd'/>
  <source dir='/run/user/U/devvm/shr-lab/f1'/><target dir='f1'/></filesystem>
<filesystem type='mount'>                            <!-- ext: E1 -->
  <driver type='virtiofs' queue='1024'/>
  <source socket='/run/user/U/devvm-sock/shr-lab/ext.sock'/><target dir='ext'/></filesystem>
```

`sec.sh` gained a fifth line: `cp /bin/true capbin; setcap cap_setuid+ep capbin` and
`getcap`; after each run `hostchk.sh` showed mode, owner and device numbers on the host
plus `getcap`, then reset `roottrue` and removed the files. Installed for the probe from
the Debian 13 archive and purged afterwards: `bindfs`, `libfuse2t64`, `acl`; in the guest
`libcap2-bin` (gone with the VM).

**P-13 timings, all four shares in one VM** (`gt.sh` as the machine's user; host busy
with another agent's tests):
```
v1:           status 420 105 87 ms  | checkout v2.40.0 2293 ms | status 354 ms | checkout master 2676 ms
ext:          status 414 110 95 ms  | checkout v2.40.0 2205 ms | status 316 ms | checkout master 2645 ms
f1:           status 470 130 110 ms | checkout v2.40.0 3073 ms | status 362 ms | checkout master 3688 ms
v2:           status 461 103 79 ms  | checkout v2.40.0 2311 ms | status 435 ms | checkout master 2567 ms
guest-native: status 195 12 11 ms   | checkout v2.40.0 468 ms  | status 157 ms | checkout master 606 ms
host-native:  status 29 28 28 ms    | checkout v2.40.0 325 ms  | status 149 ms | checkout master 476 ms
```
The wrapper of the first probe failed the first start: libvirt calls the binary with
`--print-capabilities` alone (`devvm-virtiofsd: no --shared-dir`); the wrapper now passes
that call through.

**P-14 E1, virtiofsd launched by the user (finding B3).**

- Launch, no sudo: `/usr/libexec/virtiofsd --socket-path=/run/user/U/devvm-sock/shr-lab/ext.sock
  --shared-dir PROBE/ext --translate-uid squash-guest:0:U:4294967295 --translate-gid
  squash-guest:0:G:4294967295` (virtiofsd 1.13.2 accepts the count). Log: `Couldn't set
  the process uid as root: -1` (warning, sandbox `namespace` still used), `Waiting for
  vhost-user socket connection...`. The socket: `srwx------ U:G`.
- Socket missing: `virsh start` → `Failed to connect to '…/ext.sock': Permission denied`
  (behind `/run/user/U`, `0700`); later, with the path reachable and no virtiofsd,
  `Connection refused`. The VM stays shut off: fails closed.
- Reach: libvirt did not chown or label the socket; QEMU runs as `libvirt-qemu` and got
  `Permission denied` until `setfacl -m u:libvirt-qemu:x /run/user/U /run/user/U/devvm-sock
  /run/user/U/devvm-sock/shr-lab` and `setfacl -m u:libvirt-qemu:rw …/ext.sock`. A default
  ACL on the directory is not enough: virtiofsd creates the socket `0700`, so the mask
  turns it into `#effective:---`; the ACL must be set after each launch. Another user:
  `sudo -u nobody socat -u /dev/null UNIX-CONNECT:…/ext.sock` → `Permission denied`.
- AppArmor: QEMU's profile `libvirt-<uuid>` is in enforce mode, its `.files` list names
  no path under `/run/user`, no denial was logged, and QEMU connected. Why is not found.
- The ACL's side effect: with `x` on `/run/user/U` for `libvirt-qemu`, `sudo -u
  libvirt-qemu ls /run/user/U/devvm/shr-lab/f1` listed the bindfs view (its directory was
  `0775`); `nobody` got `Permission denied`. Sockets go to a directory of their own, views
  under `0700` directories.
- `sec.sh` as root in the VM on `/srv/ext`, and the host afterwards:
  ```
  guest suid: -rwsr-xr-x U:G
  chmod roottrue rc: chmod: changing permissions of 'roottrue': Operation not permitted 1 -> -rwxr-xr-x 65534:65534
  mknod blk: mknod: blk: Operation not permitted 1
  mknod chr: mknod: chr: Operation not permitted 1
  setcap: Failed to set capabilities on file … Operation not supported 1
  host: -rwsr-xr-x U:G suid; -rwxr-xr-x 0:0 roottrue; no blk; no chr; -rwxr-xr-x U:G capbin; getcap empty
  ```
  The same as V2 (below), and on `v1` the known result (setuid-root, `chmod` of `roottrue`
  to `-rwsr-xr-x 0:0`, real `blk 8:0` and `chr 1:3`).
- Snapshot: `devvm snapshot s1` of the running VM worked (virtiofsd logged `Failed to
  serialize inode …; marking as invalid` for files deleted on the host). Then `devvm
  reset -y s1`: QEMU restarts within the one libvirt call, the user's virtiofsd had exited
  at the disconnect (`Client disconnected, shutting down`), so `Failed to connect …:
  Connection refused`, VM shut off. Launched again with the VM off, the revert of s1 failed
  on `v1`'s root virtiofsd instead (`Error loading back-end state of virtio-user-fs device
  … (tag: "devvm-m1")`: inodes `hostchk.sh` had deleted, the known finding of P-12). Clean
  retry: fresh start, `devvm snapshot s2`, a file written to `/srv/ext` afterwards,
  virtiofsd launched with the VM stopped, `devvm reset -y s2` → `Reverted shr-lab to
  snapshot s2`; the file written after s2 is still in the folder (host is the truth), all
  four shares readable. A second launch while the first virtiofsd still runs fails:
  `Error creating pid file '….sock.pid': Resource temporarily unavailable`.
- Managed save: `virsh managedsave shr-lab` → saved; the user's virtiofsd exited.
  `virsh start` without it: `Connection refused`, VM stays off, save image kept; launched
  again, `virsh start` restored the saved state (`-incoming defer` in the QEMU log, the
  file written before the save readable).

**P-15 file capabilities (S1).** Inside the VM, `setcap` on the guest disk works
(`/tmp/capbin cap_setuid=ep`). On all four virtiofs shares (`v1` root virtiofsd, `v2`
wrapper, `f1` root virtiofsd over the view, `ext`): `Operation not supported`, `getcap`
on the host empty; libvirt starts virtiofsd as `virtiofsd --fd=34 --shared-dir DIR`,
without `--xattr`. Containers (`ubuntu:24.04`, root, the host's `setcap`, `getcap` and
`capsh` mounted read-only), same `sec.sh`:
```
C1 docker plain bind:          setcap 0 | host getcap: capbin cap_setuid=ep       (plus setuid-root, chmod roottrue, real blk/chr)
C3 rootless podman keep-id:    setcap 0 | host getcap -n: cap_setuid=ep [rootid=100000]
F1 docker / rootful podman / rootless podman over the view: setcap: Operation not permitted
```
Effect on the host, as the user: a `capsh` copy capped in C3 → `Current: =` (inert); the
same in C1 → `Current: cap_setuid=ep` (effective; removed at once). C1 writable shares
are refused by devvm today, so this is no gap in devvm, but a third reason, beside setuid
and device nodes, never to share writable folders with Docker as they are.

**P-16 does the bindfs view fail closed (B1)?** View `bindfs -o allow_other --chown-ignore
PROBE/f1src /run/user/U/devvm/shr-lab/f1` (`/run/user/U`: tmpfs `rw,nosuid,nodev`, `0700`).
VM stopped, then:

| state of the view | `virsh start` | `docker start` (container made with `--mount type=bind,src=VIEW,dst=/w`) |
|---|---|---|
| bindfs killed (`SIGKILL`), mount left (ENOTCONN) | `the virtiofs export directory '…/f1' does not exist` | `invalid mount config for type "bind": stat …/f1: transport endpoint is not connected` |
| `fusermount3 -u`: bare mount point | **started**, the bare directory shared | **started**, `/w` empty |
| mount point removed (as after a host reboot, `/run/user` is tmpfs) | `… does not exist` | `bind source path does not exist` |

Over the bare mount point root in the VM got `-rwsr-xr-x 0:0 suid`, `brw-r--r-- 0:0 8,0
blk` and `crw-r--r-- 0:0 1,3 chr` again, inert only because `/run/user` is `nosuid,nodev`,
and the machine's work landed in tmpfs, which breaks (a). So sharing VIEW itself is not
fail closed; sharing a subdirectory VIEW/NAME would be: without the mount it does not exist
(A, from the "does not exist" rows). Each failed libvirt start left the root virtiofsd of
the share listed before (`v1`) running as an orphan, so the next start failed with
`Cannot open log file: '…/shr-lab-fs0-virtiofsd.log': Device or resource busy` until it
was killed (the case devvm already checks before a start). Logout was not simulated:
this machine's only user session runs the probe; linger is off here (`loginctl
show-user`), so logind would remove `/run/user/U` at the last logout (A), which is the
"does not exist" row.

**P-17 containers over the view (B2).** Full `sec.sh`, root in the container:
```
rootful podman (sudo podman run --mount type=bind,src=VIEW,dst=/w):
  chown: changing ownership of 'suid': Operation not permitted
  guest suid: -rwsr-xr-x U:G
  chmod roottrue rc: … Operation not permitted 1 -> -rwxr-xr-x 0:0
  mknod blk: … Operation not permitted 1; mknod chr: … Operation not permitted 1
  setcap: … Operation not permitted 1
  host: -rwsr-xr-x U:G suid; -rwxr-xr-x 0:0 roottrue; no blk; no chr; capbin U:G, no capability
rootless podman --userns=keep-id --user 0:0: the same, chmod roottrue shows 65534:65534 inside
Docker over the view: the same as rootful podman
```

**P-18 a stalled bindfs (S3).** VM running with `f1` mounted; `kill -STOP` of bindfs
(state `T`). Each step timed from the host:
```
guest: timeout 10 ls /srv/f1         -> no answer; the host's timeout 40 ended the ssh (rc 124)
guest: ls /srv/ext (other share)     -> answered in 1 s
devvm status (timeout 60)            -> printed up to "Workspace:", then hung; rc 124, but the
                                        process stayed in state D, wchan request_wait_answer
                                        (fuse_do_getattr from stat of the share's source)
sudo timeout 15 find /run/user/U/devvm -maxdepth 3   -> rc 124
sudo timeout 10 stat VIEW            -> rc 124
devvm stop (timeout 150)             -> "shr-lab is still shutting down after 2 minutes", VM running
```
`kill -CONT`: within 5 s the stuck `devvm status` ended and the pending guest shutdown
completed (`shut off`). Nothing needed killing, but until then every root process that
walks into the view (backup, `updatedb`) hangs too (A for those, M for `find`).

**Clean-up.**
```
$ devvm -n shr-lab destroy -y
Destroyed shr-lab: the disk and 3 snapshot(s) are removed
```
Then the user's virtiofsd stopped, `fusermount3 -u` of the view, the socket, pid file and
directories under `/run/user/U` removed, `setfacl -b /run/user/U` (`getfacl` shows no
`libvirt-qemu`, mode `700`), `/usr/lib/libvirt/devvm-virtiofsd` removed, `/etc/fuse.conf`
restored (same sha256 as before), probe folders removed, `apt-get purge bindfs acl
libfuse2t64` (`Removing acl …`, `Removing bindfs …`, `Removing libfuse2t64 …`), and the
package list equal to the one taken before. devvm's per-name files `shr-lab.create.lock`
and `shr-lab.hostkey{,.pub}` (kept by `destroy`) removed. Checked empty: `virsh list
--all`, `docker ps -a`, `podman ps -a`, `sudo podman ps -a`; `mount | grep -E
'fuse|cifs|nfs'` only `fusectl`; no `virtiofsd`, `bindfs`, `socat` process; `sudo find /
-xdev \( -perm -4000 -o -perm -2000 \) -type f -newer README.md` and the same for `-type
b` empty.

## Open questions for the owner

- **1** Is sudo once acceptable for (c)? For VMs E1 needs none (P-14); F1 (one line in
  `/etc/fuse.conf`) and the wrapper (a file in `/usr/lib/libvirt`) need it. For containers
  that share writable folders through F1, the `fuse.conf` line stays. `user_allow_other`
  also lets every local user mount FUSE with `allow_other`.
- **2** Answered by E1 for VMs if the owner takes it: today's speed (P-13). For
  containers through F1: Docker checkout 1.05 s instead of 0.33 s, status 28 ms instead of
  11 ms; acceptable for (b)?
- **3** (e) "the same ownership on the host": should files root makes in the machine
  belong to the user on every backend (F1 gives that), or is uid 100000 under rootless
  Podman fine?
- **4** Should the device-node gap go into today's warning and N10 now, before a fix
  ("no device node" beside "not setuid or setgid to root")?
- **5** Should devvm share writable folders with Docker once F1 exists, instead of
  refusing them?
- **6** Snapshot revert and managed save: measured for E1 and for a root virtiofsd over the
  view (P-14). Still not probed: Rocky 9/10 (SELinux, `bindfs` from EPEL); Ubuntu 24.04
  (virtiofsd 1.10 has no `--translate-uid`, so E1 as probed does not run there (M-15 for
  the version)).
- **7** E1 means VMs with a writable share no longer start by libvirt alone (autostart,
  host boot, `virsh start`): only through devvm. Acceptable?
- **8** Several machines sharing one folder (a worktree's main `.git`): E1 gives each VM
  its own virtiofsd, F1 would share one view and must not unmount it at one machine's stop
  (review S8; not probed).
