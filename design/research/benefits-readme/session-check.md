# The session's check of the draft

Step 10 of the benefits argumentation: the draft of `README.md` (commit `faf1875`,
3 250 words, by a sub-agent on Fable 5.2) checked by the session (Claude Fable 5.2),
2026-12-18. Not reviewed by a person. The drafter's own notes: `draft-notes.md`.

## The first screen against the product statement and the why

- What devvm is: as the product statement says it (one command, a working machine,
  managed by name, the dependencies, the shared checkout, Claude Code by a second
  command, no credentials by default). Matches.
- The variants: "a virtual machine by default, or a container run by Podman or
  Docker", before any benefit. Matches. The other axes (agent machine, from a remote,
  unshared, guest) are not on the first screen; they are in "Which machine when".
  Accepted: the backend is the axis that changes what the three bullets promise.
- For whom: W17, in its sense.
- The before: the agent on the workstation (W1), a devcontainer (W2), a hand-made VM
  (W3). Matches.
- 233 words against "at most about 200": accepted.

## Findings

| Id | Where | Finding | For the rework |
|---|---|---|---|
| S1 | first screen, bullet 1 | "the machine sees only the folders `devvm create` names" reads as a limit on everything; devvm does not limit the network (N5). | "of the workstation's files, the machine sees only the folders …" |
| S2 | first screen, bullet 1 | "no login forwards an SSH agent" is absolute; a site may allow `devvm ssh -A` (I-SSH-3). | "by default" |
| S3 | "Getting started", step 4 and 6 | On Ubuntu 24.04 `create` leaves the machine without "clean" (reference, "Prerequisites"; I-SNAP-5); step 6 assumes it. The drafter's own open point. | one sentence in step 4 or 6 |
| S4 | "Without devvm, and with it", first paragraph | "without first learning the tools underneath" rests on W8, which the brief did not name; W8 bears it ("too general and actually too capable"). Rests on `[stand-in]` answers like the rest of the paragraph. | keep; in the hand-over's list of sentences to confirm |
| S5 | "Getting started", step 2 | "It asks three things": a fourth question (the agent account) follows only after a yes. Correct for the path. | none |
| S6 | whole text | "You" appears in "Getting started" only. No superlatives, no rhetorical question, no call to action; fear only in "What devvm does not protect", each with what devvm does. | none |

## Per pressure point: where it is struck

| Pressure point | Where |
|---|---|
| 1 A1 (E9) | first screen, bullet 1; table row "Which credentials are in reach?"; "What devvm does not protect" for its limits |
| 2 A2 (E3, E4, E5, E10) | first screen, bullet 2; table rows on the image, the user and key, "When is it ready"; step 4. E10 (the host key): not used in the README, because the reader of the first steps never meets the question; in the reference |
| 3 A6 (E11) | first screen, bullet 3; "Machine names" |
| 4 A3 (E1) | opening paragraph; table row 1; step 3; "Shared folders" |
| 5 A4 (E12) | opening paragraph; step 5; "Development with Claude Code" |
| 6 A5 (E2, E7) | table rows "clean state" and "remove afterwards"; step 6; "Usage" |
| 7 A11 | "Getting started" as a whole; not said in words |
| 8 A7 to A10 (E6; V1, V2) | "Which machine when", first row; "Machines in containers"; table row on Docker |
| 9 E1 (L5) | table row 1; "Shared folders"; "Older hosts serve shared folders as root" |
| 10 E8 | step 1 and step 2 ("prints the line to paste") |
| 11 V3 to V7, L2 to L4 | "Which machine when"; the sections of their areas |
| 12 K1 to K8 | K1, K5, K8 "Test runs"; K2 "Configuration"; K3 "Shared folders"; K4 "Developing devvm"; K6 "Without a shared checkout"; K7 step 2 |

## Coverage against the outline

Every section of the outline is there, in its order, with its heading; the five
headings that devvm's messages name exist word for word. Left out against the
outline, by the drafter's notes: devvm run as root as a second case in which shared
folders are not served as the user (in the reference); `devvm ssh -L` for ports (in
the reference); that `ls` shows every machine of a workstation used by several people
(the "Usage" block says "every machine on this workstation"). Nothing is in the text
that the outline did not plan.

## The project's checks on the text

`python3 -I tools/check_private_data.py --files README.md`: exit 0, no output.
