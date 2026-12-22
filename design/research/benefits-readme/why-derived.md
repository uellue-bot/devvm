Derived by an agent (the session of the benefits run, Claude Opus 5.5) on 2026-12-22 from commit f9c3479 of modama-rdm/devvm main; valid for that commit; not a source. A later run checks it against the code before reusing it and never quotes it as the owner's or as a record.

# Why devvm exists: what the session derived

The owner's own words are in `why.md`. This file holds the `[record]` lines (other texts, with who wrote them), the `[derived]` lines (the session's reading of code and history) and the `[assumed]` lines (guesses).

**Is the why thin? No.** First-hand words (owner-notes.md) say what was done before (agents on bare metal in VS Code, then devcontainers, libvirt through virt-manager), what was wrong with it (too much in reach; devcontainers too narrow for Docker Compose work, a dense configuration file, no life-cycle commands, opaque container hashes and the fear of hitting someone else's container; libvirt: how to get in and get files in and out), whom devvm is for (a colleague who works with agents, uneasy, "not ready to become a containerization and virtualization expert"; novice users) and its point for that person (let the agent work freely without watching it or maintaining barriers; "it should just work"). Left open: what holds a user back from switching (anxiety), for whom devvm is not, and whether the owner wants the motive "pathfinder for the institute" in public text.

## Before

- [record] The requirements' demand: "a devcontainer is not enough when the work needs Docker Compose orchestration (membership in the `docker` group is effectively root), privileged containers, kernel and system settings, system-wide installs, or a coding agent that is free to do all of that, while its mistakes must not hit the host" (design/requirements.md, "Demand"; reconstructed by an agent, commit c9f72ab with an agent's trailer, citing the README).
- [derived] Doing nothing / unprotected: run the agent on the workstation as the user, with every file, key and token of the user in its reach (owner-notes "bare metal"; devvm's own counter-mechanisms: `devvm` ssh options forbid agent and X11 forwarding, agent machines get no git identity or token; inventory).
- [derived] Relying on the agent tool's own safeguards (permission prompts, instructions): named by the owner as the weak alternative; devvm's barrier is the VM or container boundary instead.
- [derived] Writing the libvirt, Podman or Docker commands by hand (virt-install with a cloud image, cloud-init user-data, ssh keys, shared folders; `podman run` / `docker run` with ports and mounts), or a devcontainer (devcontainer.json and the devcontainer CLI or VS Code).

## Push

- [record] A first user's notes (modama-rdm/devvm#16, written by a colleague, not the owner): they liked the guidance after `install.sh` and after `create`, found a README paragraph on linked worktrees unclear, and wanted to leave out parts of `setup-dev` ("I don't always need claude, but git identity is almost always useful").
- [derived] The history begins with one need: running the data management system's services and Docker-based tests isolated from the host (e11fd57, 2026-10-27), then a generic tool for any repository within a week (8d96122, 65f2b6e).

## Pull

- [derived] What devvm offers against the before, from the code: one command per life-cycle step (create, ssh, cp, snapshot, reset, save, destroy, ls, prune) for three backends; machines named after the project and branch, listed with `devvm ls` with a mark on the checkout's own; the checkout shared at `/workspaces/<folder>` as in a devcontainer; snapshots and `reset` that first list unpushed work; no host credentials in the machine by default; `setup-dev` installing Claude Code and the git identity.

## Anxiety

- [derived] What the code and the old README address that a switching user might worry about: unpushed work lost on `reset` (reset lists it and asks); a writable shared checkout lets the machine change the host's files and git hooks (create says what it shares and warns; the README discussed it); Docker's daemon is root (the README and `start` warn about the FORWARD policy).
- [assumed] A newcomer may fear that a VM is slow or heavy to set up; not on record.

## Habit

- [assumed] What keeps people on bare metal: it already works, and the editor's agent integration runs there. Not on record beyond the owner's "pretty much everyone will run bare metal agents unless …".

## For whom, and for whom not

- [record] The requirements' users table (agent-reconstructed): developer with worktrees and a VM each; developer with a coding agent; test runner; tester of a fixed commit; developer with a long-lived VM; agent that pushes by itself (agent machine); host owner limiting sizes; devvm developer.
- [derived] Not for: Windows or macOS hosts (the code needs Linux with KVM for libvirt; Podman or Docker for containers; the README's prerequisites name Linux distributions only); arm64 hosts (images are x86_64; to be checked in the inventory).

## The variants

- [derived] Backend axis: libvirt (default) / podman / docker (`--backend`, `DEVVM_BACKEND`). Mode axis: shared checkout (default) / unshared with push and fetch / from a remote (`--from`) / agent machine (`--agent`). Guest axis: Debian 13 default, Ubuntu, Rocky. To be confirmed by the variants list (step 5).
- [record] PR #30's commit message (agent-written): "Without libvirt's prerequisites, devvm still works with Podman or Docker."

## No longer needed

- [derived] Knowing virt-install's options, cloud-init, how to find the VM's address and log in with a verified host key, how to share a folder with matching owners, how to take and revert snapshots, which container is one's own: settled by devvm's defaults and commands (to be counted in spares.md, step 7).
