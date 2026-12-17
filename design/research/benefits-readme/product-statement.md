# Product statement (step 3)

Written by the session (an agent, Claude Opus 5.5) from `inventory.md`, the help (`./devvm --help`), `defaults.env`, `design/requirements.md` and the git log; not rated; not reviewed by a person.

Provenance of the sources: nearly every commit to `README.md`, `devvm`, `design/requirements.md` and `design/spec.md` carries a `Co-Authored-By: Claude` trailer (`git log --format=%B -- <file> | grep -c`: 71, 73, 55 and 63 trailers for 61, 61, 43 and 51 commits). The requirements were "reconstructed on 2026-11-04" by an agent; the owner's own words in them are the items marked `[user]`, `[owner]`, `[S]` or `[principal]` with a quote. The users table in `requirements.md` is therefore an agent's reconstruction, not the owner's list of readers.

## The statement

devvm is a command-line tool that gives each git checkout on a Linux workstation its own disposable development machine, set up from the project's own settings and reached over SSH, so that services, tests, system-wide changes or a coding agent run there instead of on the host [help, "All commands act on the VM of this checkout"; `requirements.md`, Demand; F1]. By default the machine is a libvirt/KVM virtual machine running Debian 13 with Docker [`defaults.env`: `DEVVM_BACKEND=libvirt`, `DEVVM_IMAGE=debian:13`; `cloud-init/user-data.tmpl`]; as a VM it alone has snapshots, a reset to the state right after creation ("clean") and saving to disk, which `devvm test` builds on [inventory 9, 10, 11: scope "libvirt only"; F7, F8, F13]. With `--backend podman` or `--backend docker` it is a container instead: it needs no libvirt on the host and can get the host's NVIDIA GPUs (`--gpu`), but has no snapshots, reset, save, systemd or Docker inside [05370d4; F16; inventory 17]. The guest is one of Debian 13, Ubuntu 22.04, 24.04 or 26.04, Rocky 9 or 10, or (for a VM) any cloud image by URL with its checksum [`images`; fef2820; inventory 5]. Independently of the backend, a machine either shares the checkout read-write at `/workspaces/<folder>` (the default, like a devcontainer), or shares nothing and receives commits by `devvm push` [F2, F5; `defaults.env` `DEVVM_SHARE_WORKSPACE=1`], or is made from a Git remote with no checkout on the host (`create --from`) [ea69005; uellue-bot/devvm#3]. A machine made with `--agent` is an agent machine for its whole life: it shares nothing, gets none of the host's credentials, and `setup-dev` runs the site's enrolment in it instead of installing Claude Code with the host's git identity [433fce8; F15; uellue-bot/devvm#7; inventory 15, 16]. devvm is not a devcontainer implementation, not a remote or cloud VM manager (it manages machines on the host it runs on) and not a CI service; it gives no GPU to a VM (specified, not built) and runs on x86_64 Linux hosts of the Debian, Ubuntu and Rocky families only [`requirements.md`, Operating conditions; F16 "not yet for VMs"].

## Where it differs

| Source | What it says | What differs | Explained by |
|---|---|---|---|
| Current README, opening (line 3) | "libvirt/KVM virtual machines for development and tests" | Since 05370d4 a machine can be a Podman or Docker container, and devvm works on a host without libvirt; the opening names neither. | 05370d4 (2026-12-15), F16 |
| Current README, opening (line 11) | "The VMs run Debian 13 with Docker, or Ubuntu or Rocky" | Containers have no Docker inside. | F16, `container/Containerfile` |
| `devvm`'s header comment | "libvirt/KVM VMs" (inventory, differences 6) | As above. | 05370d4 |
| Repository description on GitHub | "Manage VMs for development" | Says nothing of containers, of one machine per checkout or of agent machines. | 05370d4, 433fce8 |
| Current README, Prerequisites | Ubuntu 22.04 hosts "supported" | `requirements.md`: 22.04 as a host "only in unit tests in a container, not with VMs". | Operating conditions; CI matrix |
| Current README, Usage (line 203) | `--help` outside a repository fails, "a known defect" | Fixed. | b2b96c8 |
| `requirements.md`, users table | No user of containers or of GPUs | Containers and `--gpu` were made for Werkstatt's agent machines (uellue-bot/werkstatt#108). | 05370d4; uellue-bot/werkstatt#108 |
| Stakeholder record | none exists (`design/` holds only requirements and spec) | the users table of `requirements.md` stands in for it | step 4 |
