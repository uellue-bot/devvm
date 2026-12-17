# Brief: writer of statements (step 5)

Filled in from the writer brief of the kaizen skill `benefits` (`references/benefits-briefs.md`). Given to two sub-agents, identical but for the output file (`statements-a.md`, `statements-b.md`); which model wrote which is in `key-writers.md`, committed after the ratings.

Another agent does the same task independently; you will not see each other's work. Do not name yourself, your model or a number for your output in it.

You read only; the one file you write is named at the end. Read only the files named here, nothing else of `/home/dev/devvm/.worktrees/readme-benefits-2/design/research/benefits-readme/`; you may open the code of `/home/dev/devvm/.worktrees/readme-benefits-2` (outside `design/research/`) to check a source. No git checkout, no machines, no network, nothing outside that worktree.

Write benefit statements for devvm. Read `/home/dev/devvm/.worktrees/readme-benefits-2/design/research/benefits-readme/inventory.md` and `/home/dev/devvm/.worktrees/readme-benefits-2/design/research/benefits-readme/stakeholders.md` (its stakeholder ids; the open questions at its end are answered in its section "Answers", where present). There is no glossary; use the words of the inventory and of `./devvm --help`.

The desires: reliability, convenience, profit, safety, simplicity, prestige, success, flexibility, guidance, independence, time saving, fun, stability, availability, compliance, harmony, health, quality, control, more budget, insights and understanding, protecting the environment, efficiency. A desire is a gain; its fear is the matching pain (losing data is the fear behind safety).

Mostly gains: what the reader gains, as the purpose or effect of a feature, without superlatives or promises; fear only for a big, obvious risk, named once in the argument and paired with how devvm avoids it. For each inventory item, at most 3 statements and about 150 in all, none for items a stakeholder rarely meets, each for one stakeholder and desire where a good story exists, holding for the item's scope (name the variant where it is not "all": libvirt, Podman, Docker, a guest, shared or unshared machine, machine from a remote, agent machine), in the form `<stakeholder> achieves <desire> through <feature> in <specific scenario> because <specific argument>`. Skip combinations without a good story. The scenario is concrete (a moment in a day, a task, an incident); the argument says why the feature delivers the desire there, checkable against the item's source. Mark statements about items only specified or proposed.

Write the file named in your task as a table: item, stakeholder, desire, statement, state, scope, source. Final message: the count per stakeholder and per desire, and the three strongest.
