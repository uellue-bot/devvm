# Brief: fact checker (step 11)

First read `/home/dev/devvm/.worktrees/why-c/design/research/benefits-readme/briefs/00-rules.md`; it holds for you. Another agent does the same task independently; you will not see each other's work. Do not name yourself, your model or a number for your output in it.

Fact-check `/home/dev/devvm/.worktrees/why-c/README.md` (the working tree's file, a draft written anew) against the code and documents of the worktree `/home/dev/devvm/.worktrees/why-c` (`devvm`, `install.sh`, `defaults.env`, `images`, `cloud-init/`, `container/`, `guest/`, `tools/`, `tests/`, `.github/`, `LICENSE`, `design/requirements.md`, `design/spec.md`); the text it replaces is `git show upstream/main:README.md`, whose reference sections now lie under `docs/` (moved; check that each link of the new README into `docs/` leads to a file and heading that exists, not the documents' own content). You may run `./devvm --help` and `./devvm images`.
- First list for yourself, from the code, the variants the product comes in; then check the first screen (the text before the second heading): a reader who stops there knows which variants exist. Compare your list with `/home/dev/devvm/.worktrees/why-c/design/research/benefits-readme/product-statement.md` and report a difference in either direction.
- Check every command, option, path, output sketch and link.
- Trace every claim of what a mechanism does or prevents to the code or a specification, not to another text.
- For every sentence about what the product does, outside sections named after one variant, say for which variants it holds and whether the sentence or its heading says so.
- For every sentence that says why the product exists, what its author wanted or whom it is for, find the line of `/home/dev/devvm/.worktrees/why-c/design/research/benefits-readme/why.md` it rests on and that line's marker; a motive with no `[answered]`, `[relayed]` or `[record]` line behind it is a finding.
- For every sentence about what a reader would do without the product, find its row in `/home/dev/devvm/.worktrees/why-c/design/research/benefits-readme/spares.md` and that row's source.
- Nothing only specified or proposed reads as built. Everything the old text's opening and "Usage" told its readers that is still true is there, in `docs/`, or was dropped on purpose (`/home/dev/devvm/.worktrees/why-c/design/research/benefits-readme/draft-notes.md`).

Known open points: the owner has not confirmed the product statement or the readers; the comparison in `spares.md` is on paper; the documents under `docs/` are moved, not rewritten. Do not judge tone. Of the research folder read only the files named here. Work economically: the script is 6 600 lines; search it for what a claim names instead of reading it whole.

Write OUTFILE: each finding with the quoted line, what is wrong, the source (`file:line`) and a corrected wording; separately, questions about the code itself; what you checked and found correct (short); what you could not check; then passages that are true but look irrelevant to the readers, each with one line on why, as suggestions. Final message: the findings in one line each.
