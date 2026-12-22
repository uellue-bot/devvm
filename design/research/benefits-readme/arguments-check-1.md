# Check of the arguments (step 8, blind check)

Written by an agent on 2026-12-18 in the worktree of branch `why-a` (f9c3479). Not reviewed by a
person. Sources: `arguments.md` rows A1 to A35 and its list of events, checked against `devvm`,
`defaults.env`, `images`, `install.sh`, `cloud-init/user-data.tmpl`, `.devvm/`,
`.github/workflows/tests.yml`; readers from `readers.md`; `inventory.md` and `spares.md` used only
to find lines. `README.md` and `docs/` were not used. Run: `tests/run.sh unit` (661 passed,
0 failed, 0 skipped, exit 0).

Columns: **true** yes / doubt; **recognised** yes / unclear / no (by the row's readers);
**duplicate-of** an earlier id; compelling and relevance stay empty (no row is ranked).

| id | true | recognised | duplicate-of | compelling | relevance | note |
|---|---|---|---|---|---|---|
| A1 | doubt | yes |  |  |  | two clones on one branch share a machine name |
| A2 | doubt | yes |  |  |  | VM: root can reach host root via libvirt-served shares |
| A3 | doubt | yes |  |  |  | agent machines take a token per machine too |
| A4 | yes | yes | A2 |  |  | same for R2: Docker in the machine, not workstation |
| A5 | doubt | yes |  |  |  | uid/gid below 1000 become 1000 in the VM |
| A6 | doubt | yes |  |  |  | per user and per machine; environment can raise them |
| A7 | yes | yes |  |  |  | `snapshot -u` exists, VM only |
| A8 | yes | unclear |  |  |  | R8 yes; R2 may already use an agent |
| A9 | doubt | yes |  |  |  | rootful Docker/Podman refuse the default shared checkout |
| A10 | yes | yes |  |  |  | host differences (shares, snapshots) belong to R11's limits |
| A11 | doubt | unclear |  |  |  | `--trust-unread-definition` skips the showing; R6 unclear |
| A12 | yes | unclear |  |  |  | R4, R8 yes; R2 may not know agent forwarding |
| A13 | yes | unclear |  |  |  | scope matches code; terms foreign to R2 |
| A14 | yes | yes |  |  |  | `save` VM only, as scoped |
| A15 | yes | yes |  |  |  | `cp` with docker cp's rules, machine running |
| A16 | yes | yes |  |  |  | bind mounts refused, share off, -A refused |
| A17 | yes | yes |  |  |  | install.sh, setup, create end with Next |
| A18 | doubt | yes |  |  |  | DEVVM_MOUNTS can share any host folder, e.g. `~` |
| A19 | yes | yes |  |  |  | install line per family; other hosts get Debian's |
| A20 | yes | unclear |  |  |  | R2 never picked a cloud image |
| A21 | doubt | yes |  |  |  | broken Docker is only reported, create does not fail |
| A22 | yes | unclear |  |  |  | host key pinned; trust-on-first-use rarely felt by R2 |
| A23 | doubt | yes |  |  |  | shared folders not reverted; only home repos listed |
| A24 | yes | yes |  |  |  | true without `--no-wait`; overlaps A21 |
| A25 | yes | yes |  |  |  | defaults 8, 16384 MB, 80 GB; Enter confirms |
| A26 | yes | yes |  |  |  | profile script cds into the workspace |
| A27 | doubt | yes |  |  |  | prune keeps images of the last 7 days and DEVVM_IMAGE |
| A28 | yes | unclear |  |  |  | shared workstation not in R2's profile |
| A29 | yes | yes |  |  |  | as stated; `--gpu` refused for VMs |
| A30 | yes | yes |  |  |  | shared incl. `.git`; `push`/`fetch` when unshared |
| A31 | doubt | yes |  |  |  | devvm gives the machine no push credentials |
| A32 | yes | yes |  |  |  | reset, push to unshared VM, exit status |
| A33 | yes | yes |  |  |  | config.env, provision.sh, commands.sh read |
| A34 | yes | yes |  |  |  | six parts, `--parts`; ordinary machines only |
| A35 | doubt | yes |  |  |  | e2e runs on GitHub runners, not devvm machines |

## Doubts, with source and corrected wording

- **A1** (`devvm:734`, `devvm:1073`): the name is the repository's folder name plus the branch, with
  punctuation turned into `-`; two clones of one repository on the same branch, or branches that
  differ only in punctuation, get the same machine. Wording: "Each branch of a checkout, and each
  of its worktrees, gets a machine of its own ...; separate clones on the same branch share one
  unless given `-n` or `devvm use`."
- **A2** (`devvm:2206-2227`, `devvm:2255-2266`): on a VM whose shares libvirt serves (virtiofsd
  older than 1.13, devvm run as root, a VM made earlier), root in the VM can leave a setuid-root
  program in a writable shared folder: then it is root on the workstation in effect. Scope: "VM:
  not root on the workstation where devvm serves the shares (A13), or with no writable shared
  folder; otherwise a warning."
- **A3** (`devvm:6127-6132`, `devvm:6176-6183`, `devvm:6516-6535`): agent machines also need no new
  login, through `setup-dev --claude-token-file FILE` per machine; for ordinary machines the token
  is sent only when the part `claude` is chosen. Scope: "ordinary machines: `DEVVM_CLAUDE_TOKEN_FILE`
  in `site.env`, sent by `setup-dev` with the part claude; agent machines: `--claude-token-file`."
- **A5** (`devvm:1110-1113`): a host uid or gid below 1000 becomes 1000 in the VM, so the owner
  differs. Scope: add "for a host user with uid and gid of 1000 or more".
- **A6** (`devvm:173`, `devvm:999-1007`, `defaults.env:15-19`): `site.env` is each user's own
  (`~/.config/devvm/site.env`) and the environment can set `DEVVM_MAX_*` above it; the limits are
  per machine, not a total. Wording: "Each user can set, in their site settings, upper limits per
  machine for CPUs, memory and disk that a project's settings cannot raise."
- **A9** (`devvm:2159-2205`, `devvm:4200-4206`): with Docker (unless rootless or userns-remap) or
  Podman run as root, `create` refuses the default writable shared checkout; the switch alone
  works only with rootless Podman or `DEVVM_SHARE_WORKSPACE=0`. Scope: add "a writable shared
  folder only with rootless Podman (or Docker that maps ids); otherwise make it unshared".
- **A11** (`devvm:3479`, `devvm:3586-3602`): `--trust-unread-definition` trusts the content without
  showing it. Wording: "... only after it was shown and the person said they trust exactly that
  content, or after they said they trust it unread (`--trust-unread-definition`)."
- **A18** (`devvm:2007-2064`, `defaults.env:82-91`): `DEVVM_MOUNTS`, also from a project's
  `config.env`, can share any host folder writable (e.g. `source=~`), which may hold keys or
  logins. Scope: add "and folders that `DEVVM_MOUNTS` shares".
- **A21** (`devvm:4734-4736`, `defaults.env:62-67`): `wait` prints "Docker is installed but not
  working" and `create` goes on; Docker is there only while `DEVVM_PACKAGES` keeps `@docker`.
  Wording: "`sudo` works, and Docker is installed and checked (a failed check is reported) when
  `create` returns ..."; scope "VM (Docker, unless a project drops `@docker`)".
- **A23** (`devvm:4909-4924`, `devvm:5035-5114`, `devvm:4889-4895`): the revert covers the VM's
  disk only, not the shared checkout or other shared folders (S12); the list before it covers
  git repositories directly in the VM user's home, not other files; where QEMU cannot snapshot a
  running VM with shares (Ubuntu 24.04's), there is no "clean" to return to. Wording: "The machine's
  disk returns to its fresh state with one command; `reset` first lists unpushed or changed work in
  the git repositories of the machine's home and asks. Shared folders keep their state."
- **A27** (`devvm:5550-5590`): `prune` keeps base images changed in the last 7 days and the image of
  the current `DEVVM_IMAGE`. Wording: "... unused system images older than a week go with `prune`."
- **A31** (`devvm:3459-3662` messages, `devvm:4661-4671`): devvm clones without credentials and
  places none; pushing from inside needs credentials that someone else puts there (an agent
  machine's enrolment, or the person). Wording: "... clones its repository itself; with credentials
  given to the machine (for example by the site's enrolment), it can push from inside."
- **A35** (`.github/workflows/tests.yml:60-132`, `.devvm/provision.sh:1-4`): CI's end-to-end jobs
  run on GitHub's ubuntu-26.04 runners, not in devvm machines; "in its own machines" holds for
  development (devvm's `.devvm/` makes its VM a devvm host with nested VMs). Wording: "devvm can be
  developed in its own VM, which is a devvm host; unit tests run without VMs (661 passed here),
  end-to-end tests with real VMs and containers in CI for three guests."

## Events and open rows

- **E1:** confirmed. Without libvirt's packages and no container tool, `setup` prints the install
  line, the group and stops with "Nothing was written" (`devvm:460-467`, `devvm:149-166`).
- **E2:** confirmed. Default pool `/var/lib/libvirt/images/devvm` (`devvm:459`); `mkdir` as the user
  fails and `setup` names `sudo install -d -o USER POOL` (`devvm:541-545`), or `sudo chown` for a
  folder it cannot write (`devvm:548-555`).
- **E1b:** confirmed. With a container tool and libvirt missing, `setup` says libvirt is needed only
  for VMs, offers `~/.local/state/devvm` (`devvm:461-463`) and ends "Next: ... create --backend
  TOOL" (`devvm:571-575`, `devvm:589-590`).
- **E3:** confirmed. On a first run Enter answers yes (`devvm:474-475`, `devvm:501-509`); a plain
  `create` in a checkout then refuses and names `--no-agent` (`devvm:4444-4448`).
- **E4:** confirmed, with a narrower condition: only where devvm serves the shares itself
  (`share_base_check`, `devvm:2303-2332`), AppArmor has `network_v9/af_unix`, libvirt reports the
  apparmor model and `DEVVM_APPARMOR_CHECK` is not 0 (`devvm:2375-2380`); the two `sudo` lines are
  printed at `devvm:2399-2400`; no command removes the file (no other use of `share_aa_file`).
- **E5 / S9:** confirmed. The checkout, `.git` included, and a linked worktree's common git folder
  are shared writable (`devvm:1992-2005`); `print_shares` names only the folders (`devvm:2079-2084`).
- **E6:** confirmed. `destroy` keeps an ordinary machine's host key, removes an agent machine's
  (`devvm:5260-5266`; containers `devvm:4343-4344`; help `devvm:1534`).
- **S11:** confirmed for VMs: devvm only starts the libvirt network (`devvm:3227-3242`,
  `devvm:4606`). Containers differ: Podman publishes sshd on 127.0.0.1, Docker gets a network of its
  own without traffic between containers (`devvm:4235-4244`, `devvm:4290`); what they reach outward
  is not settled either.
- **S12:** confirmed. `reset` reverts the VM's snapshot (`devvm:5095`); the shared checkout is the
  host's and skipped in the list of what would be lost (`devvm:4923-4924`).
