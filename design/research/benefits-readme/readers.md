# Readers of devvm's README

Step 4 of the benefits argumentation, by the session (Claude Fable 5.2), 2026-12-18. Not
reviewed by a person; the owner confirms or corrects it at the hand-over. No stakeholder
record exists in the repository; the sources are `why.md` (W numbers) and
`design/requirements.md` ("Users and use scenarios", reconstructed by an agent).

- **R1 The reader who lives in the before** `[answered]` (W33, W24, W6): a colleague of
  the owner's, a researcher or research software engineer, who lets a coding agent work on
  their code directly on their Linux workstation or in an editor, "got uncomfortable after
  realizing what could happen", and is "not ready to become a containerization and
  virtualization expert".
  - Knows: git (clone, branch, commit, push), a shell, ssh with a key, installing packages
    with `apt` or `dnf` when told the line, what a virtual machine and a container are as
    ideas, a coding agent such as Claude Code from use. `[assumed]`, taken low as the skill
    says; the notes give "novice users" and "without needing to read up on virtualization
    on Linux".
  - Has: a Linux workstation or a remote Linux host reached by shell (W12), with `sudo` or
    an administrator who installs packages `[assumed]`; a git repository to work on.
  - Has never: created a virtual machine from the command line; written a libvirt domain
    definition, a cloud-init file, a Dockerfile for a development machine or a
    `devcontainer.json`; set up a network, a shared folder or an ssh login for a machine
    they made; managed snapshots.
  - Comes for: within ten minutes, a machine in which the agent can work on their
    repository, and a login to it (W21, W33). This is the first visitor of the public page
    too.
- **R2 The developer whose project does not fit in a container** `[answered]` for the
  owner's own case (W8, W39), `[record]` as a scenario: needs Docker Compose, privileged
  containers, another kernel or system-wide installs, for tests as much as for an agent.
  Knows Docker; has met the limits of a devcontainer.
- **R3 The user without administrator rights, or with a GPU to share** `[answered]`
  (W40): takes a container; with Podman needs no special group. Reader of the variant
  "container" and of `--gpu`.
- **R4 The person who sets up machines for agents that act under an account of their
  own** `[answered]` as an aim (W42), `[record]` as a scenario ("Agent that pushes by
  itself"): reader of agent machines, `create --from` and the enrolment. In practice the
  user of Werkstatt, which drives these commands `[derived]`.
- **R5 The test runner** `[record]` (requirements, scenarios; commit 5baa2a1): a person,
  script or CI that runs a project's tests from a known state: reader of `test`, `reset`,
  snapshots.
- **R6 The project maintainer** `[record]` (commit 8d96122): puts a `.devvm/` folder into
  a repository so that its machines come up provisioned: reader of project configuration.
- **R7 The host's owner or administrator** `[record]` (commit 00393ca, requirements):
  installs the prerequisites, limits the size of machines, wants to know what devvm does
  as root and what it leaves on the host: reader of prerequisites, site settings,
  privileges.
- **R8 The devvm developer** `[record]` (commit 9671719): reader of "Developing devvm".
- **R9 An agent** working in or with devvm `[derived]`: reads the README for commands and
  section names that the help cites; not a reader the first screen is written for.

Per variant: a libvirt VM (default) R1, R2, R5; a Podman container R3, R1; a Docker
container R3; an agent machine R4; shared checkout R1, R2; unshared with push and fetch
R5 and the "tester of a fixed commit" of the requirements; a VM from a remote R4; guests
of Ubuntu and Rocky: no reader on record (Q3 in `why.md`).

The load indicators (step 7) and the first reader (step 12) count against R1.
