# Frame (step 1)

By the session (Fable 5.2), 2026-12-18. A proposal: the person confirms it in the round of step 6,
which did not take place in this run (the person could not be reached); it stands unconfirmed.

Form: the full benefits argumentation, on the person's yes given with the task (ceiling $50, stop
and report at $38). Everything on paper; no ranking.

## The text

- **Which:** `README.md` at the root of devvm (`modama-rdm/devvm`), as a whole, written anew.
- **Where it appears:** the repository's front page on GitHub; in the clone
  (`~/.local/share/devvm/README.md` after the install); and as the place devvm's own messages send
  a user to: the help and the error messages name the README sections "A VM from a remote",
  "Machines in containers", "Agent machines", "Development with Claude Code", "The guest's image"
  and "Shared folders" / "Shared folders are served as you" (`grep -n README devvm`), and
  `tests/run.sh:15` names "Developing devvm".
- **Public:** read as public: the text gives an `https://github.com/modama-rdm/devvm` clone line
  without credentials and the repository has an MIT `LICENSE`. Not verified against GitHub's
  visibility setting in this run (`[assumed]`).
- **What a text there does as a text** (the current README does each, so the new one does too):
  says what devvm is; prerequisites; installing and updating; first steps (`setup`, `create`,
  `ssh`, `destroy`); the settings; each area's options (shared folders, VM names, push and fetch,
  copying, a VM from a remote, containers, agent machines, Claude Code, test runs, project
  configuration); upgrading from the version in the data management system repository; developing
  devvm (tests, CI). The current README has no section on the licence, on where to get help or on
  how to cite; the outline of step 9 asks for them, from `LICENSE` and the repository alone.

## Length and split

No length limit is taken from the old text (12,645 words, 1,236 lines, first screen 190 words). The
first screen is short (about 250 words); the README holds what a reader needs to decide and to get
started. What is reference (every option, every case, every host's particulars) moves to documents
of their own under `docs/`, which do not exist yet; the outline (step 9) says which. Moved text is
moved and corrected where the inventory finds it wrong, not written anew.

One constraint from the code: because devvm's messages name README sections (above), the README
keeps a section of each of those names, short, with a link to the document that holds the rest.
Whether the messages should name the documents instead is a question about the product, for the
hand-over.

## What is not carried over

The current text's facts go to the inventory to be verified. Its opening, its order and its account
of the product ("libvirt/KVM virtual machines for development and tests ...") are not carried over:
the product statement of step 5 is written from the code.

## Where the material goes

`design/research/benefits-readme/` in the worktree (this folder); the filled briefs in `briefs/`
beside their outputs. No key files are needed (no ranking). Copies of the upstream issues read with
`werkstatt-read` stay in the session's scratch folder and are cited by id.
