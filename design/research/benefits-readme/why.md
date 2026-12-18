# The why (step 3)

By the session (Fable 5.2), 2026-12-18. Derived from the repository and its upstream tracker; the
person was not asked (they could not be reached in this run), so no line is an answer of this run.

**The why is thin.** First-hand words of the owner say what annoyed them in two details (logging in
to Claude again in every new VM; a snapshot taken too early) and what they hoped for in one ("VM in
VM where Claude can go ham"). No first-hand words say what they did before devvm, what was wrong
with that on the day it had to change, or whom devvm is for beyond themselves. What the records say
about these (the requirements' demand section, the README's opening) was written by agents and
reconstructed from what was built.

## Markers and how they were applied

`[answered]` the owner's own first-hand words, quoted, with where; `[relayed]` their words as quoted
by a text an agent or someone else wrote; `[record]` any other text, with its source and who wrote
it; `[derived]` the session's reading of code or history, with the source; `[assumed]` the session's
guess.

How authorship was read: a commit by the owner with no `Co-Authored-By` trailer is theirs. Of the
texts on the tracker, `werkstatt-read` marks a pull request body as "an agent's draft" where it is
one, and the owner's other texts as the owner's; where such a text says itself that it is pasted
("Verbatim from work on modama", modama-rdm/devvm#8, written in an agent's report form) it is filed
as `[record]`. `design/requirements.md` was "Reconstructed on 2026-11-04 from the git history, the
code, the README, GitHub issues and PRs ... and the Claude Code sessions" by an agent (commit
c9f72ab, trailer Claude Opus 5.5) and kept current by agents: its own sentences are `[record]`, the
owner's words it quotes are `[relayed]`. Its sources `S` (sessions) and "Werkstatt's record" cannot
be read from this repository; the quotes were not checked against them.

## Before

- `[record]` A devcontainer: "a devcontainer is not enough when the work needs Docker Compose
  orchestration (membership in the `docker` group is effectively root), privileged containers,
  kernel and system settings, system-wide installs, or a coding agent that is free to do all of
  that, while its mistakes must not hit the host" (`design/requirements.md`, Demand; source given
  there: the README; written by an agent).
- `[record]` Running it on the workstation: "Membership in the host's `docker` group is
  effectively root, and `smbdrop` runs privileged, so the test deployment is better run inside a VM
  than on a workstation." (the first README, commit e11fd57, 2026-10-27, owner with Claude Opus 5.5)
- `[derived]` A virtual machine made by hand with libvirt's own tools: devvm wraps `virt-install`,
  `qemu-img`, `virsh` and cloud-init (`devvm`, `cloud-init/`); the requirements ask for "one devvm
  message instead of raw libvirt errors" and "devvm's own words instead of virsh's output" (N5,
  agent-written). Nothing on record says the owner made VMs by hand before.
- `[record]` For copying files without a shared folder: "there is no other quick way, and plain
  `scp` fails on the host key" (requirements F14, agent-written, citing uellue-bot/devvm#5, not
  read in this run).
- Other tools of the field (Vagrant, Multipass, Lima, Incus): nothing found; no record names one.

## Push

- `[answered]` "Logging in to claude over and over again was annoying, so it can now use a token"
  (modama-rdm/devvm pull request 1, the owner's text, id PR_kwDOVhIhRM8AAAABMh7HIA, created
  2026-11-03, not edited). A moment inside devvm's own use, not of the time before it.
- `[relayed]` "I have now a dev2 since dev was taken too early" (requirements F7, source `S`): why
  a snapshot can be updated.
- `[relayed]` "I'm running into this issue every time we move from development to the host, and I
  don't want to start SSH agents left and right" (requirements F11; the owner, 2026-12-15): a key
  that needs a passphrase.
- `[record]` The first use of another person (modama-rdm/devvm#16, by the account sk1p,
  2026-11-05; id I_kwDOVhIhRM8AAAABc4JKEA): the pool folder they manage themselves was accepted
  and then not writable; `create` hung while a second `devvm ssh` ran; "I don't always need claude,
  but git identity is almost always useful"; and of the README: "I don't understand the claudism in
  the 'linked worktree' paragraph".
- `[record]` Same person: after `devvm start`, "network 'default' is not active" (#17); `devvm
  ls` listed another worktree's VM and `destroy` then complained: "do I need to re-create the branch
  to clean up the VM?" (#23).
- What had just happened when the owner decided to build it: nothing found.

## Pull

- `[answered]` "Allow managing multiple VMs, by default one per git branch" and "More to be done
  with VM in VM where Claude can go ham!" (commit 1b229a0, 2026-11-02, the owner, no trailer).
- `[answered]` "Make sure devvm is self-hosting." (modama-rdm/devvm pull request 1, as above)
- `[record]` "to run the deploy/ services and Docker-based tests isolated from the host" (commit
  e11fd57, the first; owner with Claude Opus 5.5).
- `[record]` "without giving them (or a coding agent) access to the host" (first README, e11fd57).
- `[record]` "share the checkout with the VM, like devcontainers" (commit c3df199, with Claude
  Opus 5.5); "Why devcontainer conventions: users know them" (`design/spec.md:448`, agent-written).
- `[relayed]` "A switch specified in `create` for werkstatt and devvm, and after that it works the
  same" (requirements F16): containers as a second kind of machine.

## Anxiety

- `[relayed]` "an important point for a site is to set an upper limit for storage, CPU and RAM to
  not exhaust the host's resources" (requirements F10, source `S`). What devvm does: the site's
  limits cannot be raised by a project (inventory, settings).
- `[relayed]` On running a remote's definition: "Maybe instead add a 'do you trust this folder /
  remote' question like Claude does it?" and "Warn, say what is what, but no refusal."
  (requirements N9; the owner, 2026-12-02 and 03).
- `[relayed]` On forwarding the SSH agent: "Make the state off, refused the default, and say how to
  enable when refused, and short reference why that is maybe not the best idea." (requirements N1)
- `[relayed]` On root in a VM writing into a shared folder: "Yes let's fix that here"; "as a
  fallback we just warn about the setuid issue"; "I'd state it openly." (requirements N10)
- `[record]` A colleague "read 'disposable' and 'one per branch' as short-lived" (commit d2c34a5,
  with Claude Opus 5.5; requirements F1): the fear that a machine is thrown away with its branch.
- What holds a newcomer back from trying it: nothing found in anyone's words.

## Habit

- `[record]` Devcontainer conventions are what users know (`design/spec.md:448`); the shared
  checkout at `/workspaces/<folder>` and the mounts syntax follow them.
- `[relayed]` "follow docker here, as far as practical / applicable" (requirements F14, the owner,
  2026-12-02): `cp` follows `docker cp`.
- `[record]` A user who manages libvirt pools himself and uses `ControlMaster auto` for ssh
  (modama-rdm/devvm#16).
- What keeps people on the workstation or in a container: nothing found.

## For whom, and for whom not

- `[derived]` The owner themselves: every first-hand line is about their own use (a VM per branch,
  Claude Code in it, devvm developed in a devvm VM).
- `[record]` The requirements' table of users (agent-written, each row with a commit or issue): a
  developer on several branches; a developer with a coding agent; a test runner; a tester of a fixed
  commit; a developer with a long-lived VM; an agent that pushes by itself; a host owner; a devvm
  developer.
- `[record]` One other person used it for the first time on 2026-11-05 and filed four issues
  (#16, #17, #21, #23).
- `[relayed]` Agent machines serve Werkstatt, the owner's other project ("I've been using `devvm ls
  -a` pretty much exclusively now with agent machines", requirements F16; modama-rdm/devvm pull
  request 25's title, the owner's: "devvm for Werkstatt v0.0.1: ...").
- For whom not: `[derived]` hosts other than Linux x86_64 with KVM or a container tool
  (requirements, Operating conditions: "the current state, not a requirement"); `[record]` "use
  devvm only in repositories you trust" (requirements N9). In the owner's words: nothing found.

## The variants

- `[relayed]` Containers beside VMs: "A switch specified in `create` ..., and after that it works
  the same" (F16). When to take which, in the owner's words: nothing found. `[derived]` what a
  container lacks (snapshots, reset, save, Docker inside) and gains (the host's GPUs, no libvirt
  needed) is in the code and the help.
- `[relayed]` Guests and hosts: "support both as a host and as a guest all supported stable
  versions of Debian, Ubuntu and Rocky ... an option to insert a parameter or URL to specify the
  guest" (requirements, Operating conditions).
- `[record]` Shared checkout or none: the first version shared nothing ("no host folders or
  credentials are shared with it", e11fd57); sharing became the default with c3df199, "like
  devcontainers". Why the default changed, in the owner's words: nothing found.
- `[relayed]` Agent machines: "Command to add another upstream and fork to a VM since that happens
  quite often" (F15); the pull request body the tracker marks as an agent's draft opens "Don't work
  with a host repo, but through GitHub by specifying repos to work on" (modama-rdm/devvm pull
  request 25, `[record]`).
- `[relayed]` Long-lived VMs under a name of their own (requirements F1; "user, 2026-11-04").

## No longer needed

- `[answered]` Logging in to Claude Code in every new VM (pull request 1).
- `[relayed]` Starting an ssh-agent for a key with a passphrase (F11).
- `[derived]` From the code and help, to be counted in step 7: choosing and verifying an image,
  writing the cloud-init data, the `virt-install` line, finding the machine's address, trusting its
  host key, sharing the checkout with matching file owners, taking a snapshot to return to.
- In the owner's words, what they no longer think about: nothing found.

## Questions left for the person (step 6, not asked in this run)

They stand on top of `handover.md`, worded for devvm.
