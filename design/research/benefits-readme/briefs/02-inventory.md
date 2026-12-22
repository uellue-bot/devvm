# Brief: inventory (step 2)

First read `/home/dev/devvm/.worktrees/why-a/design/research/benefits-readme/briefs/00-rules-for-all.md`;
its rules hold.

Make an inventory of what devvm offers, as the first step of a benefits argumentation for its
`README.md`. Sources, in this order of authority: the code (`devvm`, `guest/setup-dev.sh`,
`container/`, `cloud-init/`, `install.sh`, `defaults.env`, `images`, `.devvm/`, `tools/`) and what
it installs or places, the commands' help (run `./devvm --help` in the worktree), the tests (their
bodies, `tests/unit/`, `tests/e2e/`; you may run `tests/run.sh unit`); then the specifications and
design records (`design/requirements.md`, `design/spec.md`: reconstructed by an agent on 2026-11-04
and kept current by agents since; material to verify); then the current text (`README.md`), which
may be out of date or wrong: a list of what to verify, not a source of the product's shape. Where a
text and the code differ, the code holds; list the difference.

Take the areas and the product's shape from the code and the help, not from the current text's
headings. Look for variants where code shows them: options with a fixed set of values, optional
dependencies and extras, entry points and plugin registries, branches on a platform or a tool found
at run time, settings files and environment variables, a matrix in the continuous integration
(`.github/workflows/tests.yml`). Say which code you read in full and which only in part; a variant
may sit in the part you did not read, so search the rest for the places above.

Write `/home/dev/devvm/.worktrees/why-a/design/research/benefits-readme/inventory.md`. Start with
"Sources read": which code you read in full, which behaviour you took from a text, what was not
run. Then one row per item a reader would notice (a command, an option, a property, a safeguard, a
default, a habit the product enforces, a document they get), grouped by area. Give every row an id
(area letter and number, e.g. `C3`). Per row: a short name; what it does for its user in one plain
sentence (no internal names); its state (built on the default branch, specified but not built, only
a proposal, or "documented, not verified" where only a text backs it); its scope (all, or the
variants, platforms or configurations it holds for, in the product's words; "all" only where the
code or a test shows it for each); its source (file and line or section).

End with a table per area: when it last changed, the size of the change that introduced it (files,
lines, tests), and the reason its commit, issue or specification gives, quoted, or "none recorded".
Read the whole history (121 commits, 2026-10-27 to 2026-12-17). For the reason of a change, the
commit message is the record; issues and pull requests of modama-rdm/devvm only as the rules allow.
Note for each quoted reason who wrote it, from what the repository shows (the commit's author, a
`Co-Authored-By` trailer).

Completeness over polish. Final message: rows per area, per state and per scope; the variants
found, per axis; the differences between text and code.
