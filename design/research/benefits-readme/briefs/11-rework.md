# Brief: rework of the draft (step 11)

First read `/home/dev/devvm/.worktrees/why-c/design/research/benefits-readme/briefs/00-rules.md`; it holds for you.

Turn the draft `/home/dev/devvm/.worktrees/why-c/README.md` into the README (edit that file in place). The person's remarks: none (the owner cannot be reached). The findings: `/home/dev/devvm/.worktrees/why-c/design/research/benefits-readme/findings.md` (the session's check of the draft and the two fact checks, merged: each with what to do; apply every one marked "apply", leave those marked "answered" or "filed"). Keep the first screen (the text before the second heading) within about 250 words by `wc -w`: where a finding asks for a scope there, say "by default" and let the body carry the rest. Keep its pressure points and examples; change what the findings ask and nothing else. Lines at most 92 characters. The headings that the code cites keep their names: "Prerequisites", "The guest's image", "A VM from a remote", "Agent machines", "Machines in containers", "Shared folders" with the line "Shared folders are served as you", "Development with Claude Code", "Developing devvm".

The tone:


It holds in both forms, and the drafter's brief carries it:

- The text's subject is the product as the product statement describes it. A benefit that holds for one variant names that variant as its subject or condition ("With the default backend, …"); the first screen says which variants exist before it says what one of them gives.
- Describe what the product does and what each mechanism is for, in the third person: "The machine gets none of the host's credentials, so that a session that is tricked cannot act as its owner." Each benefit is the purpose or effect of a mechanism, shown with its example.
- "You" only in steps the reader follows (installing, first steps).
- Plain claims, each with its basis: speed, security or privacy only with the mechanism or measurement behind it; "ensure", "guarantee", "never", "always" and superlatives only where the code makes them true (Google's style guide, "Avoid excessive claims"); no rhetorical questions or calls to action.
- Mostly gains. Fear only for a big, obvious risk, paired with how the product avoids it.
- Say what the reader does today without the product, plainly and without mocking it, and what of that the product takes off them: the decision it has made, the step it does, the thing it keeps out of reach.
- Why the product exists and what its author wanted is said only from the why's first-hand, relayed and record lines. What the session derived reads as what the product does, never as what someone wanted.
- Write for the reader who knows least among those the text is for: a term they do not know is explained where it first appears, or kept off the first screen.
- Show, don't tell: real commands and examples, checked against the code; output only from a source, or as a sketch marked as such.
- Only what is built reads as available; what is specified is named as coming, and a proposal stays out.
- A pressure point is struck by what comes first, by the choice of word, by the example, and sometimes plainly; never all of them on one line.


Check commands, paths and links against the code of the worktree (`./devvm --help` may be run; `defaults.env`, `devvm`, `docs/`); nothing only specified reads as available; sketches stay marked. Reread the first screen against `/home/dev/devvm/.worktrees/why-c/design/research/benefits-readme/product-statement.md` and `/home/dev/devvm/.worktrees/why-c/design/research/benefits-readme/why.md`, then the whole as the reader who lives in the before (R1 in `/home/dev/devvm/.worktrees/why-c/design/research/benefits-readme/readers.md`). State no motive of the author's that the why does not carry as `[answered]`, `[relayed]` or `[record]`. Write `/home/dev/devvm/.worktrees/why-c/README.md` and nothing else; do not commit. Final message: word count (whole, and first screen), what you corrected per finding id, what you could not check.
