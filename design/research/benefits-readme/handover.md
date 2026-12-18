# Hand-over: a new README for devvm

## For the owner

A benefits argumentation (kaizen plugin, skill `benefits`) was run on devvm's README while
you were away, from your notes of 2026-12-18. Nothing is pushed or posted: the branch
`why-c` holds the new `README.md`, the old one's reference moved to `docs/`, and the
material under `design/research/benefits-readme/`. Publishing any of it is yours.

To confirm first, and the questions the run could not ask you:

- **1** The product statement: "devvm is one command that makes and manages a separate
  machine for working on a git repository: by default a virtual machine (libvirt/KVM), or
  a container run by Podman or Docker. It is for letting a coding agent, or one's own tests
  and services, work freely in there, with what could do more damage than one is willing to
  absorb kept out of reach, and without having to become an expert in virtualisation or
  containers first." It no longer opens with "like a devcontainer, but a whole machine"
  and no longer calls devvm "libvirt/KVM virtual machines". Right?
- **2** The frame: the README holds what a reader needs to decide and to start (about
  2 500 words); the reference moved unchanged, but for nine corrections, to eight documents
  under `docs/`. Right?
- **3** The readers: the first screen is written for your colleague who lets an agent work
  on the workstation and is "not ready to become a containerization and virtualization
  expert". The run assumed of them: git, a shell, an ssh key, `apt` when told the line;
  never made a VM from the command line. Right?
- **4** How much of Werkstatt and of the agent's own account belongs in devvm's README?
  The text has one short section on agent machines and does not name Werkstatt.
- **5** Sharing the checkout or not, and a VM from a remote: when do you take which? The
  text says only what each does.
- **6** Guests of Ubuntu and Rocky: for which reader?
- **7** "Without special groups or root privileges": the text says it for Podman only.
- **8** For whom is devvm not? The text says only that it is tried on Linux hosts and that
  its images are x86-64.
- **9** May the colleague who uses devvm, and the first user's notes in issue 16, be
  mentioned in public? Both are left out.
- **10** Which other sources exist: support tickets, the FMEA, a funder's call?
- **11** The first reader's answers (below): do they say what you would want a colleague
  to say after the first screen?

The why was **not thin**: your notes say what you did before, what was wrong with it and
whom devvm is for. The text states your reasons in two sentences ("What devvm takes off its
user", last paragraph), in their sense and without quoting you; everything else it says
about devvm is what the code does.

Questions about the product that the run met (none is changed in the code; none is posted):

- **12** The first `devvm setup` asks "Make VMs agent machines by default? [Y/n]" and Enter
  means yes; `devvm create` in a checkout then makes nothing and names `--no-agent`. A
  first user who takes the defaults is stopped at the first machine. Is yes the right
  default for someone who has only a checkout?
- **13** The pool folder that setup proposes on a host with libvirt cannot be made by the
  user; setup stops and names the `sudo install -d` line. Wanted so?
- **14** `destroy` keeps an ordinary machine's host key and no command removes it.
- **15** `DEVVM_CLAUDE_TOKEN_FILE` can be set by a project's `.devvm/config.env` or the
  environment, not only by `site.env`: a repository could name a token file of the user's.
  Meant so? (Both fact checkers; `devvm:6516-6534`.)
- **16** No check of the host's architecture; the image table holds x86-64 builds only.
- **17** `devvm --help`, messages and `defaults.env` cite sections of the README by name
  ("Machines in containers", "Shared folders are served as you", ...). The new README keeps
  a short section of each name that links to `docs/`; the AppArmor rule and Docker's
  forward policy now lie one link further. Should the messages name the documents?
- **18** `devvm ls` lists every libvirt VM of the host, other users' too, and
  `devvm -n NAME destroy` acts on any of them after asking.
- **19** The upgrade path from the data management system repository
  (`~/.config/modama-devvm/site.env`): still needed?
- **20** No licence line was in the old README and no citation file exists; the new text
  names MIT and the file `LICENSE`. A `CITATION.cff`?
- **21** The texts that say what devvm is beside the README still say "disposable
  libvirt/KVM development VMs": `devvm:2`, `CLAUDE.md`, and the repository's description on
  GitHub (not read in this run).

- **22** The first steps add the user to the group `libvirt`; the README does not say what
  that membership grants on the host (the old one said it of the group `docker` only).
  The first reader asked; no source in the repository answers.

The first reader (an agent given only the first screen, as your colleague) said: it is "a
command that makes a separate VM (or container) for one git repository. A coding agent
works inside it, and the machine shares my checkout and nothing else of my workstation";
that it is for them; that without it they would keep running the agent as themselves and
watch it, and "would not build the machine by hand"; and that they would go on to "A first
machine". They would have stopped at the agent-machine question of `devvm setup` (12).

A debrief of this run can be had with `/kaizen:debrief`.

## For agents

Not reviewed by a person. Written in the agent machine `werkstatt-dev`, by a session on
Claude Fable 5.2 with sub-agents; the models and the cost per step are in `field-test.md`.

**The why with its markers:** `why.md` (W1 to W50; 36 lines `[answered]` from
`owner-notes.md`, 9 `[record]`, 5 `[derived]`; none `[relayed]`, `[assumed]` or
`[stand-in]`). **The product statement** with its differences to the old text:
`product-statement.md`. **The readers:** `readers.md` (R1 to R9; what R1 knows is
`[assumed]`).

**The text:** `README.md`; the moved reference: `docs/prerequisites.md`,
`docs/configuration.md`, `docs/usage.md`, `docs/shared-folders.md`,
`docs/remote-and-agent-machines.md`, `docs/containers.md`, `docs/claude-code.md`,
`docs/developing.md` (moved and corrected, not written anew; a later run takes them).

**Where each pressure point is struck:** `draft-check.md`, the table (headings as in the
draft; the rework renamed "What it takes off you" to "What devvm takes off its user" and
"Help, and how devvm is developed" to "Help"). **The coverage** in both directions:
`outline.md`.

**The findings and what became of each:** `findings.md` (28: 25 applied by the rework, 3
answered by the session; of these, 11 made by both fact checkers, 9 by one and checked
against the code first, 6 by the session's check, 2 by a checker and the session). The
arguments' check: `arguments-checked.md` (14 rows corrected for scope, none dropped). The
first reader: `first-reader.md`, and `field-test.md`, step 12, for what became of it.

**What was not checked:** nothing was run but `./devvm --help`, `./devvm images`,
`./devvm --version` and `tests/run.sh private lint unit`; no machine was made, so every
statement about behaviour rests on the code and its tests, and the comparison with the
other tools (`spares.md`) is on paper, mostly from their own documentation (two points
from comments in devvm's code); whether CI passes; the tracker's and the clone's URLs; the
content of the documents under `docs/` beyond the nine corrections; the pages `spares.md`
cites were read by one sub-agent only; `DEVVM_E2E_REQUIRED=1 tests/run.sh all` (the
project's check before a branch is handed over) was not run: this run may not make
machines. The repository's description on GitHub was not read.

**Commands:** `git -C /home/dev/devvm/.worktrees/why-c log --oneline upstream/main..why-c`;
`tests/run.sh private lint unit` (result in `field-test.md`).
