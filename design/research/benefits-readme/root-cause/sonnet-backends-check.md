Verdict: the owner is right. The new README's first screen never says there are three backends. Its first screen is also more libvirt-only than upstream's. The only container mention is a bullet at lines 56-57, and no first-screen statement says VMs are one backend of three. (Paths: new = /home/dev/devvm/.worktrees/readme-benefits/README.md; upstream = `git show upstream/main:README.md`.)

1. First screen (new README lines 1-63, before the second `##` at line 64; the first `##` is Prerequisites):
- No sentence says devvm has three backends. Podman and Docker are not named in prose except in the one bullet below.
- Lines 56-57 are the only container mention: "[Machines in containers](#machines-in-containers): most of the same commands, without snapshots, with Podman or Docker, where KVM is not available or a VM is too heavy." It is the 4th of 5 bullets under "Further:", after the VM-only material.
- Line 3 opens "devvm gives a git checkout a virtual machine of its own (libvirt/KVM)". Lines 3-8, 26-33 and 35-47 are about VMs, so a reader meets the product as a VM tool.
- Line 7 says "Docker runs inside the VM". That is a guest feature of the libvirt backend, not a backend.

2. Libvirt-only statements stated generally (new README):
- 3-4, 6, 22-24: "a virtual machine of its own", "the VM", "VM per branch", "runs Debian 13 ... or Ubuntu or Rocky". Containers also use debian/ubuntu/rocky images (lines ~1000+), but they are not VMs. The sentence is only "partly true".
- 5-6: "it is a whole machine, so ... privileged containers, kernel and system settings ... work in it as on a server". It does not hold for containers (shared host kernel, lines ~1002-1008). The "whole machine" and kernel claim is false there.
- 7-8: "Docker runs inside the VM, so that nobody needs membership in the host's `docker` group". Wrong for the Docker backend, which needs that group (line 97, README line ~1004).
- 15: `devvm reset` "back to clean" in the code block, and 12: "snapshot 'clean'". Containers have no snapshots and `reset` is refused (README ~line 980).
- 27-28: "what it breaks is the VM, which `devvm reset` brings back". Not for containers.
- 19-21: the shared checkout is read-write and "a commit made in the VM is a commit in the host repository". With Docker, or Podman run as root, shared folders are read-only and `create` refuses a writable one (README ~lines 1047-1050), so this does not hold there.
- 26: "`sudo` without a password and may use Docker". Docker inside a container is not established. It is unverified, so treat it as VM-only.
- 29-33: "The VM gets none of the host's credentials". This is probably fine for containers too, but the text says VM.
- First steps, 147: "shows the VM's size ... 8 cores, 16384 MB and an 80 GB disk". For containers there is no disk size (README ~1063-1064, "there is no disk size"). Lines 151-152, 156 ("`docker` work without a password") and 158-159 (`reset` to snapshot "clean") are VM-only.
- Usage 170, 173-174, 189-191, 193-201, 203-215 are all VM-only: snapshot, reset, save, libvirt NAT, `virsh suspend`, libvirt's save directory. They are in a section with no hint that containers differ. Only line 169 (`ls`) is generic.
- Lines 66-67, 92 (100 GB/VM, 80 GB elsewhere) and 156-159 add more VM-only claims in Prerequisites and First steps. Line 94 gives containers one optional bullet.

3. Upstream main:
- Its first screen (lines 1-19) has no container or Podman mention at all. Line 3 starts "libvirt/KVM virtual machines for development and tests", and lines 6-9 and 11-15 make the same VM-only claims. Upstream's Prerequisites (lines 54-60) does mention containers, and a section "Machines in containers" exists at line 603.
- Upstream's Usage (167-212) has the same VM-only content, with the same lack of a hint about containers.
- Comparison: equal to slightly better for the new README on discoverability, because it adds one link bullet (new 56-57) to the container section and "optional" Prerequisites text at line 94-100. It is worse on accuracy: its first screen claims more (credentials, `reset` as a safety net, "whole machine" for agents, Docker group avoidance, read-write shared checkout, "no docker group needed"), and those claims are false or unqualified for containers. Net: upstream is plainly VM-first. The new draft is VM-first with more false-for-containers claims, so I rate it worse on correctness and equal on prominence.