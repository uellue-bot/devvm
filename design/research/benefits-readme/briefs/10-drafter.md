# Brief: drafter (step 10)

First read `/home/dev/devvm/.worktrees/why-a/design/research/benefits-readme/briefs/00-rules-for-all.md`;
its rules hold, with one difference: you write the files this brief names (more than one).

Write `README.md` for devvm, anew. In `design/research/benefits-readme/` of the worktree
`/home/dev/devvm/.worktrees/why-a`, read: `product-statement.md`, `why.md`, `spares.md`,
`readers.md`, `arguments.md` (with the pressure points at its end, and the section "What the
checkers found" if it is there: where it corrects a row, the correction holds), `outline.md`,
`inventory.md`, `frame.md`. devvm has no glossary. Read the current `README.md` as a source of
examples and of facts the inventory confirms; its opening, its order and its account of the product
are not carried over. `git show upstream/main:README.md` shows it after you have replaced it.

Write for the reader who lives in the before (`readers.md`, R2): a developer or research software
engineer on a Linux workstation who runs a project's services and tests with Docker directly on the
workstation or in a container made for the project, knows the shell, git, `ssh` and `docker run`,
and has never made a virtual machine from the command line. A term they do not know (libvirt, KVM,
cloud image, cloud-init, virtiofs, pool, snapshot of a machine, agent machine, enrolment) is
explained where it first appears or left out of the first screen.

**The first screen** is the text before the second heading, at most about 250 words, in this
order: what devvm is, as the product statement says it, its variants named once in that sentence
(a libvirt/KVM virtual machine by default, or a Podman or Docker container); whom it is for; what
that reader does today without it and what of that devvm takes off them, from the why and the first
rows of what it spares, each with the mechanism; then the smallest real example or where the first
steps start. A claim that holds for the default says "by default"; the body carries each claim's
scope. No term of another tool on the first screen (no command, option or file name of the
alternatives), and none of devvm's own terms that the reader does not know, unless explained in the
same sentence. "libvirt/KVM", "Podman" and "Docker" name the variants and may stand there; say in
the same sentence what each is (a virtual machine, a container).

After it, the sections of `outline.md`, in its order and under its headings (the `###` headings of
section 4 and `### Developing devvm` must keep exactly these names, since devvm's messages name
them); detail grows downward, and a reader can stop after each section with something whole. Where
the text compares with the alternatives (section 1), word each row as the reader's question and
what they would have to do, not as the other tools' commands: the reader has never used them. Aim
at 1,500 to 2,200 words for the whole README.

**The documents under `docs/`** hold the current README's reference sections, copied unchanged.
Do for them what the outline says and no more: they are moved and corrected, not written anew. In
each: make the first heading the document's title (`#`) and keep the order of the heading levels
below it sensible; make links and references between sections ("see [Machines in
containers](#machines-in-containers)", "(see \"The guest's image\")") point to the file that now
holds the section; correct the differences between text and code that the inventory lists (its
section "Differences between the texts and the code") where they lie in a moved section, each
checked against the code before you change it. Change nothing else in them. Link every document
from the README's section 6.

**Motives.** State no motive of the author's that `why.md` does not carry as `[answered]`,
`[relayed]` or `[record]`: use those lines in their sense, and where the text says why devvm exists,
keep to them. A `[derived]` line may appear as what devvm does and what that spares, never as what
its author wanted. The person who owns devvm was not asked in this run: the text states no motive of
theirs beyond those lines, and does not say whom they built it for beyond what the lines say.

**It does what the frame lists:** says what devvm is; prerequisites; installing and updating; first
steps (`setup`, `create`, `ssh`, `reset`, `destroy`); and for the settings, each area's options,
upgrading and developing, the short sections and links the outline names; help and the licence as
the outline says. Facts, commands and links come from the inventory and the code (`devvm`,
`./devvm --help`, `defaults.env`, `images`, `install.sh`), not from memory and not from the current
text alone. Only built items read as available. Carry the events of `arguments.md` ("Events and
open rows the text must carry") where the reader meets them, as the outline places them.

**The project checks the text with** `python3 -I tools/check_private_data.py --files README.md`
(run it on each file you wrote; it must find nothing) and `tests/run.sh unit` (some tests name the
README; run it once at the end and report its last lines). Lines of at most about 95 characters, as
the current README has them.

**The tone** (the skill's section, as it stands):

- The text's subject is the product as the product statement describes it. A benefit that holds for
  one variant names that variant as its subject or condition ("With the default backend, …"); the
  first screen says which variants exist before it says what one of them gives.
- Describe what the product does and what each mechanism is for, in the third person: "The machine
  gets none of the host's credentials, so that a session that is tricked cannot act as its owner."
  Each benefit is the purpose or effect of a mechanism, shown with its example.
- "You" only in steps the reader follows (installing, first steps).
- Plain claims, each with its basis: speed, security or privacy only with the mechanism or
  measurement behind it; "ensure", "guarantee", "never", "always" and superlatives only where the
  code makes them true (Google's style guide, "Avoid excessive claims"); no rhetorical questions or
  calls to action.
- Mostly gains. Fear only for a big, obvious risk, paired with how the product avoids it.
- Say what the reader does today without the product, plainly and without mocking it, and what of
  that the product takes off them: the decision it has made, the step it does, the thing it keeps
  out of reach.
- Why the product exists and what its author wanted is said only from the why's first-hand, relayed
  and record lines. What the session derived reads as what the product does, never as what someone
  wanted.
- Write for the reader who knows least among those the text is for: a term they do not know is
  explained where it first appears, or kept off the first screen.
- Show, don't tell: real commands and examples, checked against the code; output only from a
  source, or as a sketch marked as such.
- Only what is built reads as available; what is specified is named as coming, and a proposal stays
  out.
- A pressure point is struck by what comes first, by the choice of word, by the example, and
  sometimes plainly; never all of them on one line.

Examples are real; output only from a source (the code's own messages, quoted from `devvm`) or as a
marked sketch.

Write `/home/dev/devvm/.worktrees/why-a/README.md` (replace it), correct the files under
`/home/dev/devvm/.worktrees/why-a/docs/` as said, and write beside the research files
`/home/dev/devvm/.worktrees/why-a/design/research/benefits-readme/draft-notes.md` with each fact of
the current text you left out of README and docs and why, and each correction you made in `docs/`
with its source (`file:line`). Commit nothing.

Final message: word count of the README and of its first screen, the headings, which pressure
points the first screen carries, the last lines of `tests/run.sh unit`, and the minutes you worked
(`date -u +%H:%M` at start and end).
