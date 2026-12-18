# Brief: drafter

First read `/home/dev/devvm/.worktrees/why-pilot/design/research/benefits-readme/briefs/rules.md`
and keep to it; your brief differs from it in one point: you write two files, named
below. Of the research folder you may read: that file, this one,
`product-statement.md`, `why.md`, `spares.md`, `readers.md`, `arguments.md`,
`outline.md` and `inventory.md`. Nothing else there.

Write the README of devvm, `/home/dev/devvm/.worktrees/why-pilot/README.md`, anew: it
replaces the file that is there. Read the product statement, the why, what it spares,
the readers, the arguments with the pressure points (`arguments.md`, section 6), the
outline and the inventory; the project has no glossary. The text it replaces is
`git show upstream/main:README.md` (the file `README.md` in the worktree until you
overwrite it): a source of examples and of facts the inventory confirms, nothing more.
Its sections from "Prerequisites" on live on in `docs/reference.md`, which exists
already: do not edit it; link into it (`docs/reference.md#shared-folders` and so on;
its headings are `git grep -n '^## \|^### ' docs/reference.md`).

**Write for the reader who lives in the before** (R2 in `readers.md`): a colleague who
works with coding agents, became uneasy about what an agent can reach on their
workstation, and is not ready to become an expert in containers or virtual machines.
They know git as a user, a shell well enough to paste commands and read output, and
Claude Code. They do not know libvirt, KVM, cloud-init, virtiofs, a storage pool,
Podman, or the words rootless, backend, guest, snapshot. A term they do not know is
explained where it first appears, or left out of the first screen.

**The first screen**, in this order and in few words (it ends before the first `##`
heading, and is at most about 200 words): what devvm is, as the product statement
says it, its variants named in a sentence; whom it is for; what that reader does today
without it and what of that devvm takes off them, from the why and the first rows of
what it spares, each with the mechanism; then how to try it, or where that starts.
After it, the sections of `outline.md`, in its order, with its headings; these
headings must exist word for word, because devvm's messages name them: "Shared
folders", "The guest's image", "Machines in containers", "Agent machines",
"Development with Claude Code". Sections 6 to 17 of the outline are short: what the
area is for, its commands, the limit that matters, the link to its part of
`docs/reference.md`. The README as a whole: as long as it needs, and much shorter than
the 12 645 words it replaces; aim below 3 000.

**Motives.** State no motive of the author's that the why does not carry as
`[answered]` or `[record]`: use those lines in their sense, and where the text says
why devvm exists, keep to them (W5, W9, W13 in `why.md`), once, in one or two
sentences, without naming the person. The `[answered]` lines of this run carry the
mark `[stand-in]`: list in your notes every sentence of the README that rests on one,
with the W-id. A `[derived]` line may appear as what devvm does and what that spares,
never as what its author wanted.

**What the count found against devvm goes in too**, where the reader meets it
(`arguments.md`, section 2, N1 to N8): in "Getting started", say to answer `n` at the
question about agent machines for the path described there (N1), what to do when the
offered pool folder cannot be made (N2; read `devvm` near line 541 for what it
prints), and where the project's packages go and that they are installed at `create`
(N3); where `reset` is introduced, that the shared checkout is not reset (N4); in the
section on what devvm does not protect, that it does not limit what the machine
reaches on the network (N5); that `setup-dev` installs five further parts by default,
with `--parts` (N6); for Podman without root, what is needed from an administrator
and what is given up (N8). Do not write how to remove devvm itself (N7): no source.

**The comparison** (outline, section 2): a short table from `spares.md`, part 2, at
most eight rows, one per question, with the columns "Without devvm" (name the way: a
devcontainer, a VM made by hand, a container made by hand) and "With devvm"; say
below it in one sentence that the steps of the other ways were taken from their own
documentation and none of it was run, and link nothing that is not in `spares.md`. Do
not print the soft scale or any sum.

It does what the frame lists: says what devvm is and for whom; prerequisites;
installing and updating, which version runs; first steps; settings; a section per
area; how devvm is developed; the licence (MIT, file `LICENSE`). No line on where to
report a problem. Facts, commands and links come from the inventory and the code
(`devvm`, `defaults.env`, `images`, `install.sh`; `./devvm --help` may be run), not
from memory and not from the current text alone: check every command and option you
print against the help or the code. Only built items read as available; GPU for VMs is
named as not built. The project checks a text with
`python3 -I tools/check_private_data.py --files README.md`: run it.

**The tone:**

- The text's subject is the product as the product statement describes it. A benefit that holds for one variant names that variant as its subject or condition ("With the default backend, …"); the first screen says which variants exist before it says what one of them gives.
- Describe what the product does and what each mechanism is for, in the third person: "The machine gets none of the host's credentials, so that a session that is tricked cannot act as its owner." Each benefit is the purpose or effect of a mechanism, shown with its example.
- "You" only in steps the reader follows (installing, first steps).
- Plain claims, each with its basis: speed, security or privacy only with the mechanism or measurement behind it; "ensure", "guarantee", "never", "always" and superlatives only where the code makes them true; no rhetorical questions or calls to action.
- Mostly gains. Fear only for a big, obvious risk, paired with how the product avoids it.
- Say what the reader does today without the product, plainly and without mocking it, and what of that the product takes off them: the decision it has made, the step it does, the thing it keeps out of reach.
- Why the product exists and what its author wanted is said only from the why's `[answered]` and `[record]` lines. What the session derived reads as what the product does, never as what someone wanted.
- Write for the reader who knows least among those the text is for: a term they do not know is explained where it first appears, or kept off the first screen.
- Show, don't tell: real commands and examples, checked against the code; output only from a source, or as a sketch marked as such.
- Only what is built reads as available; what is specified is named as coming, and a proposal stays out.
- A pressure point is struck by what comes first, by the choice of word, by the example, and sometimes plainly; never all of them on one line.

Also: no "simply", "just", "easy", "powerful", "seamless"; no emoji; sentences a
person would say; British spelling is not required, the old text's spelling is fine.

Write `/home/dev/devvm/.worktrees/why-pilot/README.md`, and beside the research files
`/home/dev/devvm/.worktrees/why-pilot/design/research/benefits-readme/draft-notes.md`
with: each fact of the current text you left out of the README and why (most: "in
`docs/reference.md`", by section); each sentence that rests on a `[stand-in]` line;
per pressure point of `arguments.md`, section 6, the paragraph that strikes it or "not
used, because"; what you could not check. Final message: word count, headings, which
pressure points the first screen carries.
