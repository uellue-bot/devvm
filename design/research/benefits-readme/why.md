# The why (step 3): devvm

By the session (Fable 5.2), 2026-12-18; derived first, the owner's answers added after the round of step 6 (see "The owner's answers" at the end).

**The why is thin.** First-hand words exist for two details (the repeated login to Claude Code; "VM in VM where Claude can go ham"), not for what was done before devvm, what was wrong with it, or whom devvm is for. Those three stand only in texts an agent wrote: the README's opening and the "Demand" section of `design/requirements.md`, which says of itself that it was reconstructed.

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

(Filled in after the round of step 6.)
