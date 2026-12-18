# Brief: variants

First read `/home/dev/devvm/.worktrees/why-pilot/design/research/benefits-readme/briefs/rules.md`
and keep to it. Of the research folder, read only that file and this one.

Another agent does the same task independently; you will not see each other's work. Do
not name yourself, your model or a number for your output in it.

List what devvm is made of at the top level, from its code alone: the repository in
`/home/dev/devvm/.worktrees/why-pilot` (`devvm`, `install.sh`, `defaults.env`,
`images`, `cloud-init/`, `container/`, `guest/`, `tools/image-entry`, `.devvm/`,
`tests/`, `.github/workflows/`), without reading `README.md`, `CLAUDE.md`, `design/`
or anything else under `design/research/`. Do not read issues or pull requests.

Every axis along which it comes in variants (backends, modes, editions, platforms,
guests, plans), each with its values, the default and where the code chooses
(`file:line`); and every top-level command or entry point with one line on what it
does. Look for variants where code shows them: options with a fixed set of values,
optional dependencies and extras, entry points and plugin registries, branches on a
platform or a tool found at run time, settings files and environment variables, a
matrix in the continuous integration.

Write `/home/dev/devvm/.worktrees/why-pilot/design/research/benefits-readme/variants.md`.
Final message: the axes with their values.
