# The why of devvm

Step 3 of the benefits argumentation, by the session (Claude Fable 5.2), 2026-12-18. Not
reviewed by a person.

**Is the why thin? No.** First-hand words say what was done before (an agent "bare metal"
in VS Code, then a devcontainer; libvirt through virt-manager), what was wrong with it, and
whom devvm is for (a colleague who works with agents and is "not ready to become a
containerization and virtualization expert"). They are the owner's notes of 2026-12-18
(`owner-notes.md`, written down word for word before this run). So the short interview of
step 6 is not needed; what the notes and the records leave open is listed at the end.

Read for this file: `owner-notes.md`; `design/requirements.md` (Demand; Users and use
scenarios; reconstructed by an agent on 2026-11-04, commit c9f72ab with an agent's trailer:
a record, not the owner's words, except where it quotes them); the messages of all 121
commits of `upstream/main` (111 carry an agent's trailer; the ten without one are one-line
subjects and give no reason); of modama-rdm/devvm the issues 8, 16, 17, 21, 23 and the
pull requests 28, 30, 38, each with `werkstatt-read` on 2026-12-18 (ids below). No
stakeholder record exists (`design/stakeholders.md` is absent). No support tickets, surveys
or funder's call are known to the session; the owner could not be asked which exist.

Markers: `[answered]` the owner's first-hand words, quoted; `[relayed]` their words quoted
by a text an agent or someone else wrote; `[record]` any other text, with source and
writer; `[derived]` the session's reading of code or history; `[assumed]` the session's
guess. "Notes" is `owner-notes.md`; its questions are named by their first words.

## Before

- W1 `[answered]` An agent directly on the workstation: "I was running it "bare metal" in
  VSCode, to my shame. Also started with GitHub Copilot and locally hosted Qwen" (Notes,
  "How did you let an agent work").
- W2 `[answered]` A devcontainer: "I then moved to devcontainer." (same answer)
- W3 `[answered]` Docker and Docker Compose by hand: "I do like Docker and in particular
  Docker Compose for running services. However, there one really has to think what one
  wants in it, how to run it." (Notes, "Too general and too capable")
- W4 `[answered]` libvirt through its graphical manager: "I remember doing some work with
  libvirt before, but only through a GUI tool"; "it was virt-manager indeed" (same answer).
- W5 `[answered]` libvirt by hand, as a colleague did: "me looking at how to set up VMs
  with libvirt, like my colleague did" (Notes, "Was there a moment").
- W6 `[answered]` Doing nothing about it, which the owner expects of most people: "pretty
  much everyone will run bare metal agents unless we show people a very easy path to run
  them in isolation without needing to be an IT systems engineer" (same answer).

## Push

- W7 `[answered]` The tools ask for knowledge first: "I found these tools to general and
  actually too capable. That means I need to know and understand what I want from them,
  how to use them for the purpose of working on code reasonably safely" (Notes, first
  paragraph).
- W8 `[answered]` A container was too small for the project: "There I was limited by it
  being a container while I wanted to work on modama, which needs docker compose and does
  "many things". I felt that the environment would be come so warped that one couldn't
  properly judge what was going on." (Notes, "How did you let an agent work")
- W9 `[answered]` The devcontainer's file and its missing commands: "With devcontainers I
  didn't like that one had to edit a dense configuration file, and that it didn't have all
  the necessary commands to manage the life cycle of a devcontainer. I needed docker ps to
  figure out what was running, docker commands to shut down stuff and prune, and got
  confused with all the hashes of all the containers running at that time, not only mine."
  (same answer)
- W10 `[answered]` Other people's containers in reach: "I was afraid to accidentally
  misidentify a container and kill an active service or disrupt someone's work." (same
  answer)
- W11 `[answered]` Names: "I don't like docker ps because all of the opaque hashes. I like
  human compatible names to know what is what!" (Notes, "Too general and too capable")
- W12 `[answered]` libvirt leaves the way in and the files to the user: "It kinda worked,
  but was still a lot to do until sth was running. That GUI was not a good option on remote
  systems that I mostly reach via shell. With libvirt one has to figure out how to reach
  into the VM, how to get files in and out etc." (same answer)
- W13 `[answered]` An agent without barriers has to be watched: "With some experience of
  bare metal agents, I realized that one really has to surround it with barriers so that
  one can let it loose and not watch everything it does. That means having anything out of
  reach that could cause more damage than what one is willing to absorbe." (Notes, "How
  did you let an agent work")
- W14 `[answered]` The moment with a colleague's environment: "the uneasy feeling to have
  given permission, but knowing that now a LOT of things are in reach. Also, I saw Qwen
  using my colleague's Conda environment when I told it to look for the right conda
  environment to use." (Notes, "What did the worrying about barriers look like")
- W15 `[answered]` Instructions are no barrier: "knowing that mere instructions are a weak
  safeguard, and maintaining barriers just needs a proper protection domain enforced by
  battle-hardened code and not sth vibe coded in the last week." (same answer)
- W16 `[answered]` "I found it tedious to worry about permissions, limitations etc."
  (Notes, first paragraph)

## Pull

- W17 `[answered]` What was wanted at the start: "I said I just want "some VM that works",
  my repo and its dependencies, Claude, and tools to manage the VM life cycle.
  Specifically, devvm started out as a script to bring up a VM that can run modama."
  (Notes, "Was there a moment")
- W18 `[answered]` "I wanted sth that is a dedicated tool for getting the isolated
  environment up to work on some repo, have Claude, and the least amount of fuss -- it
  should "just work"." (Notes, "Too general and too capable")
- W19 `[answered]` "I wanted to create sth where I could let you work freely without having
  to constantly worry about maintaining barriers and enforcing rules." (Notes, first
  paragraph; "you" is the agent)
- W20 `[answered]` What the owner names as the strong reason for devvm: "being able to
  drive libvirt, podman and docker with just one command, passing in a GPU "just like
  this", and enrolling sth that let's you get started with development right off the bat."
  (Notes, second paragraph)
- W21 `[answered]` The promise to others: "install this thing from there, then follow the
  instructions and you'll have a working VM where you can go ham with Claude in no time".
  (Notes, "Was there a moment")
- W22 `[record]` "to run the deploy/ services and Docker-based tests isolated from the
  host" (commit e11fd57, 2026-10-27, the first; the owner's commit with an agent's trailer).
- W23 `[record]` "a devcontainer is not enough when the work needs Docker Compose
  orchestration (membership in the `docker` group is effectively root), privileged
  containers, kernel and system settings, system-wide installs, or a coding agent that is
  free to do all of that, while its mistakes must not hit the host" (`design/requirements.md`,
  Demand; reconstructed by an agent from the README of the time).

## Anxiety

- W24 `[answered]` Having to become an expert first: the reader is "not ready to become a
  containerization and virtualization expert" (Notes, "Who reads the README"); the tool is
  "targeted at novice users, i.e. passing hallway test without needing to read up on
  virtualization on Linux" (Notes, "Too general and too capable").
- W25 `[answered]` Whether containers without root rights work at all: "I'm not sure how
  far that actually works, but "rootless container" sounds right as a tagline!" (Notes,
  "When a VM, when a container"). The notes add the session's check of that day: Podman
  runs as the user without root; Docker needs the group `docker`.
- W26 `[record]` A reader took "disposable" for short-lived: "A colleague read
  "disposable" and "one per branch or worktree" as short-lived VMs." (commit d2c34a5, an
  agent's trailer; `design/requirements.md` F1 marks it "[user, 2026-11-04]")
- W27 `[record]` A first user's notes (modama-rdm/devvm issue 16, text
  I_kwDOVhIhRM8AAAABc4JKEA, by the account sk1p, 2026-11-05, not edited): "I liked the
  guidance after `./install.sh` - next step is clear. `devvm setup` should have the same!";
  "I don't understand the claudism in the "linked worktree" paragraph in the readme";
  "`devvm setup-dev` should maybe separate out some things; I don't always need claude, but
  git identity is almost always useful."
- W28 `[record]` The same user on which machine a command means (issue 23, text
  I_kwDOVhIhRM8AAAABd-BP7w, 2026-11-10): "`devvm ls` in a repository lists another
  worktree's (branches) VM, but if I then try to `devvm destroy`, it complains."
- W29 `[derived]` What devvm does about W24: its commands check what is missing and name the
  next command (commits 2649ab5 "Hints for a first user who follows only the output",
  08a64cd, 0e260b3, 40f197a; to be confirmed by the inventory).

## Habit

- W30 `[answered]` The agent in the editor on the workstation is what one already has: "I
  was running it "bare metal" in VSCode, to my shame." (W1)
- W31 `[answered]` A liking for the existing tool where it fits: "I do like Docker and in
  particular Docker Compose for running services." (W3)
- W32 `[derived]` Nothing found on record about why colleagues keep their present way,
  beyond W6 (the owner's expectation, not their words).

## For whom, and for whom not

- W33 `[answered]` "A colleague who works with agents, in principle, got uncomfortable
  after realizing what could happen (see our FMEA...), but also not ready to become a
  containerization and virtualization expert. I hand them the link to devvm and werkstatt,
  they're like "Bin ich schon drin? Das war ja einfach!" and they work happily ever after
  with an appropriate level of protection." (Notes, "Who reads the README"; the German
  quote: "Am I in already? That was easy!")
- W34 `[answered]` "Since it is also my mission to be a pathfinder for the rest of the
  institute and make sure we all work reasonably safely" (Notes, "Was there a moment").
- W35 `[answered]` "targeted at novice users" (W24).
- W36 `[answered]` A user exists: "[A colleague], btw, is already using an older version of
  devvm and seems quite happy with it!" (Notes, "Who reads the README")
- W37 `[record]` The scenarios of `design/requirements.md` ("Users and use scenarios",
  reconstructed by an agent): a developer with a VM per worktree; a developer with a coding
  agent; a test runner; a tester of a fixed commit; a developer with a long-lived VM; an
  agent that pushes by itself; a host owner; a devvm developer.
- W38 Not for whom: nothing found in first-hand words. `[derived]` from the code's
  prerequisites: a host that is not Linux with KVM, Podman or Docker (to be confirmed by
  the inventory).

## The variants

- W39 `[answered]` A virtual machine: "VM: If I need a different kernel for testing, need
  full root with all capabilities (--privileged essentially), sth that best mimicks the
  bare metal layer of a machine as a test environment." (Notes, "When a VM, when a
  container")
- W40 `[answered]` A container: "Container if I want to go easy on RAM, and to use the host
  GPU without binding it exclusively to my VM but keep sharing it with users. Also, to make
  agent isolation available to people without special groups or root privileges." (same
  answer; see W25 for how far that holds)
- W41 `[answered]` One command over the three: W20.
- W42 `[answered]` An agent with an account of its own (the agent machine): "once I worked
  with Claude more I found the chat interface not very suitable to work on code, and I also
  found it socially inappropriate to have an agent act under my name and identity. Hence
  the idea to give you your own account." (Notes, first paragraph; the passage speaks of
  the owner's set-up for agent machines, Werkstatt, of which devvm's agent machines are the
  part in devvm)
- W43 `[record]` Sharing the checkout or not: "share the checkout with the VM, like
  devcontainers" (commit c3df199); a VM that shares nothing and gets commits by push for a
  "Tester of a fixed commit" (`design/requirements.md`, scenarios). No first-hand words on
  when the owner takes which.
- W44 `[record]` Guests of Debian, Ubuntu and Rocky: "devvm runs on, and makes VMs of,
  Debian 13, Ubuntu 22.04, 24.04 and 26.04, and Rocky 9 and 10, not only Debian 13"
  (modama-rdm/devvm pull request 28, text PR_kwDOVhIhRM8AAAABWy13Mg, an agent's draft). No
  reason on record for whom.
- W45 `[record]` A VM from a Git remote, without a checkout on the workstation: for an
  "Agent that pushes by itself" (`design/requirements.md`, scenarios; commit ea69005).

## No longer needed

- W46 `[answered]` Watching the agent: "let it loose and not watch everything it does" (W13).
- W47 `[answered]` Worrying about permissions and keeping up barriers: W16, W19.
- W48 `[answered]` Working out how to get into the machine and how to get files in and out
  (W12); finding one's own among hashes (W9, W11); a dense configuration file (W9).
- W49 `[answered]` Reading up on virtualisation (W24).
- W50 `[derived]` What exactly a user no longer has to know, decide and do is counted in
  step 7 (`spares.md`).

## What is still open (for the owner; on top of the hand-over)

- Q1 The notes speak of devvm and of Werkstatt together ("I hand them the link to devvm
  and werkstatt"). The README is devvm's: how much of the agent's own account (W42) belongs
  in it, beyond what devvm's agent machines do themselves?
- Q2 Sharing the checkout or not (W43), and a VM from a remote (W45): when do you take
  which? Only records answer this.
- Q3 Which guest when (W44): is there a reader who needs Ubuntu or Rocky guests, or is it
  for the hosts of the institute?
- Q4 "rootless container" (W25): the check in the notes covers Podman. Is "without special
  groups or root privileges" to be said for Podman only? (The session reads it so.)
- Q5 For whom is devvm not? Nothing first-hand.
- Q6 May the colleague who already uses devvm (W36) and the first user's notes (W27) be
  mentioned in a public text? The session leaves both out.
- Q7 Which other sources exist: support tickets, the FMEA you mention, a funder's call?
