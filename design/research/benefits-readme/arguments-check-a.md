# Check of the arguments (step 8)

Not reviewed by a person. Checked against the code of branch `why-b` (equal to `upstream/main` at f9c3479 plus the research files), 2026-12-18. Readers as in `readers.md`, section "After the round": R2 is a colleague who runs a coding agent directly on the workstation, a novice with Docker and virtualisation. Sources: the files `devvm`, `defaults.env`, `images`, `cloud-init/user-data.tmpl`, and the output of `./devvm --help` and `devcontainer up --help`.

"recognised" is judged for the first reader the row names. Where a row names several readers, the note says if another reader would judge differently.

| id | true | recognised | duplicate-of | compelling | relevance | note |
|---|---|---|---|---|---|---|
| P1 | doubt | yes | | | | Network is not limited; the machine reaches what the workstation reaches |
| P2 | doubt | yes | | | | Needs `devvm setup` first; containers get no Docker |
| P3 | yes | yes | | | | Token opt-in; agent machines run the enrolment instead |
| P4 | doubt | unclear | | | | Names carry no user; on a shared host a colleague's machine can be addressed |
| P5 | doubt | yes | | | | A Docker machine refuses the writable shared checkout by default |
| P6 | yes | yes | | | | R2 has never taken a snapshot; reset after the agent fits |
| P7 | doubt | unclear | | | | R10: yes. Docker create refuses the default shared checkout |
| P8 | yes | yes | | | | Not tried on real GPU hardware; the scope says so |
| P9 | yes | yes | | | | Scope wrong: another Linux gets Debian's line, marked (`devvm:154`) |
| P10 | doubt | yes | | | | Worktree machines share the main repository's git directory, writable |
| P11 | yes | yes | | | | |
| P12 | yes | yes | | | | |
| P13 | yes | yes | | | | |
| P14 | yes | unclear | | | | R8: yes; R2 rarely knows agent forwarding |
| P15 | doubt | yes | | | | "Account of its own" is the enrolment's, not devvm's |
| P16 | doubt | yes | | | | `DEVVM_MOUNTS` can still share host folders |
| P17 | yes | unclear | | | | R2 never shared a folder into a VM by hand |
| P18 | doubt | unclear | | | | devcontainers also run on rootless Podman (`--docker-path`) |
| P19 | yes | unclear | P9 | | | Before of R2 is bare metal, not libvirt by hand |
| P20 | yes | unclear | P9 | | | Same point as P9, counted against the manual way |
| P21 | yes | unclear | P5 | | | P5 and P2 already say ssh knows address and waits |
| P22 | doubt | unclear | | | | destroy's output says what it removed, not what it keeps |
| P23 | doubt | unclear | | | | Limits live in each user's own site.env |
| P24 | yes | unclear | | | | R5: yes; R2 does not know "kernel" or "capability" |
| P25 | yes | yes | | | | "No group" part repeats P18 for R10 |
| P26 | doubt | yes | | | | Container images are tags; packages come from live repositories |
| P27 | yes | yes | | | | |
| P28 | doubt | yes | | | | Same settings, not the same machine |
| P29 | yes | yes | | | | |
| P30 | yes | yes | | | | |
| P31 | doubt | unclear | | | | R8: yes. `devvm ssh` passes the session unfiltered |
| L1 | yes | yes | | | | `devvm:2082` prints "writable" only |
| L2 | doubt | yes | | | | Rootless Docker exists, and devvm recognises it |
| L3 | yes | yes | | | | `devvm:472-475, 501-509, 4444-4448` confirmed |
| L4 | doubt | yes | | | | Only for the libvirt default pool; container hosts' pool is in home |
| L5 | yes | yes | | | | Empty parts list means every part (`defaults.env:89`, `devvm:6355`) |

## Rows doubted

### P1
- **Claim:** "in a devvm machine it reaches the machine, and of the workstation only the folders shared into it" (set against "every server its user can reach").
- **Code:** the VM sits on libvirt's network `default` (`defaults.env:43`, `devvm:3227-3242`), with no outbound filter; a Podman machine reaches what the host reaches. The servers the user reaches over the network are still reachable from the machine, only without the user's keys (`cloud-init/user-data.tmpl:2-5`). The opt-in Claude token is a credential inside it (`defaults.env:80-84`, line 83: "Anything running in the VM can then use the token"). With a linked worktree, the main repository's git directory is shared too (`devvm:1996-2004`).
- **Corrected:** "… in a devvm machine it reaches the machine and the folders shared into it, and the network without your SSH keys or credentials."

### P2
- **Claim:** "One command, `devvm create`, makes the machine ready to log in to; … [it] sets up the account with the person's ids, sudo and Docker."
- **Code:** without `~/.config/devvm/site.env`, every command but help stops with "Missing … site.env, run: devvm setup" (`devvm:876-883`). On a first run of `setup`, Enter at the agent question means yes, and then `create` in a checkout refuses (`devvm:472-475, 4444-4448`; L3). A container gets no Docker (`devvm:4219-4229`).
- **Corrected:** "After a one-time `devvm setup`, one command, `devvm create`, makes the machine ready to log in to …; in a VM it also installs Docker."

### P4
- **Claim:** "So nobody has to pick their own out of a list of ids, or risks stopping someone else's."
- **Code:** the name is `<repository>-<branch>` with no user part (`devvm:1070-1074`). `ls` and the commands look up libvirt domains by name across the whole connection (`devvm:1584, 5466`). On a shared host with `qemu:///system`, two colleagues with the same repository and branch get the same name, and the second one's `stop` or `destroy` acts on the first one's machine (`devvm:5237-5269`: no owner check).
- **Corrected:** "… so nobody has to pick their own out of a list of ids. On a shared computer, colleagues with the same repository and branch get the same name: use `devvm use` or `-n`."

### P5
- **Claim:** "the checkout is in the machine at `/workspaces/<folder>`" (scope: machines made from a checkout, by default).
- **Code:** for Docker without id mapping, or rootful Podman, `create` refuses a writable shared folder and names `DEVVM_SHARE_WORKSPACE=0` or `--backend podman` (`devvm:2159-2174, 2185-2193, 4200-4204`).
- **Corrected:** same wording, with the scope "VMs and rootless Podman by default; with Docker the checkout is pushed or copied instead".

### P7
- **Claim:** "`create --backend podman` or `docker` makes the machine a container, and afterwards the same commands work" (scope lists the refusals: snapshots, reset, save, Docker inside).
- **Code:** in a checkout with the defaults, `create --backend docker` on an ordinary (rootful) Docker refuses the shared checkout (`devvm:4200-4204, 2185-2193`).
- **Corrected:** add to the scope: "Docker without id mapping refuses the writable shared checkout; use `DEVVM_SHARE_WORKSPACE=0` or Podman".

### P10
- **Claim:** "several pieces of work run side by side without touching each other."
- **Code:** for a linked worktree, `create` shares the main repository's git directory writable at its host path (`devvm:1996-2004`). The machines of all worktrees of one repository share its objects, refs, config and hooks.
- **Corrected:** "Each branch or git worktree gets a machine of its own, with its own disk and snapshots, so that several pieces of work run side by side; the machines of one repository's worktrees share its git directory."

### P15
- **Claim:** "it clones its work from a Git remote and works under an account of its own."
- **Code:** devvm makes the same VM user as for any machine (`DEVVM_VM_USER`, `defaults.env:61`). The agent account of `setup` is only used to name a remote's owner in the trust question (`devvm:515-516, 3332`). An account of its own comes from the site's enrolment that `setup-dev` runs (`devvm:6491-6499`), not from devvm.
- **Corrected:** "… it clones its work from a Git remote, without credentials; the site's enrolment, run by `setup-dev`, gives it an account of its own."

### P16
- **Claim:** "the machine cannot touch the workstation's files."
- **Code:** `DEVVM_SHARE_WORKSPACE=0` removes only the shared checkout; bind mounts of `DEVVM_MOUNTS` are still made (`devvm:1989-2006`; refused only for agent machines, `devvm:2040-2047`).
- **Corrected:** "… the machine cannot touch the workstation's files, as long as `DEVVM_MOUNTS` names no host folder."

### P18
- **Claim:** "With a devcontainer, the person must be in the group `docker`."
- **Code:** `devcontainer up --help` offers `--docker-path` ("Docker CLI path"), and Podman can be named there; devvm's code does not bear on this either way.
- **Corrected:** "A devcontainer with Docker needs the group `docker`, which is as good as root on the workstation; a devvm VM needs the group `libvirt` only, and a Podman container no group at all."

### P22
- **Claim:** "`devvm destroy` … after asking, and says what it keeps."
- **Code:** the question and the final line name only what is removed (`devvm:5247, 5269`); what is kept is in `./devvm --help` ("keeps base image and host key").
- **Corrected:** "`devvm destroy` removes the machine with its disk, snapshots and volumes after asking; its help says what it keeps."

### P23
- **Claim:** "the owner of a shared computer can cap it for everyone."
- **Code:** `site.env` is the invoking user's own file, `~/.config/devvm/site.env` (`devvm:173`), and the environment can also set the limits (`defaults.env:15-16`; the environment is restored last, `devvm:858, 1007`). Each user can raise or remove their own cap. Only a project's file cannot raise them (`devvm:999-1006`).
- **Corrected:** "… instead of decided from a manual; a person's site settings cap every machine they make, and a project cannot raise the cap."

### P26
- **Claim:** "each a dated build with its checksum, so that test runs repeat."
- **Code:** for VMs, yes (`images:18-23`). For containers, the `oci` entry is "a tag that its publisher keeps updated" (`images:12-13`). In both, the packages are installed at create from the distribution's live repositories (`cloud-init/user-data.tmpl:22`, `package_update: true`).
- **Corrected:** "… for a VM, a dated build checked by its checksum, so that test runs start from the same image; a container starts from the distribution's current image."

### P28
- **Claim:** "so that a colleague's `devvm create` gives the same machine."
- **Code:** the project file is overridden by the environment (`devvm:858, 1007`), sizes are capped by each person's site limits (`devvm:999-1006`), packages come from live repositories (`cloud-init/user-data.tmpl:22`), and a site with agent machines as default refuses the create (`devvm:4444-4448`).
- **Corrected:** "… so that a colleague's `devvm create` makes the machine with the same settings and set-up."

### P31
- **Claim:** "Text that comes from inside a machine reaches the terminal as printable characters only" (scope: all backends).
- **Code:** `vm_text` (`devvm:381-383`) filters names, reports and messages that devvm prints (unpushed work, `cp`, the enrolment's output). `devvm ssh` hands the session to ssh unchanged (`devvm:1794-1800`), so a login or `devvm ssh CMD` shows the machine's output as it is.
- **Corrected:** "What devvm itself reports from inside a machine (names, the unpushed-work list, `cp`'s and the enrolment's messages) reaches the terminal as printable characters only; a login with `devvm ssh` shows the machine's output as it is."

### L2
- **Claim:** "Docker's service runs as root."
- **Code:** devvm recognises rootless Docker and userns-remap as mapping ids (`devvm:2163-2166`).
- **Corrected:** "A container shares the workstation's kernel; Docker's service runs as root unless it is set up rootless."

### L4
- **Claim:** "The folder `setup` offers for the machines' disks cannot be made by the person."
- **Code:** on a libvirt host the offered folder is `/var/lib/libvirt/images/devvm` (`devvm:459`), which a user cannot make, so setup stops with `sudo install -d …` (`devvm:541-545`). On a host with only Podman or Docker it is `~/.local/state/devvm` (`devvm:463`).
- **Corrected:** "On a host with libvirt, the folder `setup` offers for the disks cannot be made by the person; …"
