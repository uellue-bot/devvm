# Shared folders without root on the host: options and recommendation

Research note, 2026-12-16. **Not reviewed by a person; written in the agent machine
`werkstatt-dev`.** Probed on Debian 13 (kernel 6.12, libvirt 11.3.0, virtiofsd 1.13.2,
Podman 5.4.2, Docker 26.1.5), guest Debian 13 from `devvm create --no-agent`.

## For people

**New gap first.** Root in a libvirt VM can also create **device nodes** in a writable
shared folder, owned by anyone it likes. In the probe, root in the VM made a block device
node for the host's system disk, owned by the host user; the host user then read the raw
disk without sudo (same hash as `sudo dd` of the disk). With write access to the node that
is root on the host. This is a second gap beside the setuid one (N10), with the same
cause: libvirt runs virtiofsd as root. Today's warning names only setuid.

**Recommendation: one mechanism for every backend, a `bindfs` view of each writable
shared folder, run by the user on the host.** devvm mounts the folder a second time
through `bindfs` (a FUSE file system that runs as the user), and every backend shares
that view with what it uses today: virtiofs for libvirt, bind mounts for Podman and
Docker. Every write from the machine is then done by a process of the user: files that
root in the machine makes belong to the user on the host, chmod of a root-owned file
fails, device nodes cannot be made, and the view is `nosuid,nodev`. Probed on all four
backends with the same result.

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
| git checkout of 1,649 files, in the machine | 3.4 s (today 2.2 s) | 1.05 s (plain bind 0.35 s) | as Docker (assumed) | as Docker (assumed) |
| devvm code | about 150 lines plus tests, shared by all four (estimate) | | | |

The strongest argument against: an extra user process sits in the path of every file
operation. If it is not running (host reboot, crash, `devvm start` that forgot it), the
machine sees an empty or dead folder, and if devvm ever shared the bare mount point,
the protection would be gone without anyone noticing. devvm has to check the view before
every start and in `status`. And git in a VM gets about 1.5 times slower than virtiofs
today (3.4 s against 2.2 s for the checkout).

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
  milliseconds. Host native: status 11, checkout 369 / 529. Guest native (VM disk): status
  12, checkout 419 / 518 (M, P-4).

## Matrix

### A. Safety and ownership

| Option | Who writes on the host | setuid-root possible | device nodes | confined to the folder | who else can reach it |
|---|---|---|---|---|---|
| V1 virtiofs, libvirt system, root virtiofsd (today) | root; root-made files are `0:0` | **yes**, also chmod of an existing root file (M, P-2) | **yes**, real nodes, any owner (M, P-2, P-3) | yes, virtiofsd's sandbox (A) | that VM only (vhost-user socket) (A) |
| V2 virtiofs + setpriv wrapper (drops to the folder's owner, `--translate-uid squash-guest`) | user; root-made `U:G` | no (M, P-5) | no, EPERM (M, P-5) | yes (A) | that VM only (A) |
| V3 virtiofs under `qemu:///session` | user; guest root maps to the user (D: libvirt kbase virtiofs) | no (A: same as V2) | no (A) | yes (A) | that VM only (A) |
| V4 `<idmap>` under system mode | — virtiofsd refuses `--uid-map` as root (M-15) | | | | |
| N1 9p, `accessmode='mapped'` | the QEMU user (`libvirt-qemu`), not the user (D: formatdomain "accessed with the permissions of the hypervisor") | no, mode stored in xattrs (A) | no, stored as regular files (A) | yes (A) | that VM only |
| S1 sshfs in the machine, passive, host `sftp-server` as user | user; root-made `U:G` | no (M, P-6) | no, EPERM (M, P-6) | **no**: the server serves every path the user can read (M, P-7) | that machine, through devvm's ssh stdio channel |
| S2 as S1, server in `bwrap` | user | no (M, P-7) | no (A, as S1) | yes: only the folder, `/usr`, `/etc/passwd`, `/etc/group` (M, P-7) | that machine |
| S3 reverse: host mounts the machine's folder with sshfs | user (FUSE client) | runs, but as the user: mount is `nosuid,nodev` (M, P-8) | inert (`nodev`) (M, P-8 mount options) | yes | the user on the host |
| **F1 bindfs view** of the folder, user FUSE with `allow_other`, shared by any backend | user; root-made `U:G` | no; chmod of a root file EPERM (M, P-9, P-10) | no, EPERM (M, P-9, P-10) | yes (the view of one folder) | every local user and root, with the folder's own permissions (`default_permissions`) (M mount options; A for other users) |
| R1 Samba, unprivileged `smbd` on a high port | user (A) | depends on unix extensions and `create mask` (A) | no (A) | yes, one share (A) | **network**: other VMs on the libvirt network, containers, local users, unless tunnelled over ssh to 127.0.0.1 (then all local users) (A) |
| R2 NFS (NFS-Ganesha 6.5; unfs3 not in Debian 13; `rclone serve nfs` not in Debian's rclone 1.60) | Ganesha: root unless squashed (A) | with `root_squash` no (A) | (A) | export (A) | network, as R1 (A) |
| R3 `rclone serve sftp/webdav` | user | no: fixed file modes 666/777 (D: rclone serve sftp) | no | yes (A) | stdio (`--stdio`, D) or network |
| Y1 unison over devvm's ssh | user | no: setuid/setgid not propagated (D: unison manual, `perms` default `0o1777`; M, P-11) | no: skipped as "unknown file type" (M, P-11) | yes | that machine |
| Y2 mutagen | user (D: mutagen "Permissions": only executability propagated) | no (D) | not stated (D) | yes | that machine (A) |
| C1 Docker bind mount (today: writable refused) | **root**; root-made `0:0` (M-15) | yes (M-15) | probably yes: `CAP_MKNOD` is in Docker's default set; the device cgroup stops use inside the container, not on the host (A) | yes | that container |
| C2 Docker `userns-remap` | subordinate ids of the remap user; the VM user's files too (D: userns-remap) | no (D) | no (D: "inability to use the mknod command") | yes | that container; daemon-wide setting for all containers (D) |
| C3 rootless Podman `--userns=keep-id` (today) | user for the machine user; root-made **100000:100000** (M, P-9) | no (M, P-9) | no, EPERM (M, P-9) | yes | that container |
| C4 rootful Podman `--uidmap 0:200000:… --uidmap U:U:1` | user for the machine user; root-made 200000:200000 (M, P-9) | no (M, P-9) | no (M, P-9) | yes | that container |
| C5 FUSE (sshfs) inside a container | — needs `/dev/fuse` and `CAP_SYS_ADMIN` (A); F16 forbids added capabilities | | | | |

### B. Speed, data, cost and fit

| Option | git in the machine (checkout / status) | from the host side (d) | where the data lives (a) | sudo (c) | new dependencies | libvirt / Docker / rl Podman / rf Podman | maturity, known problems |
|---|---|---|---|---|---|---|---|
| V1 today | 2,239 / 85 (M, P-4) | native | host | no | — | yes / – / – / – | inode loss breaks snapshot revert (M, P-12); no host-side inotify in the guest (A) |
| V2 wrapper | 2,245 / 132 (M, P-5) | native | host | **once** (install the wrapper) | `setpriv` (util-linux), virtiofsd ≥ 1.13 | yes / – / – / – | AppArmor rule `/usr/lib/libvirt/* PUxr` must stay (M-15); SELinux on Rocky not probed; Ubuntu 24.04 has virtiofsd 1.10 (M-15); a snapshot from before the switch brings root virtiofsd back (M-15) |
| V3 session | as V1 (A) | native | host | no | libvirt ≥ 10.0 for idmap (D) | VMs in session mode only | no libvirt NAT network in session mode; needs passt or a setuid bridge helper (A); all of devvm's libvirt code assumes `qemu:///system` |
| N1 9p mapped | not measured: the Debian cloud kernel has no 9p (`# CONFIG_NET_9P is not set`, M, P-1) | files owned by `libvirt-qemu`; the user cannot edit them without changing modes (A) | host | no | a guest kernel with 9p | yes / – / – / – | QEMU could not open a folder under a `0700` home (M, P-1); 9p is known to be slow for many small files (A) |
| S1 sshfs passive | 7,362 / 110 (M, P-6) | native; guest sees host edits up to 20 s late (`dcache_timeout` default 20, D: `sshfs --help`) | host | no | `sshfs` in the image (3.7.3, Debian), `socat` or similar on the host | yes / – (C5) / – / – | Debian's fix for CVE-2026-47187 rejects `..` symlinks by default; git.git's checkout failed until `-o no_contain_symlinks` (M, P-6); a dropped ssh link leaves a dead mount (A) |
| S2 sshfs + bwrap | 7,710 / 115 (M, P-7) | native | host | no | `bubblewrap` 0.12.0 on the host (Debian) | as S1 | as S1 |
| S3 reverse sshfs | native in the machine | 6,241 / 88 from the host (M, P-8) | **machine**: fails (a) | no | `sshfs` on the host | yes / yes / yes / yes (A: needs only ssh) | fails (a): destroy or revert loses the work |
| **F1 bindfs view** | VM over root virtiofsd: 3,437 / 235 (M, P-10); Docker: 1,047 / 28 (M, P-9) | native (the original folder) | host | **once** (`user_allow_other`) | `bindfs` (Debian 1.14.7, libfuse2; upstream 1.18.4 per Debian's tracker in a search result, page not read) | yes / yes / yes / yes (M, P-9, P-10) | process must run while the machine runs; ENOTCONN when it dies (A); snapshot revert over FUSE not probed |
| R1 Samba | not probed | native | host | no (high port) (A) | `samba` 4.22 (Debian) | VMs only without capabilities: a CIFS mount in a container needs `CAP_SYS_ADMIN` (A) | network reach; auth to manage (A) |
| R2 NFS | not probed | native | host | Ganesha usually root (A) | `nfs-ganesha` 6.5 | VMs only (A) | as R1 |
| R3 rclone | not probed | native | host | no | `rclone` 1.60 (Debian) | VMs only (FUSE/mount) | exec bits lost and symlinks become `.rclonelink` files (D) — breaks git |
| Y1 unison | native: 378 / 10 (M, P-11) | native | **both**, host only after a sync | no | `unison` 2.53 on host and in every image, same version both sides (A) | yes / yes / yes / yes (A: only ssh needed) | revert of the machine: unison stopped with an archive mismatch and kept the host's work, but needs a manual resync (M, P-12); conflicts when both sides edit; `.git` synced while git runs (A) |
| Y2 mutagen | native (A) | native | both | no | not in Debian; GitHub binaries only; not probed | yes / yes / yes / yes (D: mutagen supports docker transport) | as Y1 (A) |
| C1–C4 bind mounts | native: Docker plain bind 327 / 15 (M, P-9) | native | host | no (C2: yes, daemon config) | — | containers only | C2 changes every container of the daemon (D) |

### C. Maintenance cost (estimate)

Lines are rough estimates for devvm, code plus tests; Werkstatt needs nothing in any
option, since agent machines share no folder (`spec.md`, "What an agent machine does not
get").

| Combination for all four backends | devvm lines | mechanisms | installed or kept in step outside devvm | failure modes the user meets |
|---|---|---|---|---|
| **F1 bindfs everywhere** | ~150 + ~100 tests: mount the view per writable share at create/start, unmount at stop/destroy, refuse start without it, `status`, `setup` step | **1** | `bindfs`; one line in `/etc/fuse.conf` | view not mounted (start refuses, says how); view died while running (ENOTCONN, `devvm stop`/`start`); `fuse.conf` line missing |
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
probe (root-made file stayed `-rwsr-xr-x U:G`); this is harmless (setuid to the user),
but the option does not do what its name suggests, unexplained. Root's `chown` fails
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

## Open questions for the owner

- **1** Is sudo once acceptable for (c)? Both F1 (one line in `/etc/fuse.conf`) and the
  wrapper (a file in `/usr/lib/libvirt`) need it; no probed option that keeps
  `qemu:///system` and today's speed avoids it. `user_allow_other` also lets every local
  user mount FUSE with `allow_other`.
- **2** Is 3.4 s instead of 2.2 s for a checkout of 1,649 files in a VM acceptable for (b)?
  If not: the wrapper for libvirt and bindfs for containers (two mechanisms).
- **3** (e) "the same ownership on the host": should files root makes in the machine
  belong to the user on every backend (F1 gives that), or is uid 100000 under rootless
  Podman fine?
- **4** Should the device-node gap go into today's warning and N10 now, before a fix
  ("no device node" beside "not setuid or setgid to root")?
- **5** Should devvm share writable folders with Docker once F1 exists, instead of
  refusing them?
- **6** Not probed and worth a probe before building F1: snapshot revert and managed save
  of a VM whose virtiofsd serves a FUSE mount; Rocky 9/10 (SELinux, `bindfs` from EPEL);
  Ubuntu 24.04.
