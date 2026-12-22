# The round with the person (step 6): not held

The person could not be reached in this run and left nothing for it. As the skill says for a run
without the person: nothing was asked, the derived lines stand, the text states no motive of its
author's, and the questions below go on top of the hand-over (`handover.md`), ready to be answered.
Nobody answered for the person.

This is the one message that would have been sent. An answer changes the readers and often the
product statement; the steps after it would then be checked again.

---

Before the README is written anew, three things to confirm and a few questions. "Product
statement" is the one sentence saying what devvm is as a whole, written from the code; the "why" is
what you did before devvm and what was wrong with it, in your words.

- **1** The product statement, to confirm or correct: "devvm is a command-line tool that gives a
  git checkout a Linux machine of its own on the same workstation: by default a libvirt/KVM virtual
  machine, or on request a Podman or Docker container, with the checkout shared into it and a login
  over SSH." It names no purpose, because none is on record in your words (`product-statement.md`).
- **2** The frame, to confirm: the README becomes short (what it is, for whom, first steps, which
  variant when, limits), and the reference moves to `docs/`; it keeps a short section under each
  name that devvm's messages point to (`frame.md`).
- **3** The readers, to confirm: thirteen, in `readers.md`; the text is written for a developer on
  a Linux workstation who runs Docker and tests directly on it or in a devcontainer and has never
  made a virtual machine from the command line. Is that the person who knows least among those you
  want to reach?

Your why is thin: the repository holds your words on two annoyances inside devvm (logging in to
Claude in each new VM; a snapshot taken too early) and one hope ("VM in VM where Claude can go
ham"), but nothing on the time before it. Read: 121 commits, `design/requirements.md`,
`design/spec.md`, and modama-rdm/devvm 1, 3, 8, 16, 17, 21, 23, 25, 28, 30, 38. So, in the order
things happened:

- **4** How did you run the deployment's services and its Docker tests before devvm, and what did a
  normal day of it look like?
- **5** When did you first think "this has to change", and what had just happened?
- **6** What did you not know, or fear to get wrong, with what existed (a devcontainer, a VM made by
  hand, the workstation itself)?
- **7** Who else is it for, and what should they be able to do ten minutes after finding it?
- **8** What do you no longer have to think about?
- **9** When do you take a virtual machine and when a container, and what would be lost with one
  alone? The same for a shared checkout, an unshared one, and a machine made from a remote.

And what the material left open:

- **10** Is the repository public, and is the README's first visitor a stranger or a colleague sent
  by you? (Read: the clone line and `LICENSE`; GitHub's setting was not read.)
- **11** Which other sources exist that say why people use it: notes from colleagues, the chats
  behind "S" and "Werkstatt's record" in `design/requirements.md`, a funder's text?
- **12** Where do users get help, and should the README say how to cite devvm? (Read: the README
  has neither; `LICENSE` is MIT.)
