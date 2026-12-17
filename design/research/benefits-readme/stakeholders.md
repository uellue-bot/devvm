# Stakeholders (step 4)

Written by the session (an agent) from `design/requirements.md` ("Users and use scenarios"), `inventory.md`, the frame and the tracker items the inventory read; not reviewed by a person. devvm has no stakeholder record: the users table of `requirements.md` stands in for it. That table was reconstructed by an agent on 2026-11-04 (its own first line); its rows with source "user" or "S" are the owner's, the rest are an agent's reading of commits. No other sources exist (`[stand-in]`, step 1, answer 3). Every reader below without a quote from the owner is **derived**, with its source.

| Id | Reader | Their reason to read | Variant or area they use | Source | Kind |
|---|---|---|---|---|---|
| FV | First visitor of the public README, a developer on a Linux workstation who has not decided to read on | Whether devvm concerns them: what it is, what it needs, how it compares with a devcontainer | all | frame (public); README opening | derived |
| Dev | Developer working on several branches, each in a worktree with a machine of its own; edits on the host, runs services and tests in the machine | Docker Compose, privileged containers, system settings and installs without risk to the host | libvirt (default), shared checkout | requirements, users table (README, 1b229a0) | derived (agent's reconstruction) |
| DevA | Developer with a coding agent: runs Claude Code in the machine with `sudo` and Docker, reviews its commits on the host | An agent free to do anything in the machine, whose mistakes do not hit the host | ordinary machine, `setup-dev` | users table (be74a09, #1); F11 "logging in to claude over and over again was annoying" (owner) | derived, one owner quote |
| TR | Test runner (person, script, CI) | Tests from a known state, with their exit status | libvirt (reset to "clean") | users table (5baa2a1) | derived |
| TFC | Tester of a fixed commit: a long-lived machine that shares nothing, gets commits by push | Isolation from the host's working tree | unshared machines; `cp` | users table (c3df199); uellue-bot/devvm#5 | derived |
| LL | Developer with a long-lived machine, kept for weeks across branches | Not having to re-create; freeing RAM with `save` | libvirt (`save`), `use` | users table: "user, 2026-11-04" | owner |
| AP | Agent that pushes by itself, from a machine made from a Git remote | No checkout on the workstation; the machine clones and pushes itself | `create --from` | uellue-bot/devvm#3 | derived |
| HO | Host owner: sets size limits and site settings, decides about agent forwarding and agent machines | Control over what projects and agents may do on the host | site settings, agent machines | users table (00393ca); inventory 2, 15 | derived |
| PR | Person who directs several coding agents, each in an agent machine (Werkstatt's principal) | Agents that cannot act as the person, on the person's own workstation | agent machines; containers on hosts without libvirt | uellue-bot/devvm#7; uellue-bot/werkstatt#108 | derived |
| AIM | Agent inside an agent machine | What its machine gives it and what it does not | agent machines | frame, `[stand-in]` answer 1 | stand-in |
| EN | Werkstatt's enrolment, which calls devvm (`create --agent --from`, `setup-dev`, `add-work`) | Stable commands, options and outputs it can script | agent machines, `DEVVM_NEXT_HINTS=0` | frame, `[stand-in]` answer 1; inventory 2, 15 | stand-in |
| GPU | Developer who needs the host's NVIDIA GPU in the machine | GPU work isolated from the host | Podman or Docker with `--gpu` | 05370d4; uellue-bot/werkstatt#108 ("a host GPU passed into a machine") | derived; who exactly is open (question 6) |
| CT | User on a host where libvirt cannot or should not be installed | devvm with only Podman or Docker | Podman, Docker | 05370d4: "Without libvirt's prerequisites, devvm still works with Podman or Docker" | derived |
| GI | Developer whose deployment target is Ubuntu or Rocky | A guest like the target | `--image` | uellue-bot/werkstatt#107: "so that users are not limited to our choices" | derived |
| DD | devvm developer | Developing and testing devvm in a devvm machine with nested VMs | libvirt, nested KVM | users table (9671719, #1) | derived |
| UP | User of the old devvm in the data management system repository | Renamed settings and paths | — | README, "Upgrading …" | derived; whether any remain is open (question 7) |

Every variant and large area has a reader: libvirt (Dev, TR, LL), Podman and Docker (CT, GPU, PR), guest images (GI), shared checkout (Dev, DevA), unshared (TFC), from a remote (AP), agent machines (PR, AIM, EN, HO), `cp` (TFC), `setup-dev` (DevA), developing devvm (DD).

## Open questions for the person

Put to `[stand-in]` in one round; answers in `field-test.md`, step 4, and below once answered.

- **4** The users table in `requirements.md` was reconstructed by an agent. Who reads the README today and who should: you and agents in Werkstatt only, colleagues at the institute, or developers anywhere on GitHub? (Read: `requirements.md` users table, git authorship.)
- **5** Ubuntu 22.04 as a host: the README says "supported", `requirements.md` says "only in unit tests in a container, not with VMs". Which holds? (Read: README Prerequisites; requirements, Operating conditions; CI matrix.)
- **6** Containers and `--gpu` came from Werkstatt's agent machines (uellue-bot/werkstatt#108). Are there other readers you made them for, for example GPU work in the institute? (Read: 05370d4, werkstatt#107, #108.)
- **7** Are there still users of the old devvm in the data management system repository, or can "Upgrading …" go? (Read: README; nothing else mentions such users.)
- **8** Of the desires a README could address (safety of the host, time saving, control, reliability, independence, …), is there one you care about most, or a reason people should use devvm that you think the README misses? (Read: `references/desires.md` of the kaizen plugin.)

## Answers

`[stand-in]`, in substance (full answers in `field-test.md`, step 4):

- **4** Today mainly the owner and the agents in Werkstatt; the README should also work for colleagues at the institute who need disposable VMs; developers anywhere on GitHub come third. Group the readers as: **developer** (with or without an agent: Dev, DevA, TR, TFC, LL, GI, CT), **the person directing agents** (PR, HO), **agents in agent machines** (AIM, AP, EN), and **contributors** (DD). The first visitor (FV) stays, as a colleague or a GitHub visitor deciding whether to read on.
- **5** The requirements hold: Ubuntu 22.04 as a host is covered only by unit tests in a container; the README's "supported" is too strong (a README bug).
- **6** No other known users of containers and `--gpu`; describe GPU as "also works", not as a main benefit.
- **7** Unknown whether old users remain; shorten the section, do not delete it; open question for the person.
- **8** Most: the host and other work stay safe, so one does not hesitate to try things. Then control (a machine per branch or agent, which can be reset). Then time saving. Wary of "simplicity": devvm is not simple to set up.
