# Hand-over: a new README for devvm from a benefits argumentation

## For people

**State: all thirteen steps done; the text is ready for you to read.** `README.md` on the branch
`why-a` was drafted, fact-checked twice (no wrong command, option, path or link; 22 and 21 places
where the wording said more than the code gives), reworked with those findings, and read by a first
reader who saw only the first screen. Their four answers match the product statement and the why
(below). Nothing was pushed or posted; publishing is your act. The whole check (`tests/run.sh all`
with the end-to-end tests) was not run: the branch is not "ready" in the project's sense.

What to do, in this order:

- **1** Answer the questions below (4 to 9 are the short interview: your why is thin). An answer
  changes the first screen: it states no purpose and no audience of yours yet.
- **2** Read the README (2,937 words, first screen 259) and the first reader's notes.
- **3** Decide on the questions about the product (13 to 23).

### The first reader

A fresh agent in the place of the assumed reader read the first screen only and answered: **what
is it** a command-line tool that gives each checkout or branch its own Linux machine on the
workstation, a VM by default or a container, checkout shared in, login over SSH, with root and
Docker; **is it for me** probably yes, the second paragraph describes my situation, but I cannot
tell whether my workstation can run it or what to install; **without it** `sudo apt` and the
`docker` group on the workstation or a container for the project, at the cost that whatever runs as
me reaches my keys and tokens; **next** follow "A first machine". These agree with the product
statement and with the why's "Before". Unknown on the first screen: libvirt, KVM, Podman,
forwarding an SSH agent. On the first steps it counted, on paper: one decision without a fitting
default and one recovery caused by devvm (questions 13 and 22), and six events caused by the text,
of which five were mended afterwards by the session (what `install.sh` and `setup` print when done,
the `PATH`, 100 GB against 80 GB, the count of stops, a link from the agent-machine question to
"Which machine when"). One stays: nothing tells the reader how to find out whether the workstation
has KVM (question 23). It would have stopped reading in the table "What devvm settles" at the row
on root and shared folders, whose answer it found opaque: left for you to judge.

### To confirm first

**The why is thin.** The repository holds your own words on two annoyances inside devvm ("Logging
in to claude over and over again was annoying", pull request 1; a snapshot "taken too early",
relayed) and one hope ("More to be done with VM in VM where Claude can go ham!", commit 1b229a0).
Nothing in your words says what you did before devvm, what had just happened when it had to change,
or whom it is for beyond you. `why.md` has every line with its marker. So the draft states no
motive of yours and no purpose of devvm, only what its mechanisms do.

**The product statement** (from the code): "devvm is a command-line tool that gives a git checkout
a Linux machine of its own on the same workstation: by default a libvirt/KVM virtual machine, or on
request a Podman or Docker container, with the checkout shared into it and a login over SSH." It
differs from the old README's opening, which names only libvirt/KVM virtual machines (containers
came with 05370d4) and from `CLAUDE.md`'s "disposable" (which d2c34a5 took out of the README);
`product-statement.md` lists the differences.

**The readers:** thirteen, in `readers.md`. The text is written for a developer on a Linux
workstation who runs Docker and tests directly on it or in a container made for the project and has
never made a virtual machine from the command line. That profile is assumed, not on record.

### The questions, unanswered (the round of step 6 was not held; numbers as in `round.md`)

- **1** Is the product statement right?
- **2** Is the frame right: a short README, the reference under `docs/`, a short section under each
  name devvm's messages point to?
- **3** Are these the readers, and is the assumed one the person who knows least among them?
- **4** How did you run the deployment's services and its Docker tests before devvm, and what did a
  normal day of it look like?
- **5** When did you first think "this has to change", and what had just happened?
- **6** What did you not know, or fear to get wrong, with what existed?
- **7** Who else is it for, and what should they be able to do ten minutes after finding it?
- **8** What do you no longer have to think about?
- **9** When do you take a virtual machine and when a container, and what would be lost with one
  alone? The same for a shared checkout, an unshared one, and a machine made from a remote.
- **10** Is the repository public, and is the README's first visitor a stranger or a colleague?
- **11** Which other sources say why people use it (the chats behind "S" and "Werkstatt's record"
  in `design/requirements.md`, notes from colleagues)?
- **12** Where do users get help, and should the README say how to cite devvm?

### Questions about the product that the run raised

- **13** On a first `devvm setup`, Enter answers yes to "Make VMs agent machines by default?"; a
  plain `devvm create` in a checkout then refuses and names `--no-agent` (`devvm:474-475`,
  `4444-4448`). Is yes the right default for a first user who came for a machine with the checkout?
- **14** devvm's messages and comments name places in the README that now lie under `docs/`
  ("Shared folders are served as you", `devvm:2387`, `2402`, `defaults.env:27`; also `devvm:1505`,
  `1511`, `4164`, `defaults.env:22`, `install.sh:47`, `tests/run.sh:15`). Should they name the
  documents, or should the README keep those paragraphs?
- **15** A Docker that does not work in a new VM is reported, and `create` still says the machine
  is ready (`devvm:4734-4741`). Intended?
- **16** `curl` and `python3` on the host are used and neither checked nor named by `setup`
  (`devvm:1324`, `5568`).
- **17** The shared checkout is writable from the machine with `.git` and its hooks, and `create`
  says only which folders it shares (`devvm:1992-2005`, `2079-2084`); the old README explained it,
  the new one does in "What the machine can reach". Should `create` say it?
- **18** Is Ubuntu 22.04 a supported host? `docs/installation.md` (the old README's words) says so,
  `design/requirements.md:355` says only in unit tests.
- **19** An ordinary machine's host key stays after `destroy`, and the AppArmor rule file devvm asks
  for is removed by no command (`devvm:5260-5266`, `2375-2404`).
- **20** Still needed: `devvm ls -a` (changes nothing), the old setting names that stop `create`,
  `docs/upgrading.md`?
- **21** `docs/containers.md` named `tini` for every system; Rocky 10 gets `catatonit` (corrected
  in the document). `container/Containerfile:21-25` tries `catatonit` first on every `dnf` system,
  while its comment says Rocky 9 gets `tini`: which holds?
- **22** The pool folder `setup` offers, `/var/lib/libvirt/images/devvm`, cannot be made by the
  user on a usual host, so the first `setup` stops there and names the `sudo` line
  (`devvm:459`, `539-545`). Should it offer a folder the user can make?
- **23** devvm does not check for KVM, and nothing in its messages or documents says how a user
  finds out whether the workstation has it; the first reader stopped at this. Should `setup` check?

## For agents

Written in the agent machine `werkstatt-dev` by Claude Fable 5.2 (the session) with sub-agents;
not reviewed by a person. Branch `why-a` in `/home/dev/devvm/.worktrees/why-a`, from
`upstream/main` at f9c3479; nothing pushed. Files: `design/research/benefits-readme/`.

### The text

`README.md` (2,937 words by `wc -w`, table bars included; first screen 259): the draft is commit
e524a01 (2,322 words), the rework faf5bfa, the corrections after the first reader the commit after
it. Fourteen documents under `docs/`, the old README's sections moved (dab9e9f, unchanged) and
corrected (e524a01: titles, links, five differences between text and code, listed in
`draft-notes.md`; faf5bfa: `tini` and `catatonit`). The README grew by a quarter in the rework,
mostly in the "Without devvm" column and in scope clauses; whether that table is still worth its
length is the person's call.

### Where each pressure point is struck

`draft-check.md`, table "Per pressure point": 1 to 4 on the first screen, 5 to 7 in "What devvm
settles" and "What the machine can reach", 8 and 9 in "Which machine when", 10 in "Development
with Claude Code", the rest in "Day to day" or the documents.

### Coverage

`outline.md`: every inventory area (A to P) and every variant has a section, a line or a document;
nothing is planned without an inventory row except the help address (its only source is the
tracker's use).

### The findings and what became of each

Arguments (step 8): 22 of 35 doubted by at least one of two blind checkers, all for scope, all
corrected in `arguments.md` ("What the checkers found"), none left out.

The session's check of the draft (`draft-check.md`): F1 (whom it is for), F3 and F4 (the "Without
devvm" column), F6 ("you" outside the steps): applied in the rework.

The fact checks (`fact-check-1.md`, `fact-check-2.md`): **applied in the rework** (faf5bfa, by a
sub-agent that wrote none of the checks), each finding accounted for in `rework-notes.md`. A
finding both made was applied; one that only one made was checked against the code first. Not
applied, each with its reason there: the first row below (decided as its note says, with a pointer
to "Which machine when" added to the first screen); "of one user or of two" for the name collision
(the checker did not try it and asks the owner); the Ubuntu 22.04 line of
`docs/installation.md` (question 18); the checkers' suggestions to drop lines that are true but of
little use (the owner's call). The findings were:

| Finding | Made by | Source |
|---|---|---|
| The first screen names the backends but not agent machines, the unshared checkout, a machine from a remote | both | product statement; see the note below |
| The machine's name comes from the main checkout's folder name, not the repository; "two clones ... name the same machine" holds for folders of the same name | both | `devvm:728-734` |
| On an Ubuntu 24.04 host with a shared folder `create` ends without "clean", and `reset` then fails; the table and the first steps say it is taken | both | `devvm:4886-4907`, `5043` |
| "Docker is installed and checked": a Docker that does not work does not fail `create` | both | `devvm:4734-4741` |
| "(from 1000 up)": an id below 1000 becomes 1000 | both | `devvm:1110-1113` |
| `reset` lists and asks only when it finds unpushed work | both | `devvm:4909-4924` |
| `create --from` in the table of choices lacks `-n NAME`; "Default: an ordinary machine" does not hold after a first `setup` answered with Enter | both | `devvm:4369-4375`, `474-475` |
| "It is for developers and research software engineers": no `[answered]` or `[relayed]` line; "research software engineers" has no line at all | both, and the session | `why.md`, For whom |
| "Today that work runs directly on the workstation, or in a container": rests on `[record]` lines and the assumed profile | both | `why.md`, Before |
| "Without devvm" column: most cells describe a virtual machine made by hand, not what the first screen says the reader does today; three cells say more than `spares.md` ("Nothing reports it", "there is none", "one by one"); no cell comes from the devcontainer command | both | `spares.md` S12 to S14 |
| "removes all three" has no clear referent, does not fit containers, and the host key stays | both | `devvm:5237-5270` |
| "devvm's connections pass none on" leaves out port and socket forwarding (`-R`, `RemoteForward`) | both | `docs/push-fetch.md:49-53` |
| `setup` asks a fourth question (the agent account's login); "three places" counts a refusal of `create` as a stop of `setup` and omits the stop without an SSH key | both | `devvm:455-590` |
| `--trust-unread-definition` not mentioned | one | `devvm:3588-3590` |
| `DEVVM_SHARE_WORKSPACE=0` still shares the folders of `DEVVM_MOUNTS` | one | `devvm:2007-2064` |
| "with KVM" does not apply to hosts with containers only | one | `devvm:831-839` |
| Volumes are on "the machine's own disk" only for a VM | one | inventory M13 |
| `prune`'s conditions are shortened | one | `devvm:5550-5590` |
| "devvm not run as root": under `sudo` the shares are still served as the invoking user | one | to check |
| "Network" says nothing about containers | one | `devvm:4235-4244`, `4290` |
| "The guest's image" omits what a container takes (an OCI reference) | one | help of `create` |
| Docker in a container is left out with a notice, not refused with what to do instead | one, and an argument checker | `devvm:4227-4229` |
| `product-statement.md`: Podman run as root does not map root either | one | `devvm:2153-2171` |
| `draft-notes.md:22` and `frame.md` gave the old README 1,290 lines; it has 1,236 | both | corrected in `frame.md` |

Note on the first finding: the skill's step 11 has the first screen name the variants "once, in the
sentence that says what the product is", and its fact-checker brief asks that a reader who stops
there "knows which variants exist". The product statement lists ten axes; the screen names one (the
backend). Which axes a first screen must name is not said by the skill; the person decides.

Events the text cannot remove (questions 13 to 19 above) are in the draft where a reader meets them
("A first machine", "What the machine can reach").

### What was not done or not checked

- The round with the person (step 6): not held.
- The reworked text was not fact-checked a second time (the skill asks for one pair of checks, of
  the draft); the session's five corrections after the first reader quote `install.sh:39-48` and
  `devvm:571-590`. What the rework could not check is in `rework-notes.md`: among it, that a VM needs KVM
  (no check in the code) and that only a code comment names Ubuntu 24.04 for the missing snapshot.
- The first reader's one stop that the text can mend and that was left: the row on root and shared
  folders in "What devvm settles".
- Everything is on paper: no machine or container was made; `spares.md` counts from the tools'
  documentation and devvm's code, and its counts are a lower bound.
- `tests/run.sh unit`: 661 passed, 0 failed, 0 skipped (run by the inventory, the second argument
  checker and the drafter; here the user is in the group `libvirt`, CI's is not). `tests/run.sh`
  lint and e2e, and `DEVVM_E2E_REQUIRED=1 tests/run.sh all`, were not run: the branch is not "ready".
- The quotes that `design/requirements.md` relays from sessions and from Werkstatt's record were
  not checked against those sources. Issues and pull requests of `uellue-bot/*` and
  modama-rdm/devvm#39 were not read (excluded from this run); modama-rdm/devvm#51 does not exist
  (the history's `#51` is the fork's).
- GitHub's repository description and visibility were not read.
- No ledger (`design/kaizen.md`) was started in devvm: the skill asks to announce a new one and to
  ask whether the repository is public, and nobody could be asked. The friction lines are in
  `field-test.md`.

### Models and cost

Per step, with minutes and the estimated cost: `field-test.md`. In short: the session, the
variants, one argument check, the draft, one fact check and the rework by Claude Fable 5.2; the
inventory, the walker, one argument check, one fact check and the first reader by Claude Opus 5.5.
About $50 estimated in all, at assumed prices (sub-agents $38.62 from token counts, the session's
share guessed at $11).

A debrief of this run can be had with `/kaizen:debrief`.
