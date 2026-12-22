# First reader: README of devvm, first screen and "A first machine"

Read on paper; nothing was run. Profile: as in the brief (researcher, knows git, shell, ssh key, `apt`; has never made a VM from the command line, never written a VM or container configuration, never set up a login, shared folder or network for a machine of their own, never managed snapshots). The profile is the session's reading of the owner's notes, not confirmed by the owner. Prepared and not counted: nothing; the reader starts from a plain workstation. Counts are from reading, not from a real run, and are a lower bound.

## Four answers after the first screen

The first screen is the text before `## What devvm takes off its user` (lines 1 to 32), read once.

1. **What is this?** A command, `devvm`, that makes a separate machine for one git repository, by default a virtual machine, optionally a container. A coding agent can work in that machine. The machine shares my checkout (and nothing else of my workstation), or nothing at all.
2. **Is it for me?** Yes, I think. The third paragraph describes me almost word for word: I let an agent work on my Linux workstation and am uneasy. It also says it needs no more than git, a shell and an ssh key, which I have. What I can't tell from the screen: whether my machine can run VMs at all, and what "agent machine" means (it is mentioned twice and not explained).
3. **What would I do today without it, and what would it cost?** Keep running the agent as myself, watching its steps, with my ssh keys, tokens and files in reach. The cost is constant attention and the risk of one step I miss. The alternative the text names, making the machine by hand, I would not attempt: it speaks of "decisions about its system, the login, the repository and its reach", which I would not know how to make.
4. **What next?** Look at the two commands in the code block, then notice that the line under it says `devvm setup` comes first, and follow the link to "A first machine".

## Terms I did not know

First screen, in order of appearance:

- libvirt
- Podman (Docker I know as an idea)
- agent machine (twice, no explanation; "made from a Git remote, which holds nothing of its user" is not clear to me)
- "a pinned build" of Debian 13
- "reach" as used here (what the machine can reach: I read it as access)
- `devvm setup` (what it does and why it comes first)

Further on, in the part up to the end of "A first machine":

- virtiofsd, acl, qemu-utils, virtinst (named in the install line; not needed to understand them, but I do not know what they do)
- "provisioned" (`create` "waits until it is provisioned")
- pool ("the folder for images, disks and host keys": explained, but "host keys" and "images" in this sense are new)
- snapshot "clean" (explained by what it does: a state to return to)
- kaizen plugin, Matt Pocock's skills, OpenSpec (in the `setup-dev` paragraph; not explained, and `setup-dev` installs them by default)
- "linked worktree" (in the comparison section)
- ssh agent forwarding, X11 forwarding (in the comparison section)
- `PATH` handling is known; `sha256` is known.

## First steps, step by step

Source for every step: the README. Task and its end: "logged in by ssh to a new machine that has my checkout, with Claude Code installed in it". Goal to keep: the agent cannot reach what I did not choose to share.

| # | Step | Know what to do? | Know it worked? |
|---|---|---|---|
| 1 | Install packages, add myself to group `libvirt`, log in again | Yes for Debian/Ubuntu; the Ubuntu 22.04 exception needs a lookup of my version | No: nothing says how to check that the group took effect or that my CPU can run VMs |
| 2 | `git clone`, `install.sh` | Yes | Partly: "says so if that folder is not on your PATH" |
| 3 | `devvm setup`: pool, then the agent-machine question | Pool: yes, the fix is named. Agent question: no | Pool stop is a message with the fix. Agent question gives no feedback on what I chose |
| 4 | `cd` to my project, `devvm create` | Yes, Enter keeps each value | Yes at the end ("is ready"); not during the wait |
| 5 | `devvm setup-dev` | Mostly: default installs more than I understand | Not stated |
| 6 | `devvm ssh`, then `claude`, log in to Claude | Partly: where my checkout is inside the machine, and how the Claude login works over ssh, are not stated | Not stated |

### Indicator table

Extraneous counts in brackets; the cause is T (the text; can be mended in the text) or P (the product: a question it asks, a default; not mended in the text).

| Indicator | Count (extraneous) | Events: step, cause |
|---|---|---|
| Decision without a default | 2 (2) | 3: "Make VMs agent machines by default?" has a default (yes), but the default does not fit the intro's "by default a machine shares the checkout"; the text sends me to a later section to decide. Cause: T and P (the intro and the default disagree; the default is the product's). 1: which package line for my host is mine to pick; a person with Debian or Ubuntu finds it at once, so not extraneous in effect; counted once as intrinsic. Net extraneous: 1. |
| Concept the step needs | 3 (3) | 3: agent machine, needed to answer the question, linked and not explained at the question. T. 1: group `libvirt` (why a group, why log in again). T (one clause would do). 4: "provisioned". T, minor |
| Lookup | 3 (3) | 1: which Ubuntu version I run, for the `virtiofsd` exception (outside: my own system; intrinsic, not counted). 6: where the checkout appears inside the machine (README, later section "Shared folders"). T. 6: how to log in to Claude from an ssh session without a browser (outside, or asked someone). T (and product). 1: whether my hardware supports VMs (outside). T |
| Value to carry | 1 (1) | 3 to 4: the machine's name, `myproject-main`, shown once at the end of `create` and needed for `-n NAME` only if I have several; the pool path from the message into the `sudo install -d` line is printed, so not counted. |
| Hidden dependency | 2 (2) | 1 and 3: the `libvirt` group must be in force before `setup` and `create` can work; nothing links the two. T. 3 and 4: the answer to the agent-machine question changes what `create` does in a checkout. T and P |
| Feedback missing or misleading | 3 (2) | 1: nothing shows the install and group step worked. T. 4: the wait of `create` (download, build) has no stated length or progress. T. 5: after `setup-dev` no sign of what was installed beyond the paragraph. T. A message that says `create` makes nothing after "yes" is the product telling me, so not counted. |
| Recovery | 1 (1) | 3: pool path stops `setup` and prints the `sudo install -d` line. The fix is named, but the product proposes a folder I cannot create. P (the default); the text explains it |
| Irreversible step | 0 | `destroy` asks first; `reset` lists unpushed work first. Intrinsic and guarded |
| Something of others in reach | noted only | 4 and the commands list: `devvm ls` lists every machine of the host, marked for mine. The product marks mine and defaults to mine. |
| Goal undone | 1 (1) | 1: `usermod -aG libvirt` gives my user, the user the agent runs as on my workstation, control over libvirt. The README says nothing here about what that group allows. I do not know this myself; I list it because the goal is keeping the agent out of reach and nothing on the way tells me. Uncertain whether the group is a real exposure; T |
| Left behind | 0 noted | Host key and base image stay after `destroy`; the README says so and names `devvm prune`; no command removes the host key. Told in the text, so not counted as unknown to me. |

Plain numbers: commands typed about 12 (apt, usermod, git clone, install.sh, devvm setup twice, sudo install -d, cd, devvm create, setup-dev, ssh, claude); uses of administrator rights 3 (apt, usermod, install -d); documents opened 1 (the README); distance: the first command is at line 99 of 330 and the section the task needs starts at line 79, behind two earlier headings; the first code block on screen one gives `devvm create` as if it were the first step.

Level by the soft scale, from extraneous events: heavy (concepts the step needs; a lookup outside; a goal possibly undone). The level and the kinds of event carry, a single count does not.

Extraneous causes, as distinct causes: (a) "agent machine" used before it is explained, and the default contradicting the intro; (b) no check after the group step; (c) where the checkout is and how Claude login works are not said in the steps; (d) pool default the user cannot create (product); (e) `setup-dev` installs unexplained extras by default. Five causes for about thirteen events.

## Where I would have stopped reading, and why

- I would have read the first screen to the end and gone on; it speaks to me.
- The comparison section ("What devvm takes off its user") I would have skimmed and not finished: it talks about libvirt by hand in terms I can't weigh, and its reading load is high before any command.
- I would have stopped at the agent-machine question at step 3 (Enter means yes) and gone back to the top, because the intro says my checkout is shared by default and this says the default is the reverse. I would probably press `n`, as the text suggests for sharing my checkout, without being sure what I give up.
- I would not have stopped at the `libvirt` group; I would have done it, and discovered a failure only at `devvm create`.
- I would be unsure at `setup-dev` and run it with `--parts git,claude`, because the default installs tools I do not know.
