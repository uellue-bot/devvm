# The readers of devvm's README (third version of the skill)

Step 4 of the benefits argumentation, redone by the session (Claude Opus 5.5), 2026-12-22, by
the third version's rule: the reader who lives in the before gets only the knowledge the
product's first steps cannot do without, and nothing of the tools the product replaces or
drives. Not reviewed by a person; the owner could not be reached and confirms or corrects
it at the hand-over.

Read for this file: `why.md` (W numbers), `owner-notes.md` (the owner's first-hand words of
2026-12-18), `product-statement.md` and `inventory.md` (for the variants and the areas),
`spares.md` (the profile it counted against), and `devvm` lines 485-498 (what `setup`
does when there is no ssh key). No stakeholder record exists (`design/stakeholders.md` is
absent); the scenarios of `design/requirements.md` are a record an agent reconstructed
(W37), used here only where no first-hand line names a reader.

Markers as in `why.md`: `[answered]` the owner's first-hand words; `[record]` another text,
with its writer; `[derived]` the session's reading; `[assumed]` the session's guess.

## R1 The reader who lives in the before (the one the text is written for)

- **Who** `[answered]`: "A colleague who works with agents, in principle, got uncomfortable
  after realizing what could happen ..., but also not ready to become a containerization and
  virtualization expert" (W33). The tool is "targeted at novice users, i.e. passing hallway
  test without needing to read up on virtualization on Linux" (W24).
- **What they do today** `[answered]`: they run their coding agent directly on their
  workstation, as the owner did "bare metal" (W1), or, as the owner expects of most, keep
  doing so because nobody showed them "a very easy path to run them in isolation without
  needing to be an IT systems engineer" (W6). A few have tried a development container
  (W2); none of what follows assumes it.
- **What they know** `[derived]`, by the rule, from what devvm's first steps cannot do
  without (`install.sh`, `devvm setup`, `devvm create`, `devvm setup-dev`, `devvm ssh`):
  - a shell on their own Linux workstation, and that `sudo` runs a command as
    administrator, with the right to use it there (setup prints `sudo` lines that the
    reader has to run);
  - git, and a checkout of the project they work on (devvm is run in it);
  - Claude Code as a user: they start `claude` and log in. This is the owner's first-hand
    reader ("works with agents", W33), so it holds over the rule's "nothing of the tools the
    product drives" (decision; see `field-test-v3.md`).
- **What they do not know and have never done** `[derived]`: made a virtual machine or a
  container, or used libvirt, KVM, virt-manager, Podman, Docker, Docker Compose or a
  development container; the words backend, image, cloud image, snapshot, pool, guest,
  host key, ssh agent forwarding, virtiofs, rootless; written a configuration file for any of
  these. They may have no ssh key: `devvm setup` then names `ssh-keygen -t ed25519`
  (`devvm:488-498`), so a key is not knowledge the first steps need. They have heard
  "virtual machine" and "container" as words, no more.
- **What they want in ten minutes** `[answered]`: "Bin ich schon drin? Das war ja einfach!"
  ("Am I in already? That was easy!"), and then to "work happily ever after with an
  appropriate level of protection" (W33): their agent working on their repository, let
  loose, with what could do real damage out of its reach (W13, W19).
- **What they fear** `[answered]`: having to become an expert first (W24); `[answered]`
  for the owner, and so for R1 only as the owner's account of it: "the uneasy feeling to
  have given permission, but knowing that now a LOT of things are in reach" (W14), and
  that "mere instructions are a weak safeguard" (W15).

**Compared with the profile `spares.md` counted against** (the second version's): that
profile also knew ssh with a key, `apt` and VMs and containers "as ideas". R1 knows less.
`spares.md` is reused unchanged (brief), so its counts of concepts and lookups are a lower
bound for R1 twice over: once as its own text says, and once because R1 lacks what that
profile had. The rows where devvm removes most (S1 to S4, S8, S10, S12) only grow for R1.

## R0 The first visitor

`[derived]` from the frame (a public README, the front page of the repository): anyone who
was sent the link or found the repository, has not decided to read on, and reads the first
screen to learn whether it concerns them. For the owner's own case the link comes from a
colleague (W33: "I hand them the link"), so R0 is mostly R1 before they decide.

## Readers per variant and large area

| Variant or area | Reader its records name | Marker and source |
|---|---|---|
| Backend: a VM (default) | Someone whose project needs more than a container gives: its own kernel, full root, Docker Compose and privileged containers inside, "sth that best mimicks the bare metal layer of a machine as a test environment" | `[answered]` W39, W8; `[record]` W22, W23 |
| Backend: a container (Podman, Docker) | Someone who wants "to go easy on RAM", the host's GPU shared with other users, or agent isolation "without special groups or root privileges" (Podman only) | `[answered]` W40, with W25 and the notes' check |
| Kind: agent machine | Someone whose agent works under an account of its own, not under their name: "socially inappropriate to have an agent act under my name and identity" | `[answered]` W42; the agent's account is Werkstatt's, of which devvm's agent machines are the part in devvm (Q1 of `why.md`) |
| From a remote (`create --from`) | An agent that pushes by itself, with no checkout on the workstation | `[record]` W45 (requirements, reconstructed) |
| Unshared checkout (`push`, `fetch`) | A tester of a fixed commit; someone who wants the machine unable to change the host's checkout | `[record]` W43 (requirements); `[derived]` from P3 of `spares.md` |
| Guests Ubuntu, Rocky | None on record | W44: no reason on record for whom (Q3) |
| Shared folders, copying (`cp`) | R1 and R2's daily use | `[derived]`; no reader of its own on record |
| Test runs (`devvm test`) | A test runner, from a known state | `[record]` W37 (requirements scenarios) |
| Project configuration (`.devvm/`) | Whoever sets up a project for its colleagues' machines | `[record]` W37 ("developer with a VM per worktree"); no first-hand line |
| Site settings, size caps | A host owner | `[record]` W37 |
| Claude Code in the machine (`setup-dev`) | R1 | `[answered]` W17, W20, W21 |
| Developing devvm | A devvm developer | `[record]` W37 |

R2 below is the VM reader of the first row; R3 the container reader; R4 the agent-machine
reader. Each reads past the first screen; none is the text's first reader.

## Not for whom

`[derived]` from the code: a workstation that is not Linux on x86-64 (W38; the product
statement's table, "Host"). No first-hand line says for whom devvm is not (Q5 of `why.md`).

## What this changes against the earlier run

The second version's run gave its first reader "VMs and containers as ideas" and ssh with a
key; this file gives R1 neither, and says why Claude Code stays. The drafter's and the first
reader's briefs take R1 from here.
