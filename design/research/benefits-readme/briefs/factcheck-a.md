# Brief: fact checker

First read `/home/dev/devvm/.worktrees/why-pilot/design/research/benefits-readme/briefs/rules.md`
and keep to it. Of the research folder you may read: that file, this one,
`product-statement.md`, `why.md`, `spares.md` and `draft-notes.md`. Nothing else
there.

Another agent does the same task independently; you will not see each other's work. Do
not name yourself, your model or a number for your output in it.

Fact-check `/home/dev/devvm/.worktrees/why-pilot/README.md` (the working tree's file,
a draft) against the code and documents of the repository in
`/home/dev/devvm/.worktrees/why-pilot` (`devvm`, `install.sh`, `defaults.env`,
`images`, `cloud-init/`, `container/`, `guest/`, `tests/`, `design/requirements.md`,
`design/spec.md`); the text it replaces is `git show upstream/main:README.md`.
`docs/reference.md` is that old text from "Prerequisites" on, carried over; check the
README's links into it (each anchor exists), not the reference itself.

- First list for yourself, from the code, the variants the product comes in; then
  check the first screen (the text before the first `##` heading): a reader who stops
  there knows which variants exist. Compare your list with `product-statement.md` and
  report a difference in either direction.
- Check every command, option, path, output sketch and link. `./devvm --help` may be
  run.
- Trace every claim of what a mechanism does or prevents to the code or a
  specification, not to another text.
- For every sentence about what the product does, outside sections named after one
  variant, say for which variants it holds and whether the sentence or its heading
  says so.
- For every sentence that says why the product exists, what its author wanted or whom
  it is for, find the line of `why.md` it rests on and that line's marker; a motive
  with no `[answered]` or `[record]` line behind it is a finding. (Lines marked
  `[answered] [stand-in]` count as `[answered]` here.)
- For every sentence about what a reader would do without the product, find its row
  in `spares.md` and that row's source.
- Nothing only specified or proposed reads as built. Everything the old text told its
  readers that is still true is there, in `docs/reference.md`, or was dropped on
  purpose (`draft-notes.md`).

Known open points: the counts in `spares.md` are on paper; `docs/reference.md` was
not rewritten; the answers in `why.md` came from a stand-in for the person. Do not
judge tone.

Write your findings to
`/home/dev/devvm/.worktrees/why-pilot/design/research/benefits-readme/factcheck-a.md`:
each finding with an id, the quoted line, what is wrong, the source (`file:line`) and
a corrected wording; separately, questions about the code itself; what you checked and
found correct; what you could not check; then passages that are true but look
irrelevant to the readers, each with one line on why, as suggestions. Final message:
the number of findings and the five gravest, one line each.
