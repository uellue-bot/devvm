# Frame: devvm's README

Step 1 of the benefits argumentation (kaizen plugin, skill `benefits`), written by the
session (Claude Fable 5.2) on 2026-12-18. A proposal: the person confirms it in step 6.
Not reviewed by a person.

## The text

- **Which:** `README.md` at the top of the repository, as a whole (12 645 words, 1 236
  lines at `f9c3479`).
- **Where it appears:** the front page of the repository on GitHub
  (`github.com/modama-rdm/devvm`) and the file in every clone; `devvm`'s help and
  messages point into it by section name ("README, \"Machines in containers\"").
- **Public:** treated as public. Not verified in this run: the repository's visibility
  was not looked up.

## What the text does as a text

The current README does each of these, so the new text does too:

| Job | In the current README |
|---|---|
| Say what devvm is and for whom | the opening, lines 1 to 19 |
| Prerequisites on the host, per distribution | "Prerequisites" |
| Installing, updating, which version runs | "Installation" |
| First steps | "Usage", first block |
| Settings: where they live, their order, the site's limits, the guest's image | "Configuration", "The guest's image" |
| Reference per area: lifecycle and snapshots; shared folders; VM names and long-lived VMs; push and fetch; copying files; a VM from a remote; machines in containers; agent machines; development with Claude Code; test runs; project configuration | one section each |
| Upgrading from the version in the data management system repository | its section |
| How devvm is developed and tested | "Developing devvm" |

Not in the current README: the licence (a `LICENSE` file exists, MIT) and where to
report a problem. Both are proposed as one line each at the end; the person decides.

## Length and what may move

No length is taken from the old text. The first screen is short: what devvm is, its
variants, whom it is for, what it takes off them, how to try it. The rest is as long as
the product needs.

Proposed split, to be settled by the outline (step 9): the README keeps the first
screen, prerequisites, installing, first steps, a section per reader's question, and a
short account of each area with its commands; the detailed reference of an area
(every option, every refusal and its wording, the measurements) moves to documents
under `docs/`, one per area, linked from the README. devvm's messages cite README
sections by name: a section that moves keeps its heading in the README with a summary
and the link, so that those citations still lead somewhere.

## What is carried over, and what is not

- The current text's facts go to the inventory, as a list of what to verify against
  the code.
- Its opening, its order and its account of the product are not carried over.
- The readers are fixed in step 5, not here.

## Where the outputs go

Every step's output is a file in `design/research/benefits-readme/`; the filled briefs
are in `design/research/benefits-readme/briefs/`. The files that say which blind
sub-agent ran on which model are kept in the session's scratch folder until the
hand-over, and the record (`field-test.md`) names the models.
