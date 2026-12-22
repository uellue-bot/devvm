Derived by an agent (the session of the benefits run, Claude Opus 5.5) on 2026-12-22 from commit f9c3479 of modama-rdm/devvm main; valid for that commit; not a source. A later run checks it against the code before reusing it. Not confirmed by the owner (away during the run).

# Product statement

**devvm is a command-line tool that gives each git checkout its own Linux machine to work in — a libvirt/KVM virtual machine by default, or a Podman or Docker container — set up with the checkout, Docker and, on request, Claude Code, so that the work and a coding agent can do anything inside it while the workstation's other files and the user's keys stay out of its reach.**

(Corrected in step 10: the first wording said "and other people's services"; the machine's network is not restricted, `defaults.env` 43, so services reachable over the network are in reach. devvm's commands act only on the named machine; that is A4, not isolation.)

- "command-line tool", "each git checkout its own machine": one machine per checkout, named `<repo>-<branch>` (inventory C, `devvm` 1069-1106).
- "libvirt/KVM … by default, or Podman or Docker": `--backend`, `DEVVM_BACKEND`, default libvirt (variants.md, backend axis; `defaults.env`).
- "with the checkout": shared at `/workspaces/<folder>` by default (inventory H; `DEVVM_SHARE_WORKSPACE=1`).
- "Docker": `@docker` in the default packages of VMs (inventory D, `defaults.env`); not inside containers (inventory N, refusals: Docker inside a container machine is refused).
- "on request, Claude Code": `devvm setup-dev` (inventory O).
- "anything inside it": passwordless sudo, docker group (inventory D, admin group).
- "other files, keys … out of reach": only the shared folders are shared; no SSH agent, X11 or credentials forwarded (inventory J; I "Upstream credentials stay on the host"); "other people's services": the machine is a separate machine; devvm acts only on its own named machines and lists them (inventory C `ls`). Scope note: a writable shared checkout is in reach by design, including its git hooks; Docker's daemon is root on the host (inventory N).
- Purpose: [answered] owner-notes: "let you work freely without having to constantly worry about maintaining barriers and enforcing rules"; "having anything out of reach that could cause more damage than what one is willing to absorbe"; "the least amount of fuss -- it should "just work"".

## Variants, per axis (the main axis first)

1. **Backend** (main axis): **libvirt/KVM VM** (default): a whole machine with its own kernel, full root, Docker inside, snapshots, reset, save, `devvm test` with reset; needs KVM, libvirt and the `libvirt` group. **Podman** container: rootless, no special group or root, light on RAM, the host's NVIDIA GPU with `--gpu`, sshd on 127.0.0.1; no snapshots, reset, save, no Docker inside. **Docker** container: needs the `docker` group (root-equivalent on the host); own network; GPU with `--gpu`; writable shares refused unless Docker maps user ids. Sources: variants.md; inventory N; [answered] owner-notes (VM: "different kernel", "full root"; container: "go easy on RAM", "the host GPU … sharing it with users", "without special groups or root privileges").
2. **What the machine gets of the workstation**: shared checkout (default) / unshared, commits by `push` and `fetch` (`DEVVM_SHARE_WORKSPACE=0`) / made from a Git remote (`create --from`), cloning its work repository itself / **agent machine** (`create --agent --from`): shares nothing, no git identity, no forwarded agent, no shared Claude token; the site's enrolment by `setup-dev`. Sources: variants.md (workspace, machine kind); inventory I, L, M.
3. **Guest**: debian:13 (default), ubuntu:22.04/24.04/26.04, rocky:9/10; any cloud image URL (libvirt) or OCI reference (containers). amd64 only. Source: `images`, variants.md.
4. **Host**: Linux (Debian, Ubuntu, Rocky families; others get Debian's hints), x86_64. Source: variants.md host family; `devvm` 48-166.
5. **Development setup parts**: git, screenshots, claude, kaizen, mattpocock, openspec; default all. Source: inventory O.

## What it is not

- Not a devcontainer implementation: it reads the devcontainer `mounts` syntax only (inventory H, `DEVVM_MOUNTS`); no devcontainer.json.
- Not a sandbox for the shared checkout: what is shared writable is writable from inside (inventory H; README "Shared folders").
- Not for Windows or macOS hosts, nor arm64 (variants.md: Linux, amd64 only).
- No graphical interface; no GPU for VMs (specified as "not yet", inventory N).
- It does not push upstream from a shared or unshared machine: credentials stay on the host (inventory I); agent machines push with the credentials their enrolment brings (inventory M).

## Differences

- **Old README's opening:** "libvirt/KVM virtual machines for development and tests …": names only the libvirt backend in its first sentence; containers arrived with 05370d4 (#30, 2026-12-15) and are mentioned first at line 662. The opening says nothing of the why (the agent's reach, the life-cycle commands).
- **Old README:** "Like a devcontainer, but a whole machine" — holds for the default backend only, not for container machines (05370d4).
- **Repository description (GitHub):** not read (no API reads allowed in this run).
- **design/requirements.md, Demand:** names the devcontainer comparison and Docker Compose; says nothing of containers as a backend in the demand, though F16 has them (05370d4).
- **The variants list and this statement agree**: backend axis and default, guests, workspace modes, agent machines, GPU containers only. The variants list adds axes that are configuration, not product variants (libvirt URI, who serves shares, AppArmor check, run as): they go to the body or the reference, not the statement.
