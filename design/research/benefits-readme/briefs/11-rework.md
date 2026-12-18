# Brief: rework of the draft (step 11)

First read `/home/dev/devvm/.worktrees/why-a/design/research/benefits-readme/briefs/00-rules-for-all.md`;
its rules hold, with one difference: you change the files this brief names (more than one).
Change files with the Edit tool, not with `sed -i` or an inline script.

Turn the draft `/home/dev/devvm/.worktrees/why-a/README.md` (commit e524a01) into the text. The
person's remarks: none (the person who owns devvm was not asked in this run). The findings, all in
`design/research/benefits-readme/` of the worktree:

- `draft-check.md`: the session's check; apply F1, F3, F4 and F6.
- `fact-check-1.md` and `fact-check-2.md`: two independent fact checks. `handover.md`, section "The
  findings and what became of each", lists which finding both made and which only one made. A
  finding both made is applied. A finding only one made is checked against its source in the code
  first (`devvm`, `defaults.env`, `cloud-init/`, `images`; grep and ranged reads, the script has
  6,600 lines) and applied if the code bears it out. Their questions about the code are not for the
  text, with two exceptions that concern `docs/`: correct `docs/containers.md` where it names
  `tini` for every system (check `container/Containerfile`), and leave `docs/installation.md`'s
  line on Ubuntu 22.04 as it is (a question for the owner).

Decisions already taken for the first screen:

- The variants are named once, in the sentence that says what devvm is (the backends), as now. Do
  not add the other axes (agent machines, unshared, from a remote, guests) to the first screen: it
  stays short, and "Which machine when" carries them. You may make the pointer to that section
  visible on the first screen in a few words if it fits the length.
- "It is for developers and research software engineers ...": whom devvm is for has no line in the
  owner's words. Say instead what work it serves, which the code bears out (work on a Linux
  workstation that needs root, system packages or Docker for a project's services and tests, done
  by a person or a coding agent), without naming a group of people as its audience.
- "Today that work runs directly on the workstation, or in a container made for the project."
  stays in substance (it rests on `[record]` lines of `why.md`), worded as what such work does
  without a machine of its own ("Without one, that work runs ..."), not as a fact about the reader.
- Where a finding asks for a scope on the first screen, say "by default" and let the body carry the
  rest.

In "What devvm settles": say in one sentence above the table which ways without devvm the middle
column describes (on the workstation itself; in a container made for the project; in a virtual
machine made by hand with the system's own tools), and make each cell say which it means where that
is not plain; no cell may say more than its row of `spares.md` (rows S1 to S16); where the
comparison names the devcontainer command, a cell must come from it, or the sentence names only
what the cells use.

"You" only in steps the reader follows ("A first machine"); elsewhere "the user", "the person".

Keep the first screen within about 250 words. Keep its pressure points and examples; change what
the findings ask. Keep every heading's name and the order of the sections. The whole may grow a
little where a scope needs a clause; do not add new topics.

The tone:

- The text's subject is the product as the product statement describes it. A benefit that holds for
  one variant names that variant as its subject or condition ("With the default backend, …"); the
  first screen says which variants exist before it says what one of them gives.
- Describe what the product does and what each mechanism is for, in the third person: "The machine
  gets none of the host's credentials, so that a session that is tricked cannot act as its owner."
  Each benefit is the purpose or effect of a mechanism, shown with its example.
- "You" only in steps the reader follows (installing, first steps).
- Plain claims, each with its basis: speed, security or privacy only with the mechanism or
  measurement behind it; "ensure", "guarantee", "never", "always" and superlatives only where the
  code makes them true; no rhetorical questions or calls to action.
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

Check commands, paths and links against the code; nothing only specified reads as available;
sketches stay marked. Reread the first screen against `product-statement.md` and `why.md`, then the
whole as the reader who lives in the before (`readers.md`, R2: knows the shell, git, `ssh`,
`docker run`; has never made a virtual machine from the command line).

Write `README.md` (and the one correction in `docs/containers.md`), and write
`design/research/benefits-readme/rework-notes.md`: one line per finding of the three files (by its
id there), "applied", "checked against `file:line` and applied", "checked and not applied,
because", or "not for the text". Run
`python3 -I tools/check_private_data.py --files README.md docs/containers.md` and
`tests/run.sh unit` once at the end. Commit nothing.

Final message: word count of the README and of its first screen (`wc -w`; the first screen is the
text before the second heading), what you corrected, what you could not check, the last line of the
unit tests, and the minutes you worked (`date -u +%H:%M` at start and end).
