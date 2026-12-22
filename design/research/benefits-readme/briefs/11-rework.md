# Brief: the rework of the draft (step 11)

First read `/home/dev/devvm/.worktrees/why-b/design/research/benefits-readme/briefs/00-rules-for-all.md`: its rules hold for you.

Turn the draft `/home/dev/devvm/.worktrees/why-b/README.md` (commit 4b081ea) into the text, in place. You did not write the draft or its checks.

**The person's remarks:** none yet; the owner reads the text at the end.

**The findings**, all in `/home/dev/devvm/.worktrees/why-b/design/research/benefits-readme/`:

- `draft-check.md`: the session's findings D1 to D7 (apply D1, D3, D4; D5 to D7 need no change);
- `fact-check-a.md` and `fact-check-b.md`: two independent fact checks, 20 findings each, with the quoted line, the source and a corrected wording. Findings both make are to be applied. The session checked the findings only one of them makes against the lines they name (`devvm:5642-5645`, `3519-3526`, `6085-6092`, `4977`, `3926-3941`, `239-241`, `1870`, `1001-1004`) and found them right: apply them too, each after looking at the source yourself. Where the two files propose different wordings for the same point, the code decides.

The session's rulings on single findings:

- **The first screen's variants** (a: F4, b: F12, F15, F18, F20; D2): the variants stay named once, in the sentence that says what devvm is, and the screen stays short. Do not list every kind of machine there. Do: give `reset` its scope or take it out of that sentence's list; say "one per branch or worktree" if it fits; make clear that the GPU takes a further option; add at most one short clause or sentence that other kinds of machine exist (another system inside, a machine that shares nothing, an agent machine), pointing to "Which kind of machine"; say "a machine made in a checkout" where the name from repository and branch is claimed; do not say the agent reaches "one folder" without the network: name the network in a few words, and leave the worktree's second folder to the body.
- **a: F7** ("devvm is for repositories one trusts"): no motive without a source; say what happens (the folder runs unasked, as a Makefile would) and what follows for the reader, without "devvm is for".
- **a: F8** (the issues link): keep it; the owner confirms it at the hand-over.
- **a: F6**: say in the sentence about the comparison that two cells of the devcontainer column rest on the author's own account, not on documentation.
- **a: F14**: the sentence with the counts also names what devvm itself costs: two decisions without a default and three recoveries, each with the fix named in the message.
- **b: F6**: restore the sense of the owner's words ("too general and actually too capable"): more general and more capable than this task needs, so that one has to know what one wants from them.
- **b: F8, F17**: that other users keep the GPU, and that a container needs no special rights, are the author's reasons; keep them as such, with the author's own doubt about how far the rootless way reaches, and name what Podman itself needs.
- **b: F4**: correct the sentence on whose settings win (a project's `config.env` wins over a person's `site.env`, except the limits and the lines only the site sets; the environment of one command wins over both).
- **b: F19**: where a first-steps reader can meet it, one sentence: with Docker installed but the account not in Docker's group, `create` refuses also for a virtual machine and names the way on; take the way on from the message in the code.

Keep the first screen within its length (at most about 260 words): where a finding asks for a scope there, say "by default" and let the body carry the rest. Keep its pressure points and examples; change what the findings ask and nothing else; do not restructure sections. The whole may grow by what the corrections need, not more. Do not edit anything under `docs/`.

**The tone** (it holds for every changed sentence): the subject is the product; a benefit that holds for one variant names that variant; what the product does and what each mechanism is for, in the third person; "you" only in steps the reader follows; plain claims, each with its basis; "ensure", "guarantee", "never", "always" and superlatives only where the code makes them true; no rhetorical questions or calls to action; mostly gains, fear only for a big, obvious risk paired with how the product avoids it; what the reader does today said plainly and without mocking; why the product exists only from the owner's lines in `why.md` (A1 to A18), never from what was derived; terms the reader does not know explained where they first appear; real commands, output only from a source or as a marked sketch; only what is built reads as available.

Check commands, paths and links against the code (`devvm`, `./devvm --help`, `install.sh`, `defaults.env`) and the files under `docs/`; nothing only specified reads as available; the sketch stays marked. Reread the first screen against "The statement after the round" in `product-statement.md` and against `why.md`, then the whole as the reader of `readers.md`, section "After the round". Use the Edit tool for every change, not `sed` or a script. Run `python3 -I tools/check_private_data.py --files README.md` at the end (it must print nothing).

Write `README.md`, and `/home/dev/devvm/.worktrees/why-b/design/research/benefits-readme/rework-notes.md`: one line per finding of the three files (its id, applied / answered with why / not applied with why). These are the only two files you write. Final message: word count of the whole and of the first screen (`awk '/^## /{exit} {print}' README.md | wc -w`), what you corrected, what you could not check.
