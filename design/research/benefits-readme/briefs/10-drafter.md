# Brief: the draft (step 10)

First read `/home/dev/devvm/.worktrees/why-b/design/research/benefits-readme/briefs/00-rules-for-all.md`: its rules hold for you.

Write the README of devvm, `/home/dev/devvm/.worktrees/why-b/README.md`, anew. Read, in `/home/dev/devvm/.worktrees/why-b/design/research/benefits-readme/`:

- `product-statement.md`: the section "The statement after the round" holds; then the variants table and "What devvm is not";
- `why.md`: above all "The owner's answers" (lines A1 to A18);
- `spares.md`: what the first task takes without devvm and with it;
- `readers.md`: the section "After the round" holds over the rest;
- `arguments.md`: **only its first section, "The pressure points, after the two checks"**, with the limits L1 to L7; the tables below it are superseded;
- `outline.md`: the sections, their order and what each must cover;
- `inventory.md`: the facts, each with its state, scope and source;
- the current text, `README.md` as it stands (the old one, until you replace it), as a source of examples and of facts the inventory confirms. devvm has no glossary.

Write the text anew: do not carry over the old opening, order or account of what devvm is.

**Write for the reader who lives in the before** (`readers.md`, "After the round"): a colleague who works with coding agents, runs one directly on the workstation today, got uncomfortable after realising what could happen, and is not ready to become a virtualisation or container expert; a novice, with little Docker knowledge. A term they do not know is explained where it first appears or left out of the first screen.

**The first screen** is the text before the second heading, at most about 250 words, in this order: what devvm is and what it is for, as the product statement says it, its variants named once in that sentence; whom it is for; what that reader does today without it and what of that devvm takes off them, from the why and the first rows of what it spares, each with the mechanism; then the smallest real example or where the first steps start. A claim that holds for the default says "by default"; the body carries each claim's scope. No term of another tool on the first screen (no command, option or file name of the alternatives), and none of devvm's own terms that the reader does not know, unless explained in the same sentence.

**After it, the sections of the outline, in its order**; detail grows downward, and a reader can stop after each section with something whole. Where the text compares with the alternatives (what it spares), word each row as the reader's question and what they would have to do, not as the other tools' commands: the reader has never used them. Say that the comparison was counted on paper and link `design/research/benefits-readme/spares.md`. The reference documents under `docs/` already exist (moved from the old README by the session; do not edit or rewrite them): link them as the outline's section 7 says, each under the title its section had in the old README.

**Motives.** State no motive of the author's that the why does not carry as `[answered]`, `[relayed]` or `[record]`: use those lines in their sense, and where the text says why devvm exists, keep to them. The answers marked `[stand-in]` count as the owner's for this draft. A `[derived]` line may appear as what devvm does and what that spares, never as what its author wanted. Do not quote the owner's colloquial phrases ("go ham", "to my shame"); say their sense plainly.

**It does what the frame lists** (`frame.md`): says what devvm is; prerequisites and installing for the basic case; the first steps (create, set up for the agent, log in, reset, destroy); which kind of machine when; what it does not protect; where the reference is; where to get help; how it is developed (one line and a link); the licence (MIT, `LICENSE`). Updating, settings, every option and every host's particulars are in `docs/`.

Facts, commands and links come from the inventory and the code (`devvm`, `./devvm --help`, `install.sh`, `defaults.env`, `images`, `guest/setup-dev.sh`), not from memory and not from the current text alone. Check each command you show against `./devvm --help` or the code. Only built items read as available. The first steps must carry the limits L3 and L4 where the reader meets them. Give no duration or size figure without a source in the code or the inventory. The project checks a text with `python3 -I tools/check_private_data.py --files README.md` (run it; it must print nothing); lines are wrapped at about 90 characters as in the old README.

**The tone:**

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

Write `/home/dev/devvm/.worktrees/why-b/README.md`, and beside the research files `/home/dev/devvm/.worktrees/why-b/design/research/benefits-readme/draft-notes.md` with each fact of the current text's opening sections you left out and why (the sections moved to `docs/` need no entry: they are kept there). These are the only two files you write. Final message: word count of the whole and of the first screen (`awk '/^## /{exit} {print}' README.md | wc -w`), the headings, which pressure points the first screen carries.
