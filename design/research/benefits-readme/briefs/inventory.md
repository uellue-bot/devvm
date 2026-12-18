# Brief: inventory

First read `/home/dev/devvm/.worktrees/why-pilot/design/research/benefits-readme/briefs/rules.md`
and keep to it. Of the research folder, read only that file and this one.

Make an inventory of what devvm offers, as the first step of a benefits argumentation
for its README (`/home/dev/devvm/.worktrees/why-pilot/README.md`, to be written anew).
devvm is the repository in `/home/dev/devvm/.worktrees/why-pilot`.

Sources, in this order of authority: the code and what it installs or places (`devvm`,
`install.sh`, `defaults.env`, `images`, `cloud-init/`, `container/`, `guest/`,
`tools/image-entry`, `.devvm/`), the commands' help (run it as `./devvm --help` in the
worktree; other reading commands as the rules allow), the tests (their bodies:
`tests/unit/`, `tests/e2e/`, `.github/workflows/tests.yml`); then the specifications
and design records (`design/requirements.md`, `design/spec.md`); then the current text
(`README.md`, 12 645 words), which may be out of date or wrong: a list of what to
verify, not a source of the product's shape. Where a text and the code differ, the
code holds; list the difference.

Take the areas and the product's shape from the code and the help, not from the
current text's headings. Look for variants where code shows them: options with a fixed
set of values, optional dependencies and extras, entry points and plugin registries,
branches on a platform or a tool found at run time, settings files and environment
variables, a matrix in the continuous integration. Say which code you read in full and
which only in part; a variant may sit in the part you did not read, so search the rest
for the places above.

Write `/home/dev/devvm/.worktrees/why-pilot/design/research/benefits-readme/inventory.md`.
Start with "Sources read": which code you read in full, which behaviour you took from a
text, what was not run. Then one row per item a reader would notice (a command, an
option, a property, a safeguard, a default, a habit the product enforces, a document
they get), grouped by area, each row with an id (`I-<area>-<n>`). Per row: a short
name; what it does for its user in one plain sentence (no internal names); its state
(built on the default branch, specified but not built, only a proposal, or "documented,
not verified" where only a text backs it); its scope (all, or the variants, platforms
or configurations it holds for, in the product's words; "all" only where the code or a
test shows it for each); its source (file and line or section).

End with a table per area: when it last changed, the size of the change that
introduced it (files, lines, tests), and the reason its commit, issue or specification
gives, quoted, or "none recorded". Read the whole history (`git log upstream/main`,
121 commits since 2026-10-27). Many records cite issues of `uellue-bot/devvm`: those
may not be read in this run; cite what the commit message or `design/` quotes of them
and say "issue not read".

Also note, per text you take a reason from, who wrote it as far as the repository
shows (the commit's author, a `Co-Authored-By` trailer, a "reconstructed" or "not
reviewed" mark).

Completeness over polish. Final message: rows per area, per state and per scope; the
variants found, per axis; the differences between text and code.
