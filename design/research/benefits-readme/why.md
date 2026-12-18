# The why of devvm

Step 4 of the benefits argumentation, by the session (Claude Fable 5.2), 2026-12-18.
Derived from the repository; the person's answers of step 6 are added below as they
come. Not reviewed by a person.

**The why is thin.** Push and For whom have no line in the owner's own first-hand
words, and what people did before devvm is named only once in the record (the
devcontainer); every other alternative is the session's reading of the code. What is
missing: the moment that made the owner start it, what a day looked like before, and
whom else it is for.

## Markers, as used here

- `[answered]`: the owner's own words, first-hand: an answer in this run, a text the
  reading helper marks as the principal's, or a commit message of the owner's without
  an agent's trailer.
- `[record]`: a text in the repository or the tracker, with who wrote it. Most records
  here were written by an agent with the owner as committer (`Co-Authored-By: Claude
  Opus 5.5`; `design/requirements.md` says it was "reconstructed" on 2026-11-04). Where
  such a record quotes the owner, the quote is the record's, not checked against its
  session: it is marked `[record, quoting the owner]`.
- `[derived]`: the session's reading of code or history.
- `[assumed]`: the session's guess.

What was read: `design/requirements.md` (all), `design/spec.md` (headings, quotes),
the messages of all 121 commits (subjects) and of the founding commits (bodies),
`README.md` (opening, prerequisites, installation, usage, the last two sections), the
help (`./devvm --help`), and `modama-rdm/devvm` issues and pull requests 8, 16, 17, 21,
23, 28, 30, 38 through `werkstatt-read` (read 2026-12-18 11:50 UTC). Not read: the
issues of `uellue-bot/devvm`, which most records cite; the Claude Code sessions (`S`)
and Werkstatt's decision record, which the requirements quote.

## Before

- A devcontainer. `[record]` `design/requirements.md`, "Demand" (agent-written,
  c9f72ab, citing the README): "a devcontainer is not enough when the work needs
  Docker Compose orchestration (membership in the `docker` group is effectively root),
  privileged containers, kernel and system settings, system-wide installs, or a coding
  agent that is free to do all of that, while its mistakes must not hit the host".
- Running the project's services and Docker-based tests on the workstation itself.
  `[record]` commit e11fd57 (2026-10-27, owner with `Co-Authored-By: Claude Opus 5.5`):
  devvm was added "to run the deploy/ services and Docker-based tests isolated from
  the host". That it was done on the host before is `[derived]` from "isolated from
  the host"; nothing says so.
- A libvirt VM made by hand: a cloud image, cloud-init, `virt-install`, `virsh`, an
  SSH configuration. `[derived]` devvm calls these tools (`design/requirements.md`,
  N7); no record says anyone did this by hand first.
- A container made by hand with Podman or Docker, for the container backends.
  `[derived]` `create --backend podman|docker` in the help.
- A coding agent run on the workstation itself, with the person's credentials in
  reach. `[assumed]` The record names the agent "free to do all of that" in a VM, not
  what was done before.
- Other tools for the same job (Vagrant, Multipass, Lima and the like): nothing found.

## Push

- "to run the deploy/ services and Docker-based tests isolated from the host" `[record]`
  commit e11fd57, as above. A property, not a moment.
- "membership in the `docker` group is effectively root" `[record]` README opening,
  since e11fd57 (agent co-authored).
- The moment itself (what had just happened when the owner decided to build it):
  nothing found.

## Pull

- "More to be done with VM in VM where Claude can go ham!" `[answered]` commit 1b229a0
  (2026-11-02, the owner's own message, no agent trailer).
- "Allow managing multiple VMs, by default one per git branch" `[answered]` commit
  1b229a0.
- "share the checkout with the VM, like devcontainers" `[record]` commit c3df199
  (agent co-authored).
- "so that it can be used for other projects" `[record]` commit 8d96122 (agent
  co-authored).
- "A switch specified in `create` for werkstatt and devvm, and after that it works the
  same" `[record, quoting the owner]` `design/requirements.md`, F16, on containers as
  backends.

## Anxiety

- That a VM is short-lived: "a colleague read \"disposable\" and \"one per branch\" as
  short-lived" `[record]` `design/requirements.md`, F1, source "user, 2026-11-04".
  devvm: `devvm use`, and the documentation is not to suggest otherwise.
- Losing work in the VM at `reset`: `[record]` `design/requirements.md`, F7 (issue
  uellue-bot/devvm#6, not read). devvm: `reset` lists what is unpushed and asks.
- What the VM can reach on the workstation: `[record]` N1, N10 and "Known limitations"
  ("the VM protects the host system, not the shared files"). devvm: no credentials, no
  agent forwarding; shared folders served as the user; the limitation is stated.
- A first user's own notes `[record]` `modama-rdm/devvm#16` (issue text id
  `I_kwDOVhIhRM8AAAABc4JKEA`, by a user, not the owner): "I prefer to manage these
  myself" (libvirt pools); "I don't always need claude, but git identity is almost
  always useful"; and from `#23` (id `I_kwDOVhIhRM8AAAABd-BP7w`): "Context is
  sometimes confusing … do I need to re-create the branch to clean up the VM?"

## Habit

- Nothing found.

## For whom, and for whom not

- The table "Users and use scenarios" of `design/requirements.md` `[record]`
  (agent-reconstructed; its sources are the README and commits, twice "user,
  2026-11-04"): developer with a VM per branch; developer with a coding agent; test
  runner; tester of a fixed commit; developer with a long-lived VM; agent that pushes
  by itself; host owner; devvm developer.
- "an important point for a site is to set an upper limit for storage, CPU and RAM to
  not exhaust the host's resources" `[record, quoting the owner]`
  `design/requirements.md`, F10.
- A first user who knows libvirt and manages pools himself `[record]`
  `modama-rdm/devvm#16`.
- For whom not: nothing found, except what the code leaves out: hosts other than Linux
  x86_64 with KVM ("the current state, not a requirement", `design/requirements.md`,
  "Operating conditions").

## No longer needed

All `[derived]`, from the help and `design/requirements.md`; step 7 counts them
against the alternatives.

- Choosing a guest image, finding its URL and checking its checksum (N3).
- Writing cloud-init, a `virt-install` line and an SSH configuration; accepting a host
  key on first contact (N2).
- Making the checkout appear in the VM with the right owner (F2, F3, N10).
- Keeping a clean state to return to (F6, F7).
- Remembering which VM belongs to which branch (F1).
- Deciding which credentials the VM may have (N1): none, by default.
- "logging in to claude over and over again was annoying" `[record, quoting the
  owner]` `design/requirements.md`, F11: the reason for the opt-in token.
- "I don't want to start SSH agents left and right" `[record, quoting the owner]`
  `design/requirements.md`, F11: the reason `setup-dev` asks for a key's passphrase
  once.

## The person's answers

None yet (step 6).
