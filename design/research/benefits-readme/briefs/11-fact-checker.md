# Brief: fact check (step 11)

First read `/home/dev/devvm/.worktrees/why-b/design/research/benefits-readme/briefs/00-rules-for-all.md`: its rules hold for you.

Another agent does the same task independently; you will not see each other's work. Do not name yourself, your model or a number for your output in it.

Fact-check `/home/dev/devvm/.worktrees/why-b/README.md` (the commit your starting message names) against the code and documents of the repository in `/home/dev/devvm/.worktrees/why-b` (`devvm`, `install.sh`, `defaults.env`, `images`, `guest/`, `container/`, `cloud-init/`, `tools/`, `tests/`, `.github/`, `design/requirements.md`, `design/spec.md`, `LICENSE`, `docs/`); the text it replaces is the old README, `git show f9c3479:README.md`. You may run `./devvm --help` and other commands of devvm that only read.

- First list for yourself, from the code, the variants the product comes in; then check the first screen (the text before the second heading): a reader who stops there knows which variants exist. Compare your list with the section "The statement after the round" and the variants table of `design/research/benefits-readme/product-statement.md` and report a difference in either direction.
- Check every command, option, path, output sketch and link (also that every file linked under `docs/` exists and holds the section the link's title names).
- Trace every claim of what a mechanism does or prevents to the code or a specification, not to another text.
- For every sentence about what the product does, outside sections named after one variant, say for which variants it holds and whether the sentence or its heading says so.
- For every sentence that says why the product exists, what its author wanted or whom it is for, find the line of `design/research/benefits-readme/why.md` it rests on and that line's marker; a motive with no `[answered]`, `[relayed]` or `[record]` line behind it is a finding. (Lines marked `[answered]` `[stand-in]` count as the owner's in this run.)
- For every sentence about what a reader would do without the product, find its row in `design/research/benefits-readme/spares.md` and that row's source.
- Nothing only specified or proposed reads as built. Everything the old text's opening and first-steps sections told their readers that is still true is there, is in a document under `docs/` (the old reference sections were moved there as they were), or was dropped on purpose (`design/research/benefits-readme/draft-notes.md`).

Of the research folder read only `product-statement.md`, `why.md`, `spares.md`, `draft-notes.md` and the two brief files; no file named `fact-check-*` or `arguments*`.

Known open points, not to be reported again: devvm's messages point to sections "in the README" that are now under `docs/` (the README lists them under their old names); the documents under `docs/` are the old text and are not checked in this run beyond their links from the README; at a first `devvm setup`, Enter at the question about agent machines answers yes (the README is to tell the reader to answer `n`).

Do not judge tone. Write the file your starting message names: each finding with the quoted line, what is wrong, the source (`file:line`) and a corrected wording; separately, questions about the code itself; what you checked and found correct; what you could not check; then passages that are true but look irrelevant to the readers, each with one line on why, as suggestions. Final message: the findings in short, one line each.
