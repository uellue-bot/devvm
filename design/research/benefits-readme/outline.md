Derived by an agent (the session of the benefits run, Claude Opus 5.5) on 2026-12-22 from commit f9c3479 of modama-rdm/devvm main; valid for that commit; not a source.

# Outline of the new README

Two documents:
- `README.md`, written anew (Fable): what a reader needs to decide and to get started.
- `docs/reference.md`, **moved, not written anew**: the old README from "## Prerequisites" to its end, with its own section names, so that the section names devvm's messages cite ("Machines in containers", "Agent machines", "The guest's image", "Development with Claude Code", "A VM from a remote", "Shared folders", …) still exist, in that file. Moved by the session before the draft; corrected where the inventory found the old text wrong (`--help` outside a repository is no longer a defect; the QEMU user on Rocky is `qemu`, not `libvirt-qemu`). Neither written anew nor fact-checked in this run; a later run takes it. devvm's messages and comments that say "README" for these sections are listed in the hand-over (changed by nobody in this run).

## README.md sections, in the order of a reader's questions

1. **devvm** (first screen, at most about 300 words): what it is (product statement, first sentence; names the three backends once: libvirt VM by default, Podman or Docker container); whom it is for (someone who works with a coding agent and wants it out of reach of the rest of the workstation, without becoming a virtualization expert); what that reader does today without it (runs the agent on the workstation and relies on the tool's own prompts; or a dev container, or libvirt or Docker by hand) and what devvm takes off them (A1 with A3's mechanism; then A4/A5, A7 in a line); where the first steps start. Pressure points: A1 (A3 as its mechanism), A5, A7.
2. **What devvm takes off you** — wording: "What it settles" (third person; no "you" outside steps): the reader's questions from spares.md as short paragraphs or a table (question → without devvm → with devvm), C1, A3/C2, A4, C3, C4, A6, A8, C5, C6, C8. "What a product hides stays hidden": no list of the libvirt/virtiofsd/AppArmor workarounds; one line that host-specific cases are handled and named where they need the reader (link to reference "Prerequisites", "Shared folders").
3. **A first machine** (first steps, "you" allowed): prerequisites in a few lines (Debian/Ubuntu apt line, the libvirt group; Podman alternative; full list → reference "Prerequisites"); install (clone, `install.sh`, `devvm setup`, the pool fix it may ask for); `devvm create` in the checkout; `devvm setup-dev`; `devvm ssh`, `claude`; back to clean (`reset`, `snapshot dev`); remove (`destroy`). The smallest real example; each step with how to know it worked.
4. **Which machine when**: VM (default: own kernel, full root, Docker and Compose, snapshots; needs KVM and the libvirt group) / Podman container (rootless, light, GPU; no snapshots, no Docker inside) / Docker container (docker group, GPU; writable shares only where Docker maps ids). Then what the machine gets of the workstation: shared checkout (default), unshared with push/fetch (D1), agent machine (D2). Pressure points A9, A10, D1, D2.
5. **What it does not protect**: the writable shared checkout (git hooks, `.devvm/`, project files the host runs later); Docker's daemon is root and the `docker` group is root-equivalent; a container shares the host's kernel; libvirt shares served by root on old virtiofsd (warned); anything named in `DEVVM_MOUNTS`. Source: inventory H, N; reference "Shared folders", "Machines in containers".
6. **Everyday commands**: one short table of the commands (from `devvm --help`), with `devvm help` for the rest; D3 (one machine per branch, `use`), D4 (`test`), D7 (`save`), D8 (guests), D5 (project `.devvm/`), D6 (site limits) in one line each with a link.
7. **Where is the rest**: links into `docs/reference.md` sections.
8. **Updating** (`devvm update`, `version`, `--version`) — short.
9. **Developing devvm**: `tests/run.sh`, hooks, CI in three lines, link to reference "Developing devvm".
10. **Licence**: MIT (`LICENSE`); help: the issue tracker of modama-rdm/devvm.

## Coverage, inventory → text

| Inventory area | Where |
|---|---|
| A Install, update, version | §3 (install), §8 (update, version); details reference "Installation" |
| B Site setup and settings | §3 (`devvm setup`), §6 (D6 limits, settings layers in a line); reference "Configuration" |
| C Names and addressing | §2 (A4), §6 (D3); reference "VM names" |
| D Guest image and provisioning | §2 (C5), §4 (Docker in VMs), §6 (D8); reference "The guest's image"; tools/image-entry and end-of-support test: left out of README, because maintainer-only (reference "Developing devvm") |
| E Create and lifecycle | §3, §6; status, ip, wait, save in §6 table |
| F Snapshots and reset | §2 (C4), §3; reference "Usage" |
| G Test runs | §6 (D4); reference "Test runs" |
| H Shared folders | §2 (A6, C3), §5; AppArmor, old VMs switched, per-share status: "handled, not the user's concern", reference "Shared folders" |
| I push/fetch | §4 (D1); reference "Without a shared checkout" |
| J SSH safeguards | §1, §2 (A3); text sanitising, connection sharing: handled, reference |
| K cp | §2 (A6), §6; reference "Copying files" |
| L From a remote | §4 (D2); reference "A VM from a remote" |
| M Agent machines | §4 (D2); reference "Agent machines" |
| N Containers | §4, §5; GPU §4; reference "Machines in containers" |
| O setup-dev | §3, §2 (A8); `--parts` in a line; reference "Development with Claude Code" |
| P Project extension | §6 (D5); reference "Project configuration" |
| Q Host diagnostics | §2 (one line: devvm names the missing prerequisite and the fix), §3; details: handled, reference "Prerequisites" |
| R CLI conventions | §6 (`devvm help`); rest left out of README, because it is how the commands behave, not a decision for the reader |
| S Quality and development | §9 |
| Upgrading from the data management system's version | reference only (old README section kept there); question for the hand-over whether still needed |

Variants: backend (§1 once, §4), what the machine gets (§4), guest (§6), host families (§3 line + reference), setup-dev parts (§3 line), GPU (§4).

## Coverage, text → inventory

Every section above rests on inventory rows (named in the table) or arguments.md ids. Nothing planned without a row.
