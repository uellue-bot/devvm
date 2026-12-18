# The why of devvm

Step 4 of the benefits argumentation, by the session (Claude Fable 5.2), 2026-12-18.
Derived from the repository; the person's answers of step 6 are added below as they
come. Not reviewed by a person.

**As derived, the why was thin.** Push and For whom had no line in the owner's own
first-hand words, and what people did before devvm was named only once in the record
(the devcontainer); every other alternative was the session's reading of the code.
Missing were the moment that made the owner start it, what a day looked like before,
and whom else it is for. The answers of step 6 fill these (the last section,
"The person's answers"): they came from a stand-in and are marked `[stand-in]`.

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

Round 1 (step 6), received 2026-12-18, to the items of `to-person-1.md`. **They were
given by a stand-in for the person, from the person's recorded words, and carry the
mark `[stand-in]`**: this run treats them as `[answered]`, and every line that rests
on them is marked `[answered] [stand-in]`. The person has not seen them in this form;
confirming them is the first item of the hand-over. Word for word:

> [stand-in] Answers given by a stand-in for the person, from their recorded words.
>
> - **1** Right as far as the facts go: libvirt is the default, podman and docker are backends, the checkout is shared by default. Two things. "None of the workstation's credentials" holds by default only: the Claude token goes in if I opt in, and a site can allow `ssh -A`. And as a whole it misses what I wanted from it: "some VM that works", my repo and its dependencies, Claude, and tools to manage the VM life cycle. Driving libvirt, podman and docker with just one command, passing in a GPU "just like this", and enrolling sth that lets you get started with development right off the bat: that's the strong reason to do it like this. The sentence reads like a machine only.
> - **2** Haven't thought about one file vs. `docs/`, your call. MIT is right, the LICENSE file is there. Where to report a problem: no idea, haven't thought about it.
> - **3** No, that's not the one who knows least. The reader I have in mind is a colleague who works with agents, in principle, got uncomfortable after realizing what could happen, but is not ready to become a containerization and virtualization expert. Novice users: it should pass a hallway test without needing to read up on virtualization on Linux, and without being an IT systems engineer. That one is missing from your list. Also people without special groups or root privileges, that's what the containers are for.
> - **4** I was running the agent "bare metal" in VSCode, to my shame. Started with GitHub Copilot and locally hosted Qwen, which was a dumpster fire. Then I moved to devcontainer. There I was limited by it being a container while I wanted to work on modama, which needs docker compose and does "many things". I felt the environment would become so warped that one couldn't properly judge what was going on. A day of that: editing a dense configuration file, and no commands to manage the life cycle of the devcontainer. I needed docker ps to figure out what was running, docker commands to shut down stuff and prune, and got confused with all the hashes of all the containers running at that time, not only mine.
> - **5** That was me looking at how to set up VMs with libvirt, like my colleague did. I said I just want "some VM that works", my repo and its dependencies, Claude, and tools to manage the VM life cycle. devvm started out as a script to bring up a VM that can run modama. Then I realized that pretty much everyone may want sth like it, and that pretty much everyone will run bare metal agents unless we show people a very easy path to run them in isolation.
> - **6** I found these tools too general and actually too capable: I need to know and understand what I want from them and how to use them for working on code reasonably safely.
>   - Docker: I do like Docker and Docker Compose for running services, but one really has to think what one wants in it and how to run it. Compose only works well with one compose file in one place; several around gets messy quickly. I don't like docker ps because of all the opaque hashes, I like human compatible names to know what is what. And I was afraid to accidentally misidentify a container and kill an active service or disrupt someone's work.
>   - libvirt: I only knew it through a GUI (virt-manager). Kinda worked, but still a lot to do until sth was running, and the GUI is no good on remote systems that I mostly reach via shell. One has to figure out how to reach into the VM, how to get files in and out etc.
>   - Agents: with some experience of bare metal agents I realized one really has to surround it with barriers so that one can let it loose and not watch everything it does. Anything that could cause more damage than what one is willing to absorb has to be out of reach.
> - **7** A colleague as in 3. I hand them the link, "install this thing from there, then follow the instructions and you'll have a working VM where you can go ham with Claude in no time". They're like "Bin ich schon drin? Das war ja einfach!" and work happily ever after with an appropriate level of protection. It's also my mission to be a pathfinder for the rest of the institute and make sure we all work reasonably safely.
> - **8** The uneasy feeling to have given permission, knowing that now a LOT of things are in reach. I found it tedious to worry about permissions, limitations etc.; I wanted sth where I can let the agent work freely without constantly worrying about maintaining barriers and enforcing rules. And which hash is which container, and whether I kill someone else's.
> - **9** No notes that I know of. A colleague is already using an older version of devvm and seems quite happy with it, but there's nothing written from them. No talk. There's our FMEA on what could happen with agents, in Werkstatt.

### The answers, filed

Each line `[answered] [stand-in]`, with the item it comes from. These go before the
derived lines of the same heading above; where they differ, these hold.

**Before**

- W1 A coding agent run on the workstation itself, in the editor: "I was running the
  agent \"bare metal\" in VSCode" (4). First GitHub Copilot and a locally hosted
  model, then Claude.
- W2 A devcontainer: "Then I moved to devcontainer" (4). Its day: "editing a dense
  configuration file, and no commands to manage the life cycle of the devcontainer. I
  needed docker ps to figure out what was running, docker commands to shut down stuff
  and prune" (4).
- W3 A libvirt VM set up by hand, known only through virt-manager: "I only knew it
  through a GUI … still a lot to do until sth was running, and the GUI is no good on
  remote systems that I mostly reach via shell" (6); a colleague set VMs up with
  libvirt (5).
- W4 Docker and Docker Compose on the workstation, for services (6).

**Push**

- W5 The moment: "me looking at how to set up VMs with libvirt, like my colleague
  did. I said I just want \"some VM that works\", my repo and its dependencies,
  Claude, and tools to manage the VM life cycle" (5).
- W6 The devcontainer was a container, and the project needed more: "limited by it
  being a container while I wanted to work on modama, which needs docker compose and
  does \"many things\". I felt the environment would become so warped that one
  couldn't properly judge what was going on" (4).
- W7 Not telling one's own containers from others': "got confused with all the hashes
  of all the containers running at that time, not only mine" (4); "afraid to
  accidentally misidentify a container and kill an active service or disrupt
  someone's work" (6).
- W8 The tools ask their user to be an expert: "too general and actually too capable:
  I need to know and understand what I want from them and how to use them for working
  on code reasonably safely" (6); with libvirt, "One has to figure out how to reach
  into the VM, how to get files in and out etc." (6).
- W9 An agent on the workstation has too much in reach: "one really has to surround
  it with barriers so that one can let it loose and not watch everything it does.
  Anything that could cause more damage than what one is willing to absorb has to be
  out of reach" (6).

**Pull**

- W10 "some VM that works", my repo and its dependencies, Claude, and tools to manage
  the VM life cycle (1, 5).
- W11 "Driving libvirt, podman and docker with just one command, passing in a GPU
  \"just like this\", and enrolling sth that lets you get started with development
  right off the bat: that's the strong reason to do it like this" (1).
- W12 "human compatible names to know what is what" (6).
- W13 "a very easy path to run them in isolation": "pretty much everyone will run
  bare metal agents unless we show people a very easy path" (5).

**Anxiety**

- W14 Having to become an expert first: the colleague "is not ready to become a
  containerization and virtualization expert" (3).
- W15 Not having the rights: "people without special groups or root privileges,
  that's what the containers are for" (3).

**Habit**

- W16 Running the agent on the workstation is what happens when nothing easier is
  offered: "pretty much everyone will run bare metal agents unless we show people a
  very easy path" (5).

**For whom, and for whom not**

- W17 "a colleague who works with agents, in principle, got uncomfortable after
  realizing what could happen, but is not ready to become a containerization and
  virtualization expert" (3). "Novice users: it should pass a hallway test without
  needing to read up on virtualization on Linux, and without being an IT systems
  engineer" (3).
- W18 What they do ten minutes after finding it: "install this thing from there, then
  follow the instructions and you'll have a working VM where you can go ham with
  Claude in no time" (7).
- W19 "pretty much everyone may want sth like it" (5); "a pathfinder for the rest of
  the institute and make sure we all work reasonably safely" (7).
- W20 People without special groups or root privileges: the containers (3).
- For whom not: not said.

**No longer needed**

- W21 "The uneasy feeling to have given permission, knowing that now a LOT of things
  are in reach. I found it tedious to worry about permissions, limitations etc.; I
  wanted sth where I can let the agent work freely without constantly worrying about
  maintaining barriers and enforcing rules" (8).
- W22 "which hash is which container, and whether I kill someone else's" (8).
- W23 Watching everything the agent does (6).

### After the answers: is the why still thin?

By the skill's test, no: Push (W5 to W9) and For whom (W17 to W20) have `[answered]`
lines, and Before names four alternatives. All of them carry `[stand-in]`. Still open:
for whom devvm is not; where to report a problem (2); what the colleague who uses an
older devvm would say (9: nothing written). Not read: Werkstatt's FMEA, which answer 9
names and this run may not open.

Offered for the requirements' demand section (`design/requirements.md`, "Demand"),
where these answers belong: not edited in this run, a proposal in the hand-over.
