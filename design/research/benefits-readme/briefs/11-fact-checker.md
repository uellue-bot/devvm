# Brief: fact checker (step 11)

First read `/home/dev/devvm/.worktrees/why-a/design/research/benefits-readme/briefs/00-rules-for-all.md`;
its rules hold. Another agent does the same task independently; you will not see each other's work.
Do not name yourself, your model or a number for your output in it. The file to write is given to
you in the message that sent you here; write only that file.

Fact-check `/home/dev/devvm/.worktrees/why-a/README.md` (the draft in the working tree, not yet
committed) and the corrections made under `docs/` (`git diff dab9e9f -- docs/` shows them; the
files were copied unchanged from the old README in that commit) against the code and documents of
the worktree (`devvm`, `guest/`, `container/`, `cloud-init/`, `defaults.env`, `images`,
`install.sh`, `.devvm/`, `tests/`, `design/requirements.md`, `design/spec.md`); the text it
replaces is `git show upstream/main:README.md`. In `design/research/benefits-readme/` you may read
`product-statement.md`, `why.md`, `spares.md`, `inventory.md`, `draft-notes.md`, and no other file
there.

- First list for yourself, from the code, the variants the product comes in; then check the first
  screen (the text before the second heading): a reader who stops there knows which variants exist.
  Compare your list with `product-statement.md` and report a difference in either direction.
- Check every command, option, path, output sketch and link (also that every linked file and
  anchor exists, in the README and between the files under `docs/`).
- Trace every claim of what a mechanism does or prevents to the code or a specification, not to
  another text.
- For every sentence about what the product does, outside sections named after one variant, say
  for which variants it holds and whether the sentence or its heading says so.
- For every sentence that says why the product exists, what its author wanted or whom it is for,
  find the line of `why.md` it rests on and that line's marker; a motive with no `[answered]`,
  `[relayed]` or `[record]` line behind it is a finding.
- For every sentence about what a reader would do without the product, find its row in `spares.md`
  and that row's source.
- Nothing only specified or proposed reads as built. Everything the old text told its readers that
  is still true is there (in the README or a file under `docs/`) or was dropped on purpose
  (`draft-notes.md`).
- The headings "Shared folders", "The guest's image", "A VM from a remote", "Machines in
  containers", "Agent machines", "Development with Claude Code" and "Developing devvm" exist in the
  README under exactly these names (devvm's messages and `tests/run.sh` name them).

Known open points: the person who owns devvm was not asked in this run, so the text may state no
motive of theirs beyond the marked lines of `why.md`; the comparison in `spares.md` was made on
paper; `create --gpu` has no end-to-end test; the documents under `docs/` are moved and corrected,
not written anew (do not report their style or length). Do not judge tone.

Be economical: look up single places in the 6,600-line `devvm` script with grep and ranged reads
rather than reading it whole.

Write your file: each finding with the quoted line, what is wrong, the source (`file:line`) and a
corrected wording; separately, questions about the code itself; what you checked and found correct;
what you could not check; then passages that are true but look irrelevant to the readers, each with
one line on why, as suggestions. Final message: the findings in short, and the minutes you worked
(`date -u +%H:%M` at start and end).
