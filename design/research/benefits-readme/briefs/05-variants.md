# Brief: variants (step 5)

First read `/home/dev/devvm/.worktrees/why-a/design/research/benefits-readme/briefs/00-rules-for-all.md`;
its rules hold.

List what devvm is made of at the top level, from its code alone: the worktree
`/home/dev/devvm/.worktrees/why-a` (`devvm`, `guest/`, `container/`, `cloud-init/`, `install.sh`,
`defaults.env`, `images`, `.devvm/`, `tools/`, `tests/`, `.github/workflows/`), without reading
`README.md`, `CLAUDE.md`, anything under `design/` (the requirements, the specification and the
research folder with the inventory), and without reading any issue or pull request. You may run
`./devvm --help`.

Every axis along which it comes in variants (backends, modes, editions, platforms, guests, plans),
each with its values, the default and where the code chooses (`file:line`); and every top-level
command or entry point with one line on what it does. Look for variants where code shows them:
options with a fixed set of values, optional dependencies and extras, entry points and plugin
registries, branches on a platform or a tool found at run time, settings files and environment
variables, a matrix in the continuous integration.

Write `/home/dev/devvm/.worktrees/why-a/design/research/benefits-readme/variants.md`. Final
message: the axes with their values.
