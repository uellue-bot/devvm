# Brief: corrections after the first reader (step 12)

First read and follow `/home/dev/devvm/.worktrees/why-d/design/research/benefits-readme/briefs-v3/00-rules.md`.
For you it is stricter on one point: of `design/research/benefits-readme/` read only
`first-reader-v3.md` and `readers-v3.md`.

A first reader (R1 of `readers-v3.md`: someone who runs Claude Code on their own Linux
workstation and knows a shell, `sudo`, git and Claude Code, nothing of virtual machines or
containers) read `/home/dev/devvm/.worktrees/why-d/README.md`; the report is
`first-reader-v3.md`. Correct in the README only what concerns the first screen (the text
before the second heading) or the first steps (the sections "Prerequisites",
"Installation", "First steps"), each with as few words as will do, each fact checked
against the code (`devvm`, `install.sh`, `defaults.env`, `./devvm --help`) or `docs/`:

- **1** First screen: the reader could not tell whether a container is as separate as a
  virtual machine. One short clause, by default terms: a virtual machine is the stronger
  separation (the body has the detail in "What it does not do or protect"). Keep the first
  screen within about 270 words.
- **2** Prerequisites: what the workstation needs for the default machine (memory, disk),
  as far as the code or `docs/prerequisites.md` says it; where only a document says it
  ("documented"), say no more than it does.
- **3** Installation: what to do when `~/.local/bin` is not on the `PATH`, as
  `install.sh` prints it.
- **4** First steps: the ssh key in one sentence for someone who has none (what it is
  for, that `ssh-keygen -t ed25519` makes it, that a passphrase is then asked at login
  unless the key is loaded), from `devvm` and the help; no more.
- **5** First steps, where Podman or Docker is already installed: one line saying which
  to take when unsure (a virtual machine, by `--backend libvirt`, where that is what the
  code and `docs/` support), without changing the facts already there.
- **6** First steps, `setup-dev`: that the default (everything) is fine for a first
  machine, and what it prints at its end, from `devvm` (its last `echo` lines).
- **7** First steps, step 4: logging in to Claude Code from a machine without a browser,
  as `docs/claude-code.md` says it; if it says nothing, leave it out and say so.

Do not change anything else; leave the reader's other points (the barrier section's
terms, which are not first steps) as they are. The tone: third person except in steps the
reader follows; plain claims; no rhetorical questions. Run `tests/run.sh private lint unit`
at the end. Write only `/home/dev/devvm/.worktrees/why-d/README.md`. Final message: per item
what you changed (or why not), the first screen's word count (`awk '/^## /{n++} n<1'
README.md | wc -w`), the test result.
