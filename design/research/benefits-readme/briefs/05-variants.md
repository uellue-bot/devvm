# Brief: variants (step 5)

First read `/home/dev/devvm/.worktrees/why-b/design/research/benefits-readme/briefs/00-rules-for-all.md`: its rules hold for you.

List what devvm is made of at the top level, from its code alone: the repository in `/home/dev/devvm/.worktrees/why-b` (`devvm`, `install.sh`, `defaults.env`, `images`, `guest/`, `container/`, `cloud-init/`, `tools/`, `.devvm/`, `.github/`, `tests/`), without reading `README.md`, `CLAUDE.md`, anything under `design/` (the specification, the requirements, and the research folder with the inventory), or issues and pull requests. You may run `./devvm --help` and `./devvm <command> --help`.

Every axis along which it comes in variants (backends, modes, editions, platforms, guests, plans), each with its values, the default and where the code chooses (`file:line`); and every top-level command or entry point with one line on what it does. Look for variants where code shows them: options with a fixed set of values, optional dependencies and extras, entry points and plugin registries, branches on a platform or a tool found at run time, settings files and environment variables, a matrix in the continuous integration.

Write `/home/dev/devvm/.worktrees/why-b/design/research/benefits-readme/variants.md`. Final message: the axes with their values.
