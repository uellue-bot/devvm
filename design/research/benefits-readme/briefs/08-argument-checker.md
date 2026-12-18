# Brief: argument checker (step 8)

First read `/home/dev/devvm/.worktrees/why-c/design/research/benefits-readme/briefs/00-rules.md`; it holds for you. Another agent does the same task independently; you will not see each other's work. Do not name yourself, your model or a number for your output in it.

Check the arguments in `/home/dev/devvm/.worktrees/why-c/design/research/benefits-readme/arguments.md` (all tables; the rows with ids F, C, E, V and A). Read `/home/dev/devvm/.worktrees/why-c/design/research/benefits-readme/readers.md` and put yourself in each reader's place; open `/home/dev/devvm/.worktrees/why-c/design/research/benefits-readme/inventory.md` and the code (`devvm`, `defaults.env`, `images`, `guest/`, `container/`, `cloud-init/`, `install.sh` in the worktree; you may run `./devvm --help`) to check each claim. Of the research folder you may also open `spares.md` and `why.md` to see what a row's source says; nothing else there, and not `README.md` except where a row names it as its source. For every row:
- true: yes, or doubt when the argument claims more than the code gives, also when it states for the whole product what holds for one variant or only by default (say why in a few words, with `file:line`);
- recognised: would the named reader recognise the situation as theirs: yes, unclear, no;
- duplicate-of: the earlier id that makes essentially the same argument for the same reader.

Do not rate how compelling a row is: the rows are what a person said mattered or what was counted. No row is marked "ranked"; leave the columns compelling and relevance empty.

Write OUTFILE as a table: id, true, recognised, duplicate-of, compelling, relevance, note (at most 12 words). Every id once. Below the table, for each row you doubt, two or three lines with the `file:line` and a corrected wording. Final message: the rows you doubt, each with its source.
