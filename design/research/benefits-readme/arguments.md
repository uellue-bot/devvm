Derived by an agent (the session of the benefits run, Claude Opus 5.5) on 2026-12-22 from commit f9c3479 of modama-rdm/devvm main; valid for that commit; not a source. A later run checks it against the code before reusing it.

# Arguments for devvm's README

Readers (readers.md): R0 the reader who lives in the before (a colleague who works with agents, uneasy, not a virtualization expert); R1 the first visitor; others by area. Kinds: **fixed** (the owner's `[answered]`/`[relayed]` words, borne out by the code), **counted** (a row of spares.md where devvm removes a counted event), **derived** (per variant, per area). Inventory rows: area letter and row name in inventory.md. No ranking (the owner's wish for this run).

## Fixed

| id | Argument (what the product does, and what that spares) | Reader | Scope | Mechanism | Source |
|---|---|---|---|---|---|
| A1 | The agent works in a machine of its own; what is not shared with it is out of its reach, enforced by the machine boundary and not by instructions to the agent or the agent tool's own prompts, so the reader can let it run without watching every step. | R0 | all backends; the shared checkout and named mounts are in reach by design | separate VM or container; only the checkout and `DEVVM_MOUNTS` shared | why.md Pull ("surround it with barriers … let it loose and not watch everything it does"; "mere instructions are a weak safeguard"); inventory H (Shared checkout, DEVVM_MOUNTS) |
| A2 | Inside, the agent may use sudo, install packages and run Docker, since none of that reaches the host. | R0 | sudo and Docker: libvirt VMs; containers have sudo, no Docker inside | passwordless sudo in the admin group; `@docker` default package (VMs) | why.md Pull ("let you work freely"); inventory D (Admin group per family, @docker per family), N (Refusals) |
| A3 | No key, token or login of the host user reaches the machine: devvm turns SSH agent, X11 and local-command forwarding off on every connection and refuses a configuration that would turn them on; credentials for pushing upstream stay on the host. | R0 | all backends; `-A` only by a site opt-in with a warning, never into agent machines | ssh options and `ssh -G` check | why.md Push ("a LOT of things are in reach"); inventory J (No agent/X11 forwarding, ssh -A by opt-in), I (Upstream credentials stay on the host) |
| A4 | Each machine has a readable name, by default the repository and branch; commands act on the current checkout's machine unless another is named, and `devvm ls` lists every machine on the host with a mark on this checkout's, so a reader does not identify containers by hash or stop someone else's by mistake. | R0 | all backends | naming `<repo>-<branch>`; `ls` with `*` | why.md Push ("opaque hashes", "afraid to accidentally misidentify a container"); inventory C (One machine per branch, devvm ls) |
| A5 | One set of commands covers the machine's whole life — create, log in, copy, stop, save, snapshot, reset, destroy, prune — for VMs and containers alike. | R0 | all backends; snapshot, reset, save: libvirt only | the `devvm` commands | why.md Push ("didn't have all the necessary commands to manage the life cycle"), Pull ("drive libvirt, podman and docker with just one command"); inventory E, F, N |
| A6 | Getting in and getting files in and out is settled: the checkout is shared at `/workspaces/<folder>` with the reader's own user id, `devvm ssh` logs in there with a host key devvm made and checks, and `devvm cp` copies the rest. | R0 | all backends; shared checkout by default | virtiofs or bind mount; generated host key; `cp` | why.md Push ("how to reach into the VM, how to get files in and out"); inventory H, J (Verified host key), K |
| A7 | No configuration file to write: `devvm setup` asks a few questions once, `devvm create` works with defaults (Debian 13, 8 cores, 16 GB, 80 GB) and says what it will share and how big the machine will be before it makes anything. | R0 | all backends | setup questions, defaults.env, size question | why.md Push ("one had to edit a dense configuration file"), Pull ("it should "just work""); inventory B (devvm setup, Defaults, Size asked at create), E (Says what it shares) |
| A8 | `devvm setup-dev` puts the git identity and Claude Code into the machine, and a stored Claude token on request, so work starts without setting up the agent by hand or logging in to it in every new machine. | R0 | ordinary machines (agent machines use the site's enrolment) | setup-dev parts; `DEVVM_CLAUDE_TOKEN_FILE` | why.md Pull ("enrolling sth that let's you get started with development right off the bat"), Push ("Logging in to claude over and over again was annoying"); inventory O |
| A9 | A VM is a whole machine: its own kernel, full root, Docker with Compose inside — for work that a container cannot hold. | developer with Compose or kernel needs; R0 | libvirt backend (default) | KVM VM; `@docker` | why.md Variants ("different kernel", "full root", "mimicks the bare metal layer"); Push ("limited by it being a container … docker compose"); inventory D |
| A10 | A container machine is lighter on memory, can use the host's NVIDIA GPUs without binding them to one machine (`--gpu`), and with Podman runs as the user without root or a special group. | R0 without the libvirt group; GPU users | Podman (rootless) and Docker; GPU: NVIDIA, containers only; Docker needs the `docker` group | `--backend podman|docker`, `--gpu` | why.md Variants ("go easy on RAM", "host GPU … keep sharing it", "without special groups or root privileges"); inventory N; owner-notes check ("--backend podman runs as the user without root") |

## Counted (spares.md, ordered by what they remove: goal undone, lookup outside, concept, recovery first)

| id | Argument | Reader | Scope | Mechanism | Source |
|---|---|---|---|---|---|
| C1 | Docker with Compose in the machine without handing over the host: devvm installs the guest family's Docker inside the VM, where by hand the choice is a privileged container or the host's Docker socket. | R0 | libvirt; refused (and said) in containers | `@docker` per family | spares.md row "Docker (with Compose)"; inventory D |
| C2 | Keys stay out without the reader checking their SSH configuration; a dev container in VS Code forwards the SSH agent by default. | R0 | all backends | as A3 | spares.md row "keep my SSH keys … out"; inventory J (duplicate in substance of A3, kept for the comparison) |
| C3 | What the machine writes into a shared folder cannot become a root-owned or setuid file on the host where devvm serves the share as the user; where it cannot, it warns, and Docker or rootful Podman get no writable share. | R0 | libvirt on `qemu:///system` with virtiofsd 1.13+ (served as the user); warning otherwise; containers: refusal where root maps to root | own virtiofsd as the user; refusals | spares.md row "Can what it writes … harm me"; inventory H (Shares served as the user, Fallback warning), N (Writable shares refused) |
| C4 | Back to a clean state without losing unpushed work: `create` takes a snapshot "clean", and `devvm reset` first lists changed files, commits on no remote and stashes in the machine, and asks. | R0 | libvirt only | snapshot, unpushed-work check | spares.md row "go back to clean"; inventory F |
| C5 | A fresh Linux from a known source: six named guests, each pinned to a dated build and checked by sha256 on download. | R0 | all backends (URL+sha256 for VMs, OCI for containers) | `images` table | spares.md row "Where does a fresh Linux come from"; inventory D |
| C6 | Ready means ready: `create` waits until the machine and the project's provisioning are done, then says the next command. | R0 | all backends | wait, next-step hints | spares.md row "How do I get in, and how do I know it's ready"; inventory E |
| C7 | Prerequisites in order: when something is missing, devvm prints the install line for the host's family, then the group, then the next command. | R0 | Debian, Ubuntu, Rocky hosts (others get Debian's line) | prerequisite hints | spares.md row "What do I install"; inventory Q |
| C8 | Removing is one command: `destroy` takes the machine, its disk and snapshots; `prune` the unused images; the help says what stays. | R0 | all backends | destroy, prune | spares.md row "What do I remove"; inventory E, D |
| C9 | The checkout's git works inside as on the host, linked worktrees and submodules included. | developer with worktrees | shared checkout | git dir shared at its host path | spares.md row "get my checkout in"; inventory H (Linked worktrees) |

## Derived (per variant, per area)

| id | Argument | Reader | Scope | Source |
|---|---|---|---|---|
| D1 | Without a shared checkout (`DEVVM_SHARE_WORKSPACE=0`), the machine shares nothing; `devvm push` and `fetch` move commits, so a fixed commit can be tested or work reviewed before it reaches the host. | tester of a fixed commit | unshared machines | inventory I; requirements users table |
| D2 | An agent machine (`create --agent --from REMOTE`) shares nothing, gets no git identity, forwarded agent or shared token, and clones its work from a remote; for an agent that pushes under an account of its own. | someone who lets an agent push by itself | agent machines | inventory L, M; why.md "Other words" (own account; Werkstatt) |
| D3 | One machine per branch or worktree by default, or one kept across branches with `devvm use`; machines live as long as wanted. | developer with branches; long-lived VM | all | inventory C; requirements F1 |
| D4 | `devvm test` runs the project's tests from the clean snapshot and exits with their status. | test runner | libvirt with reset; containers with `--no-reset` | inventory G |
| D5 | A project carries its settings, provisioning and commands in `.devvm/`, so colleagues get the same machine. | project maintainer | all | inventory P |
| D6 | A site file caps machine sizes that projects cannot raise. | host owner | all | inventory B (Site limits); why.md relayed F10 |
| D7 | `devvm save` frees a VM's memory and CPUs and survives a host reboot. | developer | libvirt | inventory E |
| D8 | Choice of guest: Debian 13 by default, Ubuntu or Rocky by short name, any cloud image or OCI image. | developer | per backend | inventory D |

## Pressure points (order)

A1, A3, A4, A5, A2, A6, A7, A8, A9, A10; then C1, C3, C4, C5, C6, C7, C8, C9 (C2 duplicates A3); then D1–D8. The first screen carries A1 (with A3 as its mechanism) and names the backend variants; A4/A5 follow it in the body's first section.

## Checked: two blind argument checkers (one Opus, one Sonnet; files argcheck-a.md, argcheck-b.md in the run's scratch folder)

Doubts and what became of each (corrected against the code; the corrected wording replaces the row's for the draft):

| id | Doubt (checker) | Verified | Corrected argument |
|---|---|---|---|
| A1 | network not restricted: a VM is on libvirt's NAT network, reaches what the host reaches (both) | yes, `defaults.env` 43 `DEVVM_NETWORK=default` | "The agent works in a machine of its own: files, keys and processes of the workstation that are not shared with it are out of its reach, enforced by the machine boundary and not by instructions …". The network goes to "what it does not protect". |
| A2 | writable shares reach the host; Docker inside only in VMs (both) | yes | "Inside, the agent may use sudo and install packages, and in a VM run Docker; that changes the machine, not the workstation, except the folders shared writable with it." |
| A3 | the Claude token reaches the machine on opt-in; `-A` on site opt-in; `DEVVM_MOUNTS` (both) | yes, `defaults.env` 80-84, `devvm` 1864-1882 | "By default no SSH key, login or token of the host user reaches the machine: …; a Claude token only where the user opts in." |
| A4 | `ls` lists libvirt's VMs of one connection and the user's own containers, not every machine (A); containers rarely R0's (B, recognised unclear) | yes, `devvm` 239-241, 5467 | "… `devvm ls` lists devvm's VMs and the user's own containers, with a mark on this checkout's." |
| A5 | snapshot, reset, save refused in containers (B) | yes (scope column said so) | the sentence names "snapshot, reset and save for VMs". |
| A6 | Docker without user namespaces and rootful Podman refuse a writable checkout (A) | yes, `devvm` 2199-2203 | "by default" and the body's container section carry it. |
| A10 | "lighter on memory" not shown by the code (B); rootless only for Podman (B) | yes: the owner's word, not the code's | dropped "lighter"; kept GPU and "Podman without root or a special group"; Docker needs the `docker` group. |
| C5 | container guests use the publisher's tag, not a pinned sha256 (both) | yes, `images` 12-13 | "VM guests are pinned to a dated build and checked by sha256; container guests use the distribution's own image." |
| D1 | `DEVVM_MOUNTS` still applied with an unshared checkout (A) | yes, `devvm` 2006 | "shares no checkout". |
| C2 | VS Code forwarding default not verified by the checker (A) | the walker's source (code.visualstudio.com) not re-read | kept only as comparison in the body, worded as "a dev container in an editor may forward it"; or left out. |

Duplicates: C2 = A3 (both); C1 = A9 (A) or A2 (B): C1 merged into A9; C8 = A5 (B): merged.
Recognised unclear: A4 (B), A10 (B), C2 (A), C3 (both), C5 (A), C9 (B): C3 to be worded in the reader's terms ("nothing it writes can become a program that runs as root on your computer") or kept to the body.
