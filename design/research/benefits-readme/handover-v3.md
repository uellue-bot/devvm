# Hand-over: devvm's README, third version of the benefits skill

Step 13, by the session (Claude Opus 5.5), 2026-12-22. Not reviewed by a person. A partial
run: steps 4 and 9 to 13 redone; steps 1 to 3, 5, 7 and 8 reused from the earlier run
unchanged (`frame.md`, `inventory.md`, `variants.md`, `why.md`, `product-statement.md`,
`spares.md`, `arguments-checked.md`). Nothing pushed or posted; publishing is the owner's act.

## To confirm first

- **The why** (`why.md`, unchanged): not thin; 36 of its lines are the owner's own words
  (`owner-notes.md`). Its open questions Q1 to Q7 still stand, unanswered: above all Q1
  (how much of Werkstatt belongs in devvm's README), Q4 ("without special groups or root
  privileges" for Podman only; the README says so), Q6 (colleagues and the first user's
  notes are left out of the text).
- **The reader** (`readers-v3.md`): someone who runs Claude Code on their own Linux
  workstation and has become uneasy about it; knows a shell, `sudo`, git and Claude Code
  as a user, nothing of virtual machines or containers. Narrower than the earlier run's
  (no ssh key, no "VMs and containers as ideas"). Claude Code is kept from W33.
- **The product statement** (unchanged): one command for a separate machine, a virtual
  machine by default or a Podman or Docker container.

## The text

`README.md`: 3632 words, 363 lines; first screen (before the second heading) 274 words.
Commits: b3d7ad1 (draft), 9c4492d (rework), 2e79cd7 (after the first reader).
Pressure points: as listed in `draft-check-v3.md` (F1, F2, F3, F4/F5, F7 on the first
screen; the rest in the body). The comparison with the alternatives names no command or
file of the other tools; each row is the reader's question and what they would have to do.

## What became of the findings

33 rows (the session's check, two blind fact checks) in `briefs-v3/11-rework.md`: 29
applied, 4 left by decision (25, 31, 32, 33). The first reader's four answers match the
product statement and the why; seven points of the first screen and first steps were
corrected (`briefs-v3/12-correction.md`; item 7, a Claude login without a browser, has no
source in `docs/` and stays out).

## Left as they are (first reader, outside the first screen and first steps)

- "The barrier" opens with ssh and virtiofsd terms (agent forwarding, X11, `ForwardAgent`,
  agent socket, `site.env`): the reader would have stopped there and skipped to "Getting
  it running".
- "the same user and group id" in the comparison table is a term the reader lacks.
- The Ubuntu 22.04/24.04 limits meet the reader first as a warning.

## Questions about the product (from the fact checks and the first reader)

- With only Docker installed, `setup` ends with `devvm create --backend docker`, which the
  usual Docker then refuses for the default shared checkout.
- Nothing stops an arm64 host with Podman; `setup-dev` would install x86-64 Node.js.
- `reset` goes back to "clean", taken before `setup-dev`: it drops Claude Code, its login
  and the git identity without saying so when there is no unpushed work.
- `devvm ls` lists every libvirt domain of the host, containers only devvm's.
- No check of `/dev/kvm` (hardware virtualisation) before `create`.
- `install.sh` and devvm's messages cite README sections that now live under `docs/`
  (the README's "Where the rest is" keeps the names findable); `docs/containers.md` has
  the `ls` sketch one column off.
- The memory a workstation needs for the default machine is not documented.

## Not checked

Nothing was run beyond help, `tests/run.sh private lint unit` (all passed; 661 unit
tests, 0 skipped, by the rework) and reading. Anchors were not rendered. The documents
under `docs/` were neither written anew nor fact-checked in this run.

## Models and cost

Session Claude Opus 5.5; drafter, rework and correction Claude Fable 5.2; fact checkers
Claude Opus 5.5 and Claude Sonnet 5.5; first reader Claude Opus 5.5. About 13 dollars at
list price, an estimate: `field-test-v3.md`.
