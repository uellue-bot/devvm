# Brief: argument checker (step 8)

First read `/home/dev/devvm/.worktrees/why-a/design/research/benefits-readme/briefs/00-rules-for-all.md`;
its rules hold. Another agent does the same task independently; you will not see each other's work.
Do not name yourself, your model or a number for your output in it. The file to write is given to
you in the message that sent you here; write only that file.

Check the arguments in
`/home/dev/devvm/.worktrees/why-a/design/research/benefits-readme/arguments.md` (the table, rows
A1 to A35). Read `readers.md` in the same folder and put yourself in each reader's place; open
`inventory.md` (same folder) and the code (`devvm`, `guest/`, `container/`, `cloud-init/`,
`defaults.env`, `images`, `install.sh`; you may run `./devvm --help`) to check each claim. You may
also open `why.md` and `spares.md` in that folder where a row cites them. Do not read `README.md`
or `docs/` as a source: a claim is true by the code, not by another text.

For every row:

- **true**: yes, or doubt when the argument claims more than the code gives, also when it states
  for the whole product what holds for one variant or only by default (say why in a few words, with
  `file:line`). Check the row's scope column as well as its argument: a scope that is too wide or
  leaves out a variant is a doubt.
- **recognised**: would the named reader recognise the situation as theirs: yes, unclear, no.
- **duplicate-of**: the earlier id that makes essentially the same argument for the same reader.

Do not rate how compelling a row is: the rows are what a person said mattered or what was counted.
No row is marked "ranked", so the columns compelling and relevance stay empty.

Also check the list "Events and open rows the text must carry" below the table against the code
(each event: does the code behave so; `file:line`), since the text will state them.

Write your file as a table: id, true, recognised, duplicate-of, compelling, relevance, note (at
most 12 words). Every id once. Below it, one line per doubt with its source (`file:line`) and a
corrected wording of the argument or its scope; then one line per event (E1 to E6, S11, S12):
confirmed or not, with `file:line`.

Final message: the rows you doubt, each with its source, and the minutes you worked
(`date -u +%H:%M` at start and end).
