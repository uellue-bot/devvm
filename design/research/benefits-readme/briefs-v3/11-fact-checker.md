# Brief: the fact check (step 11), for each of two checkers

First read and follow `/home/dev/devvm/.worktrees/why-d/design/research/benefits-readme/briefs-v3/00-rules.md`.

Another agent does the same task independently; you will not see each other's work. Do not
name yourself, your model or a number for your output in it.

Fact-check `/home/dev/devvm/.worktrees/why-d/README.md` (the working tree of branch `why-d`,
not yet committed or at the commit `git log -1 -- README.md` shows) against the code and
documents of devvm in `/home/dev/devvm/.worktrees/why-d` (`devvm`, `defaults.env`,
`install.sh`, `images`, `guest/`, `cloud-init/`, `container/`, `tests/`, `design/requirements.md`,
`design/spec.md`, and the linked documents under `docs/` for whether a link and a section
name exist); run `./devvm --help`. The text it replaces is `git show f980c78:README.md`. Of
`design/research/benefits-readme/` read only `product-statement.md`, `why.md`, `spares.md`,
`readers-v3.md` and `draft-notes-v3.md`.

- First list for yourself, from the code, the variants devvm comes in; then check the
  text: the first screen (the text before the second heading) names the variants of the
  main axis (the backend: a libvirt VM by default, a Podman or Docker container) once, and
  the body names every other; do not ask for more variants on the first screen. Compare
  your list with `product-statement.md` and report a difference in either direction.
- Check every command, option, path, output sketch and link.
- Trace every claim of what a mechanism does or prevents to the code or a specification,
  not to another text.
- For every sentence about what devvm does, outside sections named after one variant, say
  for which variants it holds and whether the sentence or its heading says so.
- For every sentence that says why devvm exists, what its author wanted or whom it is for,
  find the line of `why.md` it rests on and that line's marker; a motive with no
  `[answered]`, `[relayed]` or `[record]` line behind it is a finding.
- For every sentence about what a reader would do without devvm, find its row in
  `spares.md` and that row's source.
- Nothing only specified or proposed reads as built. Everything the old text told its
  readers that is still true is there, in a linked document under `docs/`, or was dropped
  on purpose (`draft-notes-v3.md`).

Known open points (not findings): the owner could not be asked (Q1 to Q7 of `why.md`);
devvm's messages still cite README section names for material that is under `docs/`;
`setup` proposes agent machines by default with Enter as yes, and `create` then refuses
(spares P1); `destroy` keeps the host key (P4). Do not judge tone.

Write `/home/dev/devvm/.worktrees/why-d/design/research/benefits-readme/<your file>` where
`<your file>` is given in the message that started you. Then a final message, and the same
in the file: each finding with the quoted line, what is wrong, the source (`file:line`) and
a corrected wording; separately, questions about the code itself; what you checked and
found correct; what you could not check; then passages that are true but look irrelevant
to the readers, each with one line on why, as suggestions.
