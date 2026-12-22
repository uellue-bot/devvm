# The rework of the draft (step 11): what became of each finding

Not reviewed by a person. Written by a sub-agent (Fable 5.2) in the agent machine
`werkstatt-dev`, on branch `why-b`, with `briefs/11-rework.md`. It did not write the draft
or its checks.

## For people: the result in short

- `README.md` was reworked in place from the draft at 4b081ea: 4209 words (the draft:
  3856), 264 before the second heading (the draft: 253; the brief's limit is "about 260").
- All findings that the two fact checks share, and all that only one makes, are applied
  after a look at the source they name; none was found wrong.
- Left for the owner: the issues link (a: F8, D6), the length of the whole (D5), and
  "one per branch or worktree" on the first screen, which was not taken (see a: F4).
- No machine or container was made; the code was read, not run.

Everything below is the part for agents.

## The session's check (`draft-check.md`)

| Id | Result |
|---|---|
| D1 | applied: "libvirt/KVM (Linux's own virtualisation)" |
| D2 | applied as ruled: one short sentence on the first screen that other kinds exist, with the link to "Which kind of machine" |
| D3 | applied: "one lookup in devvm's own documentation" |
| D4 | applied: "What helps: a commit before the agent starts, ..." |
| D5 | not applied: for the hand-over; the whole grew by 353 words, all from corrections |
| D6 | not applied: for the hand-over, as a: F8 |
| D7 | not applied: needs no change |

## Fact check a (`fact-check-a.md`)

| Id | Result |
|---|---|
| F1 | applied (also b: F1): the stop comes after all three questions; "give the same three answers"; in the third bullet, Enter means yes as long as setup has written nothing (`devvm:474-475`, `541-545`) |
| F2 | applied (also b: F3): step 7 and the command table say that `reset` asks if it found work or could not look (`devvm:5052-5056`, `4982`) |
| F3 | applied (also b: F2): packages missing: stop with both lines, unless Podman or Docker is installed; group or key missing: said with the line to run (`devvm:460-467`, `488-498`, `582-587`) |
| F4 | applied as ruled: `reset` taken out of the first sentence's list; the GPU "with a further option"; one sentence on other kinds; "the network" named; "one folder" gone; the name claimed for "a machine made in a repository's folder" ("checkout" is explained only in the next section). Not taken: "one per branch or worktree", since "worktree" would need its explanation on the first screen, which is at its length; the body has it under "One machine per branch". `snapshot`, Docker inside and "the least fuss" of the statement: not asked by the rulings, unchanged |
| F5 | applied (also b: F7): "the pages of the tools' documentation read for this comparison do not name them" |
| F6 | applied as ruled: a sentence after the table says which two cells of the devcontainer column rest on the author's own account |
| F7 | applied as ruled: no "devvm is for"; the bullet says that whoever runs devvm in a checkout runs what that folder holds, and that devvm asks only for a machine made from a remote |
| F8 | not applied, as ruled: the link stays; the owner confirms it at the hand-over |
| F9 | applied: the machine gets a repository of its own with the first `devvm push` (`devvm:5642-5645`, looked at) |
| F10 | applied: `USED` moved two columns right in the sketch (`devvm:5521`: `%-16s %6s`); the sketch stays marked |
| F11 | applied as ruled (also b: F5): "the network and, by default, the repository's folder"; the worktree's second folder stays in the body |
| F12 | applied: ignored files and repositories outside the home folder's first level added; the general line when other work is listed, and no question when nothing is found (`devvm:4920`, `4930`, `4977`, `5032`, looked at) |
| F13 | applied (also b: F11): "devvm run from the person's account, also with `sudo`, not from root's own" (`devvm:16-19`, `2259`). "version 1.13 or later" kept: the code tests three options, and its comment gives the version (`devvm:2249`) |
| F14 | applied as ruled: the sentence names two decisions without a default and three recoveries, each with the fix named in the message (`spares.md:262`, `268`) |
| F15 | applied: the folder for the machines' disks added to the last row (`devvm:541-545`) |
| F16 | applied: "With the system's libvirt (the one all users of the computer share), a shared folder is served with root's rights" (`devvm:2216-2217`) |
| F17 | applied: an agent machine "is not made from the folder you stand in: it clones its work from a Git server itself" (`devvm:3519-3526`, `4439-4443`, looked at) |
| F18 | applied (also b: F16): "Then it asks once whether to make the machine; Enter says yes." (`devvm:1702-1707`) |
| F19 | applied: "a machine of its own (a virtual machine with its own disk and snapshots)" (`devvm:4218`, `4794`) |
| F20 | applied: `devvm test` runs only with `--no-reset` also in a machine made from a remote (`devvm:6085-6092`, looked at) |

## Fact check b (`fact-check-b.md`)

| Id | Result |
|---|---|
| F1 | applied, see a: F1 |
| F2 | applied, see a: F3 |
| F3 | applied, see a: F2 |
| F4 | applied as ruled: a project's `config.env` wins over a person's `site.env`, except the limits and the lines only `site.env` sets; the environment of one command wins over both (`defaults.env:1-3`, `15-16`, `21-22`, `35-40`; `devvm:875-878`, `1001-1006`) |
| F5 | applied as ruled, see a: F11 |
| F6 | applied as ruled: "more general and more capable than this task needs: one has to know what one wants from them" (`why.md`, A8) |
| F7 | applied, see a: F5 |
| F8 | applied as ruled: the table cell no longer states the sharing as a fact (it names the NVIDIA Container Toolkit instead, `devvm:4109-4127`); the author's reasons below keep it: "to use the GPU without taking it from the computer's other users" (`why.md`, A14) |
| F9 | applied: "the same libvirt or the same Docker" (`devvm:239-241`, looked at) |
| F10 | applied: `setup-dev` in an agent machine "passes a Claude token in only if one is named with `--claude-token-file`" (`devvm:6119-6132`) |
| F11 | applied, see a: F13 |
| F12 | applied as ruled, see a: F4: `reset` is out of the first sentence's list |
| F13 | applied, see D1 |
| F14 | applied: "every program in the machine" (`devvm:1870`, looked at) |
| F15 | applied as ruled, see D2 and a: F4 |
| F16 | applied, see a: F18 |
| F17 | applied as ruled: the reason stays the author's, with the author's doubt how far the rootless way reaches, and what Podman needs: installed with administrator rights, entries in `/etc/subuid` and `/etc/subgid` (`why.md`, A14; `docs/install.md:39-40`) |
| F18 | applied as ruled: "which with a further option can use the computer's NVIDIA GPUs"; the toolkit is named in the table of "Which kind of machine" |
| F19 | applied as ruled: a paragraph after step 4: with Docker installed and the account not in Docker's group, `create` refuses also for a virtual machine; the two ways on are those of the message (`devvm:3926-3941`, `3948-3954`, looked at) |
| F20 | applied as ruled, see a: F4 |

## Not findings, and left as they are

- The suggestions of both fact checks ("True, but possibly irrelevant ...") and their
  questions about the code: not applied; the brief asks for the findings and nothing else.
- Fact check b, section 7, the `~/.profile` note for step 2: not a numbered finding; not
  applied.

## Checks run

- `python3 -I tools/check_private_data.py --files README.md`: no output, exit 0.
- `awk '/^## /{exit} {print}' README.md | wc -w`: 264. `wc -w README.md`: 4209.
- No command, path or link was added except `--claude-token-file` (in `./devvm --help`
  by fact check b's reading and at `devvm:6121`), `DEVVM_CONTAINER_TOOLS`
  (`defaults.env:35-40`), `/etc/subuid` and `/etc/subgid` (`docs/install.md:40`) and the
  existing link `docs/install.md#prerequisites`.

## Not checked

- Nothing was run but the two commands above: `./devvm --help` was not run again, and no
  machine or container was made; every behaviour is read from the code.
- That `create` of a virtual machine really reaches the Docker refusal on a workstation
  where the account is not in Docker's group: read from `devvm:3926-3941` only; where
  `CONTAINER_TOOLS_SILENT` is filled was not traced.
- "the one all users of the computer share" for the system's libvirt: from
  `qemu:///system` and the README's own bullet on machines of other people, not from a
  page of libvirt.
- The pages `spares.md` cites, the two addresses on github.com, and the anchors as GitHub
  renders them.
