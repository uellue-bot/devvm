# Draft notes (step 10)

By the drafter (a sub-agent, Fable 5.2), 2026-12-18, in the worktree of branch `why-a`. Not
reviewed by a person. Brief: `briefs/10-drafter.md`. Written: `README.md` (anew), the
corrections in `docs/` listed below, and this file. Nothing was committed.

## What was written

- `README.md`: the first screen and the seven sections of `outline.md`, in its order and under
  its headings. The `###` headings of "Which machine when" and `### Developing devvm` have the
  names devvm's messages use (`grep -n README devvm`, `tests/run.sh:15`).
- The phrase "Shared folders are served as you", which `devvm:2386`, `devvm:2401` and
  `defaults.env:26` name as a place in the README, is no heading in the new text: the README
  has `### Shared folders` with the words "served as you" and the link to
  `docs/shared-folders.md`, where the paragraph of that name stands (line 93).
- Tables have lines longer than 95 characters (a table row cannot be wrapped); every other line
  of the README is within 95. `docs/copying.md` has such table lines already.

## Facts of the current README left out of README and docs

`docs/` holds the old README's sections from "Prerequisites" to "Developing devvm" (old lines
21 to 1290), so only the old opening (lines 1 to 19) could be lost. Of it:

| Fact or wording of the old text | Left out because |
|---|---|
| "quick to create, reset and destroy" (old line 3) | a claim of speed without a measurement (the brief's tone: speed only with the mechanism or measurement behind it) |
| "Like a devcontainer, but a whole machine" (old line 6) | the old account of the product, which is not carried over (`frame.md`); the product statement says devvm is no devcontainer implementation |
| the list of uses "Docker Compose orchestration ..., privileged containers, kernel and system settings, system-wide installs" (old lines 6-8) | a statement of what devvm is for; `why.md` has it only as `[record]` text written by an agent from what was built, and the product statement leaves the purpose out. The README says what the mechanisms do (root, system packages and Docker in the machine). Kernel and system settings and privileged containers are not named |
| "membership in the host's `docker` group is effectively root" (old line 7) | stands in `docs/installation.md:42-43` and `docs/containers.md` ("as good as root on the host"); the first screen names no term of another tool |
| "a coding agent that should be free to do all of that, where its mistakes do not hit the host system" (old lines 8-9) | "do not hit the host" claims more than the code gives (A2's corrected scope, E5); the README gives the mechanisms and their limits in "What the machine can reach, and what it cannot" |
| "`devvm` acts on the git repository of the current directory, the *project*" (old line 17) | the term is used, not defined; `docs/installation.md` ("it acts on the repository of the current directory") keeps the fact |

Left out of the README on purpose, each in its document (as `outline.md` says): every setting's
name and default, each host's particulars, the rules of `cp`, the enrolment interface, the
container image's contents, `create --no-wait`, `devvm ip`, port forwarding, `status`,
`devvm init`, `devvm update` and `--version` (the README says only "again to update" of
`install.sh`).

Not written, as the outline says: how to cite (the repository has no citation file).

Removed from `docs/commands.md` with the corrected sentence about `--help` (below): "and
`devvm -n VM --help` works anywhere". It is still true and no longer needed, since `--help`
works without `-n`.

## Corrections in `docs/`

Every document: the first heading is now the title (`#`). In `docs/configuration.md` "The
guest's image" and in `docs/names.md` "Long-lived VMs" moved from `###` to `##` with it.
`docs/installation.md` and `docs/project.md` had a title already. The fourteen heading lines
were changed with `sed -i` on the exact line; every other change with the editor.

Differences between text and code (inventory, "Differences between the texts and the code"):

| Item | File and line now | Was | Is | Source checked |
|---|---|---|---|---|
| 1 | `docs/commands.md:38-39` | "`devvm --help` prints the commands; outside a git repository it fails with ... (a known defect), and `devvm -n VM --help` works anywhere." | "`devvm --help` prints the commands, also outside a git repository." | `devvm:1093-1094` (help passes without a branch); `tests/unit/cli.sh:100-107` |
| 2 | `docs/containers.md:42-43` | packages "openssh-server, sudo, cloud-init, tini, iproute2, curl, xz" | adds "ca-certificates" and "on Debian and Ubuntu lsb-release" | `container/Containerfile:17` (apt: both), `:27` (dnf: ca-certificates, no lsb-release) |
| 5 | `docs/installation.md:27-29` | `curl` and `python3` on the host not named | a new item names both, what uses them, and that devvm neither checks nor names them | `devvm:1324` (`curl` downloads the base image), `devvm:5568` (`prune` runs `python3`); no check: `devvm:111-124` as cited by `arguments.md`, A19 |
| 7 | `docs/configuration.md:44` | "traversable by the `libvirt-qemu` user" | adds "(on Rocky `qemu`)" | `devvm:77-79` |
| 9 | `docs/containers.md:6-8` | the commands a container takes, without `status` and `ip` | adds `status`, `ip` (`ls` is named in the next sentence) | `devvm:5134` (`status` for a container), `devvm:1721` (`ip`) |

Not corrected, since they lie outside the moved sections or outside this brief: item 3 (the
README now says that Ubuntu 22.04 is tried as a host in unit tests only, from
`design/requirements.md:355` and `devvm:68-70`; `docs/installation.md:6-7` still lists 22.04
among the supported hosts, which is a question for the owner, not a difference to the code),
items 4, 6 and 8 (code, help text and the specification).

Links and references between sections:

| File and line now | Was | Is |
|---|---|---|
| `docs/commands.md:25-26` | see "Prerequisites" | `[Prerequisites](installation.md#prerequisites)` |
| `docs/configuration.md:14` | see "Agent machines" | `[Agent machines](agent-machines.md)` |
| `docs/configuration.md:57` | `[images](images)` | `[images](../images)`: the table is in the repository's root |
| `docs/containers.md:154` | `[Agent machines](#agent-machines)` | `[Agent machines](agent-machines.md)` |
| `docs/agent-machines.md:32` | `[Machines in containers](#machines-in-containers)` | `[Machines in containers](containers.md)` |
| `docs/agent-machines.md:50` | see "A VM from a remote" | `[A VM from a remote](from-remote.md)` |
| `docs/shared-folders.md:8` | see "Agent machines" | `[Agent machines](agent-machines.md)` |
| `docs/shared-folders.md:68-69` | see "Usage" | `[Usage](commands.md)` |
| `docs/shared-folders.md:89-90` | see "Without a shared checkout: push and fetch" | `[Without a shared checkout: push and fetch](push-fetch.md)` |
| `docs/installation.md:40` | `[Machines in containers](#machines-in-containers)` | `[Machines in containers](containers.md)` |
| `docs/push-fetch.md:48-49` | "an agent machine (below)" | "an agent machine (see `[Agent machines](agent-machines.md)`)" |

Where a changed line grew past about 100 characters it was broken into two; no other text moved.

Left as they are: `docs/project.md:14` (see "reset": a command, not a section; it is described
in `docs/commands.md`); the words "above" and "below" that point within their own document
(`docs/claude-code.md:42`, `docs/containers.md:143`, `151`, `docs/agent-machines.md:112`,
`docs/developing.md:49`, `docs/copying.md:38`, `docs/names.md:23`, `docs/configuration.md:12`).

## Claims of the README and their scope

- First screen: the four benefits stand under "With devvm, by default:"; their limits are in
  "What the machine can reach, and what it cannot" (A2, A13, A18 as corrected in
  `arguments.md`) and in the last row of the table (A1, A28: two clones on the same branch).
- "What devvm settles", middle column: from `spares.md`, ways A and C, worded as what to find
  out, decide and do. The sentence that the comparison is on paper stands under the table.
- The example lines in "A first machine" are devvm's own messages with example values:
  `devvm:2082` ("shares ... at ..., writable"), `devvm:3172`, `3189`, `4902` ("is ready, with
  snapshot "clean" to return to."), `devvm:503` ("Make VMs agent machines by default?").
- Motives: the README states none. It says whom it is for in the reader's terms (`readers.md`,
  R2, `[assumed]`), not whom the owner built it for.

## Questions this draft leaves (for the hand-over)

- devvm's messages name README sections; "Shared folders are served as you" is now a
  paragraph of `docs/shared-folders.md`. Should the messages name the documents?
- `docs/installation.md` lists Ubuntu 22.04 as a supported host; the requirements say it is a
  host in unit tests only.
- The help address (the repository's issues) has no source but their use.
