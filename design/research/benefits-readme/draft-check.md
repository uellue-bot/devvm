# The session's check of the draft (step 10)

By the session (Fable 5.2), 2026-12-18, of the draft in commit e524a01 (written by a sub-agent,
Claude Fable). README: 2,322 words by `wc -w` (about 130 of them table bars), first screen 251.
The project's checks: `python3 -I tools/check_private_data.py --files README.md docs/*.md` found
nothing (exit 0); `tests/run.sh unit`, run by the drafter, ended "All passed".

## The first screen against the product statement and the why

- The first sentence is the product statement's, with the variants named once. Agrees.
- "With devvm, by default:" carries the scope of the four bullets. Agrees with the default of the
  product statement (a libvirt VM, the checkout shared).
- No motive of the author's is stated. Agrees with the run's rule (the person was not asked).
- **F1** "It is for developers and research software engineers on a Linux workstation ...": whom
  devvm is for has no `[answered]` or `[relayed]` line in `why.md`; "research software engineers"
  comes from the assumed profile in `readers.md`. To correct: say what work it serves ("for work on
  a Linux workstation that needs root, system packages or Docker, by a person or a coding agent"),
  which the code bears out, and leave the group of people to the person (question 7 of the round).
- **F2** "Today that work runs directly on the workstation, or in a container made for the
  project." rests on `why.md` Before, two `[record]` lines; stands.

## Per pressure point

| # | Pressure point | Where it is struck |
|---|---|---|
| 1 | A2 with A4 | first screen, first bullet (comes first, and plainly); the table's row on `sudo` and Docker |
| 2 | A18 with A12 | first screen, second bullet; section 1 row "Can it use my keys and logins?"; section 3 "Credentials" |
| 3 | A1 | first screen, third bullet; section 4 "Name"; the scope (two clones) in section 1's last row |
| 4 | A5 | first screen, fourth bullet; section 1 row "Who owns my files there?" |
| 5 | A19 to A22 | section 1, rows 1, 2, 5, 6 |
| 6 | A23, A24 | section 1, rows "fresh state" and "finished setting up"; first steps |
| 7 | A13 | section 1 row "Can root in it change my files as root?"; section 3 "Root in the machine" with the scope |
| 8 | A9, A29 | section 4, the table's "Kind" and "### Machines in containers" |
| 9 | A30, A31, A16 | section 3 "The shared checkout ..."; section 4 "Checkout", "### A VM from a remote", "### Agent machines" |
| 10 | A3, A34 | section 4 "### Development with Claude Code" |
| 11 | the rest | section 5; not used in the README, because reference: A11's detail, A15's rules, A17 as a topic, A33's detail, each in its document |

## Coverage of the outline, both directions

Every section of `outline.md` is there under its heading; the seven headings devvm's messages name
exist ("Shared folders are served as you", which two messages and `defaults.env:27` name as a place
in the README, is a bold paragraph of `docs/shared-folders.md` that `### Shared folders` links: a
question about the product). Nothing is in the draft without a place in the outline.

- **F3** Section 1 does not say that its middle column mixes the three ways without devvm
  (`spares.md`: on the workstation, a container for the project, a virtual machine by hand); a row
  such as "On the workstation: yes" says which, most do not. To correct: one sentence above the
  table.
- **F4** Section 1, "How do I remove it? | Remove machine, disk, snapshots and leftover files one
  by one.": `spares.md` S14 has one command that removes the machine with its storage, and files
  outside a pool by hand. To correct after the fact checks.
- **F5** The outline asked section 2 to say that `create` returns when the machine is ready; it
  says "starts the machine and waits". Enough; no change.

## The tone

- **F6** "You" outside the steps: section 3 ("a folder you share", "as you", "an id of yours",
  "a Claude Code token you opt into") and section 4 ("your git identity", "you said you trust").
  The tone allows "you" only in steps the reader follows. To correct: the user, the person.
- **F7** "A machine lives until `destroy`." is true and plain; stands. No superlative, no "never"
  or "always", no rhetorical question, no call to action found.
- **F8** Terms for the reader who knows least: "libvirt/KVM", "Podman" and "Docker" are each
  followed by what they are; "worktree" and "kernel" on the first screen are not explained
  (the profile knows worktrees "by name"); "virtiofsd", "snapshot", "agent machine", "enrolment",
  "cloud image" are explained where they first appear. "uid and gid", "setuid-root", "AppArmor",
  "X11 forwarding", "rootless", "provisioning" are not. Left to the first reader's list (step 12).

## Deviations by the drafter

It changed fourteen heading lines and two line numbers with `sed -i`, where the project's rules ask
for the Edit tool (its own report). The result was read; nothing else changed in those lines.
