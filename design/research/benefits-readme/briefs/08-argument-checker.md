# Brief: argument checker (step 8)

First read `/home/dev/devvm/.worktrees/why-b/design/research/benefits-readme/briefs/00-rules-for-all.md`: its rules hold for you.

Another agent does the same task independently; you will not see each other's work. Do not name yourself, your model or a number for your output in it.

Check the arguments in `/home/dev/devvm/.worktrees/why-b/design/research/benefits-readme/arguments.md` (rows P1 to P31, and the limits L1 to L5). Read `/home/dev/devvm/.worktrees/why-b/design/research/benefits-readme/readers.md` (its section "After the round" holds over the rest) and put yourself in each reader's place; open `/home/dev/devvm/.worktrees/why-b/design/research/benefits-readme/inventory.md` and the code (`devvm`, `defaults.env`, `images`, `install.sh`, `guest/`, `container/`, `cloud-init/`; `./devvm --help`) to check each claim. Where a row cites `spares.md` or `why.md` (same folder), you may open them to see what the row rests on; the code decides what is true, not those files. Of the research folder read only these five files. Do not read `README.md`.

For every row:
- true: yes, or doubt when the argument claims more than the code gives, also when it states for the whole product what holds for one variant or only by default (say why in a few words, with `file:line`);
- recognised: would the named reader recognise the situation as theirs: yes, unclear, no;
- duplicate-of: the earlier id that makes essentially the same argument for the same reader.

Do not rate how compelling a row is: the rows are what a person said mattered or what was counted. No row is marked "ranked"; leave the columns compelling and relevance empty.

Write the file your starting message names, as a table: id, true, recognised, duplicate-of, compelling, relevance, note (at most 12 words). Every id once (P1 to P31, L1 to L5). Below the table, for each row you doubt: the claim as worded, what the code gives, `file:line`, and a corrected wording. Final message: the rows you doubt, each with its source.
