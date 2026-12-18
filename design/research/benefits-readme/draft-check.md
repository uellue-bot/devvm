# The session's check of the draft (step 10)

By the session (Claude Fable 5.2), 2026-12-18, of `README.md` at f0dfd3b (the draft, by a
sub-agent on Claude Fable 5.2; its own notes: `draft-notes.md`).

## Findings

- **D1** First screen, 283 words by `wc -w`: over "about 250". Shorten.
- **D2** First screen, "and know git, a shell and ssh": the "for whom" is the owner's
  (W33), what that reader knows is the session's assumption (`readers.md`, `[assumed]`).
  Word it as what devvm asks of its user, not as who the user is.
- **D3** The heading "What it takes off you" (the outline's, so the session's mistake):
  "you" outside steps. Reword in the third person. The line "Shared folders are served as
  you" stays: `defaults.env` cites it.
- **D4** "Help, and how devvm is developed" holds one line and the next heading the rest:
  name the first "Help".
- **D5** The old text's hint for a key with a passphrase (`wait` asks once; `ssh-add`) was
  left out; the first reader has an ssh key: restore it in one line at `create`.
- **D6** No line on whom devvm is not for beyond the host; none is on record (Q5): left
  open, on top of the hand-over.

## First screen against the product statement and the why

The first sentence is P1 and P2, the three backends named once. For whom: W33. What the
reader does today: W1, W13 (the agent in reach of keys and files, watched). The four bullets
are F2, F7, F3, F4/F5, each "by default" where it is a default. No motive is stated on the
first screen. No command of another tool. Agrees, but for D1 and D2.

## Where each pressure point is struck

| Point | Paragraph |
|---|---|
| F1 one command, three backends | first sentence; "Which machine when" ("The commands after `create` find the backend") |
| F2 the choices are made | first screen ("devvm has made these decisions"); "What it takes off you", first bullet |
| F3 out of reach, by default | first screen, third bullet; "What the machine can reach, and what it cannot" |
| F4, F5 which one is mine | first screen, fourth bullet; "Which one is mine, and how do I remove it?" |
| F6 the whole life in its commands | the block after `setup-dev`; "The commands" |
| F7 in and out | first screen, first two bullets; "How do I log in?", "How does my repository get in?" |
| F8 no file to write | "Install and set up" |
| F9 following what devvm prints | "What it takes off you", the paragraph after the list; the `create` output |
| F10 `setup-dev` | "Create, log in, set up Claude Code" |
| F11 a whole machine | "Which machine when", the table's column VM |
| F12 a container | the table; "Machines in containers" |
| F13 agent machines | "Agent machines" |
| C1 to C9 | "What it takes off you" (C3 as its own bullet; C8 in `create`) |
| V3 the weaker separation | the table ("the host's: the weaker separation"); "Machines in containers" |
| V4, V5, V6 | "Sharing the checkout, or not"; "A VM from a remote"; "The guest's image" |
| A1 | "Shared folders" |
| A2 `test` | "The commands"; "A project's own settings" |
| A3 `cp` | "The commands", the paragraph after the list |
| A4, A5 | "A project's own settings" |
| A6 lives as long as wished | "The commands", one sentence: thin, but the reference has it (`docs/usage.md`) |
| E1, E2 | "Install and set up" |
| E3 | "What the machine can reach", fourth bullet |
| E4, E5 | "Create, log in, set up Claude Code" |

## Coverage of the outline

Every section of the outline is there, with the headings the code cites ("Machines in
containers", "Agent machines", "A VM from a remote", "The guest's image", "Shared folders",
"Shared folders are served as you", "Development with Claude Code", "Developing devvm",
"Prerequisites"). Nothing is in the text that the outline did not plan. Not in the text, as
planned: the items not built, except "GPU: not built" for a VM.

## Tone

Third person outside the steps, but for D3. No superlative, no "ensure", "always" or
"never". "Cannot" stands twice for what the code enforces (a refused forward; files served
as the user), each with its condition. One fear is named (keys, tokens and files in reach)
and paired with the mechanism.

## The project's checks

`tests/run.sh private lint unit` on the draft: "All passed"; the count is in
`field-test.md`. Lines are at most 92 characters.
