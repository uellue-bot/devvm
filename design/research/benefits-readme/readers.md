Derived by an agent (the session of the benefits run, Claude Opus 5.5) on 2026-12-22 from commit f9c3479 of modama-rdm/devvm main; valid for that commit; not a source. A later run checks it against the code before reusing it.

# Readers of devvm's README

No stakeholder record exists. Sources: `why.md` (the owner's words), `design/requirements.md` "Users and use scenarios" (reconstructed by an agent), the first user's notes (modama-rdm/devvm#16, a colleague's text).

## R0 The reader who lives in the before (the profile the counts and the first reader use)

[answered] The owner names this reader: "A colleague who works with agents, in principle, got uncomfortable after realizing what could happen […], but also not ready to become a containerization and virtualization expert." Also "targeted at novice users, i.e. passing hallway test without needing to read up on virtualization on Linux."

- Knows: a shell on their Linux workstation (or a Linux server reached by ssh), git, their own repository, a coding agent (Claude Code or one in their editor), which they run on the workstation as themselves ("bare metal"); `sudo` for installing packages on their machine. [derived from the owner's description; the "shell and the thing it works on" rule]
- Has: a Linux x86_64 workstation where they may install packages; an SSH key; their repository checked out. [derived; the hardware conditions are the code's prerequisites]
- Has never done: set up a VM with libvirt or virt-manager by hand, written cloud-init, written a devcontainer.json, run Podman or Docker beyond perhaps `docker run` of someone's image, configured shared folders or SSH host keys for a VM. [derived from "not ready to become a containerization and virtualization expert"]
- Their task for the first steps: from the link to "logged in to a machine that has my checkout, with the agent installed, and the agent can do what it wants in there without reaching my files, keys and other people's work". [derived from the owner's "Bin ich schon drin? Das war ja einfach!" and the Pull lines]

## R1 The first visitor

Anyone who lands on the GitHub page (from the link the owner hands out, from Werkstatt's README, from a search) and has not decided to read on. Needs, in the first screen: what devvm is, whether it is for them, what it takes off them, where to start. [derived]

## Per variant and large area

| Variant / area | Reader | Marker, source |
|---|---|---|
| libvirt VMs (default backend) | R0; developer who needs Docker Compose, privileged containers, a different kernel, full root | [answered] owner-notes (VM: "different kernel", "full root", "mimicks the bare metal layer"); [record] requirements "Demand" |
| Podman and Docker containers | R0 without the `libvirt` group or KVM; someone who wants to go easy on RAM or share the host's GPU | [answered] owner-notes ("Container if I want to go easy on RAM…", "without special groups or root privileges") |
| Shared checkout, worktrees, one machine per branch | developer working on several branches | [record] requirements users table (F1, F2, F3) |
| Unshared: push and fetch | tester of a fixed commit | [record] requirements users table |
| From a remote, agent machines | someone who lets an agent push by itself; the Werkstatt user | [record] requirements users table (uellue-bot/devvm#3), F15 |
| Snapshots, reset, test runs | developer and test runner (human, script, CI) | [record] requirements users table (5baa2a1) |
| Site settings and size limits | host owner (an admin of a shared workstation) | [record] requirements users table (00393ca); [relayed] F10 |
| Project configuration (`.devvm/`) | a project's maintainer who sets up devvm for their colleagues | [derived] code: `devvm init`, `.devvm/config.env`, provision and commands |
| Development with Claude Code (`setup-dev`) | R0; a developer without an agent who wants only the git identity | [answered] owner-notes; [record] modama-rdm/devvm#16 (a first user) |
| Developing devvm | a contributor | [derived] tests, CI, hooks |
| Upgrading from the version in the data management system repository | users of the earliest version | [derived] README section; probably very few, a question for the hand-over |
