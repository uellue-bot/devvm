# Brief: the draft (step 10), for the drafter

First read and follow `/home/dev/devvm/.worktrees/why-d/design/research/benefits-readme/briefs-v3/00-rules.md`.

Write the README of devvm (`/home/dev/devvm/.worktrees/why-d/README.md`, replacing the file
that is there) for devvm, a command-line tool in `/home/dev/devvm/.worktrees/why-d`. Read, in
`/home/dev/devvm/.worktrees/why-d/design/research/benefits-readme/`: `product-statement.md`,
`why.md`, `spares.md`, `readers-v3.md`, `arguments.md` and `arguments-checked.md` (where the
checked file corrects a row, its wording holds; its last section gives the pressure points
in order), `outline-v3.md`, `inventory.md`, `frame.md` (what a README there has to do). No
glossary exists. **Do not open the current `README.md` before you overwrite it**: the text is
written anew from this material, not from the earlier text. The documents under
`/home/dev/devvm/.worktrees/why-d/docs/` are the reference the README links to; use them as a
source of examples and of facts the inventory confirms, and link them; do not change them.

Write for the reader who lives in the before (R1 of `readers-v3.md`): someone who lets a
coding agent such as Claude Code work on their code directly on their own Linux
workstation, or would like to and holds back; they know a shell on that workstation, that
`sudo` runs a command as administrator, git and the checkout of their project, and Claude
Code as a user. They have never made a virtual machine or a container, and know nothing of
libvirt, KVM, Podman, Docker, development containers, images, snapshots, ssh keys or
forwarding beyond having heard the words "virtual machine" and "container". A term they do
not know is explained where it first appears or left out of the first screen.

The first screen is the text before the second heading, at most about 250 words, in this
order: what devvm is and what it is for, as the product statement says it, its variants
named once in that sentence (a virtual machine by default, or a container made by Podman
or Docker); whom it is for; what that reader does today without it and what of that devvm
takes off them, from the why and the first rows of what it spares, each with the
mechanism; then the smallest real example or where the first steps start. A claim that
holds for the default says "by default"; the body carries each claim's scope. No term of
another tool on the first screen (no command, option or file name of the alternatives),
and none of devvm's own terms that the reader does not know, unless explained in the same
sentence.

After it, the sections of `outline-v3.md`, in its order; detail grows downward, and a
reader can stop after each section with something whole. Where the text compares with the
alternatives (what it spares), word each row as the reader's question and what they would
have to do, not as the other tools' commands: the reader has never used them. The outline
moves no document: the reference stays in `docs/`, linked as section 6 of the outline says,
keeping the section names devvm's messages cite findable in the README.

State no motive of the author's that `why.md` does not carry as `[answered]`, `[relayed]` or
`[record]`: use those lines in their sense, and where the text says why devvm exists, keep to
them. A `[derived]` line may appear as what devvm does and what that spares, never as what
its author wanted. Do not mention the owner's colleagues or the first user's notes (Q6).

It does what the frame lists: says what devvm is; prerequisites; installing; first steps
(`setup`, `create`, `setup-dev`, `ssh`); where the options are (linked); updating; how devvm
is developed and tested (linked); the licence (MIT, `LICENSE`); contact (the issue tracker
of github.com/modama-rdm/devvm). Facts, commands and links come from the inventory and the
code (`devvm`, `defaults.env`, `install.sh`, `images`, `./devvm --help`, which you may run),
not from memory. Only built items read as available. The project checks the text with
`tests/run.sh private lint unit`; you may run `tests/run.sh unit` once you are done and
report the result. Examples are real; output only from a source (the code's `echo` lines, or
`docs/`) or as a sketch marked as such.

The tone, from the skill:

- The text's subject is the product as the product statement describes it. A benefit that holds for one variant names that variant as its subject or condition ("With the default backend, …"); the first screen says which variants exist before it says what one of them gives.
- Describe what the product does and what each mechanism is for, in the third person: "The machine gets none of the host's credentials, so that a session that is tricked cannot act as its owner." Each benefit is the purpose or effect of a mechanism, shown with its example.
- "You" only in steps the reader follows (installing, first steps).
- Plain claims, each with its basis: speed, security or privacy only with the mechanism or measurement behind it; "ensure", "guarantee", "never", "always" and superlatives only where the code makes them true; no rhetorical questions or calls to action.
- Mostly gains. Fear only for a big, obvious risk, paired with how the product avoids it.
- Say what the reader does today without the product, plainly and without mocking it, and what of that the product takes off them: the decision it has made, the step it does, the thing it keeps out of reach.
- Why the product exists and what its author wanted is said only from the why's first-hand, relayed and record lines. What the session derived reads as what the product does, never as what someone wanted.
- Write for the reader who knows least among those the text is for: a term they do not know is explained where it first appears, or kept off the first screen.
- Show, don't tell: real commands and examples, checked against the code; output only from a source, or as a sketch marked as such.
- Only what is built reads as available; what is specified is named as coming, and a proposal stays out.
- A pressure point is struck by what comes first, by the choice of word, by the example, and sometimes plainly; never all of them on one line.

Write `/home/dev/devvm/.worktrees/why-d/README.md`, and beside it
`/home/dev/devvm/.worktrees/why-d/design/research/benefits-readme/draft-notes-v3.md`: what of
the inventory and the arguments you left out of the README and why, and every fact you
could not confirm in the code. Final message: word count of the README and of its first
screen, its headings, which pressure points the first screen carries, the result of
`tests/run.sh unit`.
