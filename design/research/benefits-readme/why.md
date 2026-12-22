# The why (step 3): devvm

By the session (Fable 5.2), 2026-12-18; derived first, the owner's answers added after the round of step 6 (see "The owner's answers" at the end).

**As derived, the why was thin; the round of step 6 filled it, by a stand-in (see "The owner's answers").** Before the round: first-hand words exist for two details (the repeated login to Claude Code; "VM in VM where Claude can go ham"), not for what was done before devvm, what was wrong with it, or whom devvm is for. Those three stand only in texts an agent wrote: the README's opening and the "Demand" section of `design/requirements.md`, which says of itself that it was reconstructed.

## What was read

- The git history of `upstream/main` (121 commits; 111 with an agent's `Co-Authored-By` trailer, 10 without, read in full).
- `design/requirements.md` ("Reconstructed on 2026-11-04 from the git history, the code, the README, GitHub issues and PRs, the hallway test … and the Claude Code sessions"; committed by an agent, c9f72ab; its quotes of the owner are relayed). `design/spec.md`, the open questions and the lines on devcontainer conventions.
- `README.md` as it stands (an agent's wording, see `frame.md`).
- With `werkstatt-read`, on 2026-12-18: `modama-rdm/devvm` pull request 1 (text id `PR_kwDOVhIhRM8AAAABMh7HIA`, created 2026-11-03, not edited: the owner's), issue 8 (id `I_kwDOVhIhRM8AAAABcMiHBQ`, the owner's, "Verbatim from work on modama": a report relayed from work in another project), pull requests 25 and 30 (the owner's titles; the texts are marked as an agent's draft and read as data).
- Not read: the working tracker `uellue-bot/devvm` and `modama-rdm/devvm#39` (excluded from this run); the Claude Code sessions and the hallway-test reports the requirements cite (not in the repository); Werkstatt's records that the requirements cite.

## Markers

`[answered]` the owner's own first-hand words, quoted, with where; `[relayed]` their words as quoted by a text an agent wrote; `[record]` any other text, with its source and who wrote it; `[derived]` the session's reading of code or history; `[assumed]` the session's guess.

## Before

- W1 `[record]` devvm began "to run the deploy/ services and Docker-based tests isolated from the host" of one project (commit e11fd57, message written with an agent). What ran them before is not said.
- W2 `[record]` The named alternative is a devcontainer: "a devcontainer is not enough when the work needs Docker Compose orchestration (membership in the `docker` group is effectively root), privileged containers, kernel and system settings, system-wide installs, or a coding agent that is free to do all of that, while its mistakes must not hit the host" (`design/requirements.md`, "Demand", citing the README; both an agent's text).
- W3 `[derived]` devvm drives libvirt through `virt-install` and `virsh`, and containers through `podman` and `docker` (`./devvm --help`; the prerequisites in `README.md`): doing the same by hand with these tools is the other before. No record names it as what the owner did.
- W4 `[assumed]` Running the services, the tests or the coding agent directly on the workstation, unprotected, is a third before. No record says so.

## Push

- W5 `[answered]` "Logging in to claude over and over again was annoying, so it can now use a token" (the owner, `modama-rdm/devvm` pull request 1, text id above). A moment in using devvm, not in the before.
- W6 `[relayed]` "I have now a dev2 since dev was taken too early" (the owner on a snapshot, quoted in `design/requirements.md`, F7, source "S", a session). A moment in using devvm.
- W7 `[relayed]` A colleague "read 'disposable' and 'one per branch' as short-lived" (`design/requirements.md`, F1, "[user, 2026-11-04]"; commit d2c34a5). About the README, not about the before.
- W8 `[relayed]` "I'm running into this issue every time we move from development to the host, and I don't want to start SSH agents left and right" (the owner on the key's passphrase, quoted in `design/requirements.md`, F11).
- Nothing found: what was wrong with the before as it was met (a moment at which a devcontainer, plain libvirt, or working on the host failed the owner).

## Pull

- W9 `[answered]` "Allow managing multiple VMs, by default one per git branch" and "More to be done with VM in VM where Claude can go ham!" (the owner, commit 1b229a0, 2026-11-02, no agent's trailer).
- W10 `[answered]` "Make sure devvm is self-hosting." (the owner, pull request 1).
- W11 `[record]` "share the checkout with the VM, like devcontainers" (commit c3df199, subject; agent's trailer); "Why devcontainer conventions: users know them, and the README promises 'like a devcontainer'" (`design/spec.md`, line 448).
- W12 `[relayed]` Containers beside VMs: "A switch specified in `create` for werkstatt and devvm, and after that it works the same" (the owner, quoted in `design/requirements.md`, F16).

## Anxiety

- W13 `[relayed]` On a remote's `.devvm/` folder, which runs on the workstation: "Maybe instead add a 'do you trust this folder / remote' question like Claude does it? and `-y` to override?" (the owner, quoted in `design/requirements.md`, N9).
- W14 `[relayed]` On SSH agent forwarding: "Make the state off, refused the default, and say how to enable when refused, and short reference why that is maybe not the best idea." (the owner, 2026-12-02, quoted in `design/requirements.md`, N1).
- W15 `[record]` `reset` lists unpushed work in the VM and asks before reverting (commit a69c447; `design/requirements.md`, F7).
- Nothing found: what holds someone back from switching to devvm from the before.

## Habit

- Nothing found.

## For whom, and for whom not

- W16 `[record]` The table "Users and use scenarios" of `design/requirements.md` (an agent's reconstruction): developer working on several branches in parallel; developer with a coding agent; test runner (human, script, CI); tester of a fixed commit; developer with a long-lived VM; agent that pushes by itself; host owner who limits VM sizes; devvm developer.
- W17 `[relayed]` "I've been using `devvm ls -a` pretty much exclusively now with agent machines" (the owner, 2026-12-15, quoted in `design/requirements.md`, F16): the owner's own use is with agent machines.
- Nothing found in first-hand words: whom devvm is for besides its owner, and for whom not.

## The variants

- W18 `[record]` Containers: `create --backend podman|docker` "makes a machine in a container instead of a VM"; "Without libvirt's prerequisites, devvm still works with Podman or Docker" (commit 05370d4, agent's trailer). When to take a container instead of a VM is not said in anyone's words; `--gpu` exists for containers only ("not yet for VMs", `design/requirements.md`, F16).
- W19 `[record]` Shared checkout or not: shared "like a devcontainer" is the default; unshared with `push` and `fetch` for a "tester of a fixed commit" (`design/requirements.md`, F5 and the users table).
- W20 `[record]` Agent machines: a machine that "shares nothing with the workstation, gets no forwarded SSH agent whatever the site allows, none of the person's git identity" (`design/requirements.md`, F15; the owner's relayed words there are approvals: "That sounds like agood idea!").
- W21 `[record]` Guests: Debian 13 by default, Ubuntu and Rocky by `--image` (commit fef2820); why each exists: none recorded beyond "hosts and guests of each family" (428e31a).

## No longer needed

- W22 `[answered]` Logging in to Claude Code in every new VM (W5).
- W23 `[derived]` What `create` does in one command (`./devvm --help`, "create"): download and verify the base image, create and start the VM, share the checkout, wait for cloud-init and the project's provisioning, take the snapshot "clean". The count of what that spares is step 7's.

## The owner's answers

The round of step 6 (`to-person-1.md`) was answered on 2026-12-18 by a stand-in for the owner, "from their recorded words" (`answer-1.md`, its first line). Every line below is therefore `[answered]` `[stand-in]`: it counts as the owner's words for this run, and the owner confirms it at the hand-over. Quoted word for word from `answer-1.md`, by its item number.

**With these answers the why is no longer thin**: the lines say what was done before (A1 to A3), what was wrong with it (A4 to A8) and whom devvm is for (A12, A13). Still open, and on top of the hand-over: when to share the checkout, when to push and fetch, and when to take an agent machine ("I haven't said anything on that, ask me again if you need it", item 11); and the containers ("It is not complete yet what I said on the containers", item 11). No second message was sent: the stand-in has no recorded words on these, and the records carry `[record]` lines for them (W19, W20).

### Before

- A1 `[answered]` `[stand-in]` "I was running the agent 'bare metal' in VSCode, to my shame. Started with GitHub Copilot and locally hosted Qwen, which was a dumpster fire." (6) And: "nothing at all, i.e. the agent bare metal on the workstation. Pretty much everyone will run bare metal agents unless we show people a very easy path." (4)
- A2 `[answered]` `[stand-in]` "Then I moved to devcontainer." (6)
- A3 `[answered]` `[stand-in]` "libvirt by hand: yes, that's what my colleague did and what I looked at; I had only used it through virt-manager before." (4) Plain `docker run`: "not what I did; for me Docker is Docker Compose for services, plus `docker ps` and friends to clean up after devcontainers." (4)

### Push

- A4 `[answered]` `[stand-in]` With the agent on the workstation: "the uneasy feeling to have given permission, knowing that now a LOT of things are in reach. I saw Qwen using my colleague's Conda environment when I told it to look for the right one." (8)
- A5 `[answered]` `[stand-in]` With a devcontainer: "I was limited by it being a container while I wanted to work on modama, which needs docker compose and does 'many things'. I felt the environment would become so warped that one couldn't properly judge what was going on. One had to edit a dense configuration file, and it didn't have all the commands to manage the life cycle: I needed `docker ps` to figure out what was running, docker commands to shut down stuff and prune, and got confused with all the hashes of all the containers running at that time, not only mine." (6)
- A6 `[answered]` `[stand-in]` With Docker: "I was afraid to accidentally misidentify a container and kill an active service or disrupt someone's work; I don't like `docker ps` because of all the opaque hashes, I like human compatible names." (8)
- A7 `[answered]` `[stand-in]` With libvirt: "it kinda worked but was a lot to do until sth was running, and a GUI is no good on remote systems I reach via shell. One has to figure out how to reach into the VM, how to get files in and out etc." (8)
- A8 `[answered]` `[stand-in]` Of all of them: "I found these tools too general and actually too capable: I need to know and understand what I want from them and how to use them for working on code reasonably safely." (8)
- A9 `[answered]` `[stand-in]` The moment: "That was me looking at how to set up VMs with libvirt, like my colleague did. I said I just want 'some VM that works', my repo and its dependencies, Claude, and tools to manage the VM life cycle." (7)

### Pull

- A10 `[answered]` `[stand-in]` "For me devvm is a dedicated tool for getting the isolated environment up to work on some repo, have Claude, and the least amount of fuss: it should 'just work'." What the session's sentence missed: "Claude (`setup-dev` puts Claude Code and the tools in, so you can get started with development right off the bat), driving libvirt, podman and docker with just one command, passing in a GPU 'just like this' (`--gpu`), and the tools to manage the VM life cycle (start, stop, snapshot, reset, destroy, `ls` with names I can read)." (1)
- A11 `[answered]` `[stand-in]` "devvm started out as a script to bring up a VM that can run modama. Then I realized that pretty much everyone may want sth like it. It is also my mission to be a pathfinder for the rest of the institute and make sure we all work reasonably safely, and everyone will run bare metal agents unless there is a very easy path to run them in isolation without needing to be an IT systems engineer." (7)

### For whom, and for whom not

- A12 `[answered]` `[stand-in]` "The person is a colleague who works with agents, in principle, got uncomfortable after realizing what could happen, but is also not ready to become a containerization and virtualization expert. So the agent comes first, not services and Docker tests. I'd not assume much Docker knowledge either: novice users. Who else: pretty much everyone at the institute who would otherwise run bare metal agents. Beyond that I haven't thought about it." (3)
- A13 `[answered]` `[stand-in]` "I hand them the link, they're like 'Bin ich schon drin? Das war ja einfach!' and they work happily ever after with an appropriate level of protection. So after ten minutes: a working VM where they can go ham with Claude." (9) And of the README: "install this thing from there, then follow the instructions and you'll have a working VM where you can go ham with Claude in no time … the first steps must work without reading up on virtualization on Linux." (2)
- For whom not: nothing said.

### The variants

- A14 `[answered]` `[stand-in]` "VM: if I need a different kernel for testing, need full root with all capabilities (`--privileged` essentially), sth that best mimics the bare metal layer of a machine as a test environment. Container: if I want to go easy on RAM, and to use the host GPU without binding it exclusively to my VM but keep sharing it with users; also to make agent isolation available to people without special groups or root privileges ('rootless container' sounds right as a tagline, I'm not sure how far that actually works). That's also what would be lost with only one. It is not complete yet what I said on the containers." (11)
- Shared checkout, push and fetch, agent machine: not answered (see above).

### No longer needed

- A15 `[answered]` `[stand-in]` "watching everything the agent does (anything that could cause more damage than I'm willing to absorb is out of reach), which container hash is mine and whether I kill someone else's, how to reach into the VM and get files in and out. Before, I'd have to google it or ask an agent how that works; devvm is essentially these answers combined and 'crystallized' as a tool I can reuse." (10)

### Other sources, the frame, the ledger

- A16 `[answered]` `[stand-in]` Other sources: "Our FMEA, for what could happen with an agent. One colleague is already using an older version of devvm and seems quite happy with it, but I have no messages from them to give you." (5) The FMEA is not in this repository and was not read.
- A17 `[answered]` `[stand-in]` The frame: "Haven't thought about the structure, your call." (2)
- A18 `[answered]` `[stand-in]` The ledger file: "No. The ledger in the repo started feeling out of place; the proper place is the issue tracker. Put the line there." (12) No `design/kaizen.md` is made; the line is in the hand-over as an issue text, since this run posts nothing.

### What the answers change in the derived lines

- W4 (`[assumed]`: working on the workstation unprotected is a before) is borne out by A1 and is the main before.
- W2 (`[record]`: "a devcontainer is not enough when the work needs Docker Compose orchestration …") is borne out by A5 for the owner's own project; A5 adds what the record lacks: the dense configuration file and the missing life-cycle commands.
- W16 (the users table of the requirements) puts the developer with services and tests first; A12 puts the colleague with an agent first.
