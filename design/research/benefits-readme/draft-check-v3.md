# The session's check of the draft (step 10, third version)

By the session (Claude Opus 5.5), 2026-12-22, of `README.md` as the drafter (Claude Fable
5.2, brief `briefs-v3/10-drafter.md`) left it: 3074 words, first screen 300 words (`awk`
up to the first `## `, heading, code and link targets included). Not reviewed by a person.
Project checks: `tests/run.sh private lint` "All passed" (run by the session);
`tests/run.sh unit` 661 passed, 0 failed, 0 skipped (run by the drafter).

## The first screen against the product statement and the why

- P1 with the variants named once, each glossed for R1 (lines 3-5): matches.
- P2, the purpose: "work freely in there, with what could do real damage kept out of
  reach, and without first learning how such machines are set up" (W13, W19, W24): matches.
- For whom (R1, W33) and what they do today (W1, W6): lines 10-13. Matches.
- No term of another tool; no devvm term unexplained except `devvm create`, `ssh` in
  commands. Matches.

## Findings

- **D1** The first screen has 300 words, the brief about 250. Shorten: the size bullet can
  drop "`devvm create` shows the size and takes Enter" (it is in First steps); the line
  "A machine of its own poses questions, which devvm has settled" can become the bullets'
  lead-in alone.
- **D2** Line 51-55, "Each of the four ways ... was walked on paper": a method the reader
  cannot see. Either link `design/research/benefits-readme/spares.md` or say only what
  each way asks of the reader. Keep the conclusion.
- **D3** Line 268, "devvm is for repositories you trust": "you" outside the steps the
  reader follows. Third person: "devvm is for repositories whose `.devvm/` folder is
  trusted."
- **D4** Line 207-208, "made from a repository on a server": a Git remote need not be a
  server; "made from a Git remote (a repository's address, such as one on GitHub)".
- **D5** Line 291-293, "Left behind": the reason "so that a machine made again under the
  same name is recognised" is to be traced to the code (fact checkers).

## Pressure points

F1 l.3; F2 l.15; F7 l.17; F3 l.19, l.90-99; F4/F5 l.22, l.66, l.69; F6 l.143-153; F8
l.214; F9 l.196-212; F10 l.218; F11, F12 l.235-245; F13 l.251-257; C1 l.51-55; C2 l.90-95;
C3 l.68, l.151; C4 l.64; C5 l.63; C6 l.61-62; C7 l.69; C8 l.67; C9 l.196-197; V3 l.284; V4
l.246; V5 l.251; V6 l.260; A1 l.100; A2 l.270; A4 l.265; A5 l.273; A6 l.167. Not used: A3
(`cp` without trusting the machine), because it is detail of `docs/usage.md`, "Copying
files"; E1, E2 met where the reader meets them (l.202-210); E3 l.280; E4 l.291; E5 l.219.

## Coverage

Every section of `outline-v3.md` is there, in its order; every inventory area of the
outline's table has its line or link; Z1 is named as not built (l.243). Nothing is in the
text that the outline did not plan, apart from the `devvm ls` table copied from
`docs/containers.md` (marked as from there).

## The comparison in the reader's terms

The table "The questions a machine of one's own poses" and the list "The ways without it"
name no command, option or file of the other tools; each row says what the reader would
have to do or decide. Matches the brief.
