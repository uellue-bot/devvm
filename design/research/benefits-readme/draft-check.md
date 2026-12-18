# The session's check of the draft (step 10)

By the session (Fable 5.2), 2026-12-18, on the draft a sub-agent (Fable 5.2) wrote with `briefs/10-drafter.md`: `README.md`, 3856 words, 253 before the second heading; the drafter's own notes are in `draft-notes.md`. Since the session runs the same model as the drafter, the rework goes to a sub-agent that wrote neither the draft nor this check.

## Findings

| Id | Where | Finding | For the rework |
|---|---|---|---|
| D1 | first screen, "libvirt/KVM (the virtualisation that comes with Linux)" | libvirt does not come with Linux: step 1 of "Getting started" installs it | "libvirt/KVM (Linux's own virtualisation)" or leave the gloss to step 1 |
| D2 | first screen, the opening sentence | names the backends (virtual machine, container) but not that a machine can share nothing or be an agent machine; the product statement after the round does the same, and the skill wants the variants named once there. Left to the fact checkers' reading of "which variants exist" | apply if a fact checker finds it too |
| D3 | "What it takes without devvm", "with devvm it needed none, one lookup in this text, and none" | `spares.md` counts one lookup "in the product's documentation"; the walker did not read the README, so "in this text" is not what was counted | "one lookup in devvm's own documentation" |
| D4 | "What devvm does not protect", "Commit before an agent starts, read what changed in such files before running them on the workstation, or make the machine without a shared checkout." | an instruction outside the steps; the tone keeps "you" and instructions to the steps. It pairs the risk with what to do, which the tone asks for; kept, but worded as what helps | "What helps: a commit before the agent starts, reading what changed in such files before they run on the workstation, or a machine without a shared checkout." |
| D5 | the whole | 3856 words: the frame said the README becomes short. The comparison table (10 rows, 4 ways) and "Which kind of machine" make most of it. Not cut by the session: which rows matter to which reader is the owner's call | for the hand-over |
| D6 | "Help, development, licence", the issues link | no text of the project says where to ask (outline, coverage); in as planned | for the hand-over: the owner confirms or names the place |
| D7 | section heading "What it takes without devvm" | differs from the outline's "What you would do without it"; the drafter's reason (no "you" outside steps) holds | none |

## The first screen against the product statement and the why

- What devvm is and what it is for: as the statement after the round says (an isolated machine for work on a git repository with a coding agent; one command makes it, a second puts Claude Code in; start, stop, list, reset, remove by readable names). "with little to set up" stands for A10's "the least amount of fuss". Matches.
- The variants named once: virtual machine by default, Podman or Docker container with one option, GPUs for the container. See D2.
- For whom: "people who work with coding agents on a Linux computer and are not virtualisation or container experts" (A12). Matches.
- What the reader does today: the agent directly on the workstation (A1), and what it reaches (A4; `spares.md`, S7). What devvm takes off them: the choices and steps of making a machine by hand (A7, A9; S1, S2, S4), the names (A6). Each claim says "by default" where it holds for the default. Matches.
- No motive of the author's on the first screen. The paragraph on why devvm exists is in the second section and rests on A1, A2, A3, A8, A11 and A15 (all `[answered]` `[stand-in]`).
- No term of another tool; "libvirt/KVM", "Podman", "Docker", "NVIDIA GPUs" are named as what devvm drives, the first explained in the sentence (see D1), "container" not explained (the reader has heard the word; "devcontainer" is explained in the second section).

## Per pressure point, the paragraph that strikes it

| Point | Where in the draft |
|---|---|
| P1 | first screen, third paragraph; table row "What can the agent reach?"; its scope under "What devvm does not protect" (the shared checkout, the network) |
| P2 | first screen (third paragraph, the example); table rows 1 and 2; "Getting started", step 4 |
| P3 | first screen (opening sentence, the example); steps 5 and 6 |
| P4 | first screen (a clause); "Everyday use", first paragraphs; its limit under "Machines of other people" |
| P5 | table rows "How do I get in?" and "How does my repository get in"; step 6; `cp` in the command table; the refusal with ordinary Docker in "Which kind of machine" |
| P6 | "Everyday use", the command table; step 7 |
| P7 | "Which kind of machine", first table and the sentence after "Everyday use"'s table |
| P8 | "Which kind of machine", the GPU row and "stand-ins, not with real hardware" |
| P9 | step 1 ("`devvm setup` stops and prints the same lines"); table row "What do I have to install"; step 4 ("the next commands") |
| P10, P11 | "One machine per branch" |
| P12 | the command table, `snapshot -u` |
| P13 | "How the work gets in", the row "From a remote" |
| P14 | "What devvm does not protect", "SSH agent forwarding" |
| P15 | "An ordinary machine or an agent machine" |
| P16 | "How the work gets in", the row "Not shared" |
| P17 | table row "What can the agent reach?"; "Shared folders served as root on some systems" |
| P18 | table row "What do I have to install"; "Needs on the workstation" |
| P19 to P21 | the paragraph after the comparison table (the count) |
| P22 | table row "How do I get rid of it" |
| P23 | "For a project and its tests", last paragraph; step 4 |
| P24, P25 | "The author's reasons for each" |
| P26 | "The system inside" |
| P27, P28 | "For a project and its tests" |
| P29 | "How the work gets in", the row "Shared checkout" |
| P30 | not used, because it is a detail of `cp` that the moved text keeps ("Copying files" in `docs/usage.md`) |
| P31 | not used, because it concerns the reader of agent machines and is in the moved text |

## Coverage of the outline, both directions

Every section of the outline is there, in its order (0 to 8); the limits L1 to L7 are placed where the outline says (L3 and L4 in step 3, L5 in step 5, the others under "What devvm does not protect"). Nothing in the draft lacks an inventory row except the two lines the outline already names (the issues link, the licence). Updating devvm and its version are not in the README; they are in `docs/install.md` ("Installation"), as the outline's coverage says.

## Tone and the project's checks

"You" appears in "Getting started" only. No superlative, no rhetorical question; the one instruction outside the steps is D4. `python3 -I tools/check_private_data.py --files README.md`: no output, exit 0.
