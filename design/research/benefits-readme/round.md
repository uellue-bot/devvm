# The round with the owner (step 6): not held

The owner could not be reached during this run. Nothing was asked and nobody answered for
them. This is the one message they would have got; it stands on top of the hand-over
(`handover.md`), ready to be answered. The why is not thin (`why.md`), so the short
interview is left out: the owner's notes of 2026-12-18 answer its questions.

- **1** The product statement, to confirm (`product-statement.md`): "devvm is one command
  that makes and manages a separate machine for working on a git repository: by default a
  virtual machine (libvirt/KVM), or a container run by Podman or Docker. It is for letting
  a coding agent, or one's own tests and services, work freely in there, with what could do
  more damage than one is willing to absorb kept out of reach, and without having to become
  an expert in virtualisation or containers first." It no longer opens with "like a
  devcontainer, but a whole machine".
- **2** The frame, to confirm (`frame.md`): the README keeps what a reader needs to decide
  and to start; the reference moves to documents under `docs/`.
- **3** The readers, to confirm (`readers.md`): the first screen is written for your
  colleague who lets an agent work on the workstation and is "not ready to become a
  containerization and virtualization expert"; assumed of them: git, a shell, ssh with a
  key, `apt` when told the line; never made a VM from the command line.
- **4** How much of Werkstatt and of the agent's own account belongs in devvm's README,
  beyond what devvm's agent machines do themselves? (Q1; read: your notes, commit 433fce8)
- **5** Sharing the checkout or not, and a VM from a remote: when do you take which? (Q2;
  read: commits c3df199, ea69005, the requirements' scenarios; only records answer)
- **6** Guests of Ubuntu and Rocky: for which reader? (Q3; read: pull request 28)
- **7** "Without special groups or root privileges": to be said for Podman only? (Q4; read:
  your notes and the check in them)
- **8** For whom is devvm not? (Q5; nothing first-hand)
- **9** May the colleague who uses devvm, and the first user's notes in issue 16, be
  mentioned in public? (Q6; left out for now)
- **10** Which other sources exist: support tickets, the FMEA you mention, a funder's call?
  (Q7)
